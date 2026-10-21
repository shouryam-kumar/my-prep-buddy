-- calculate_attention_score and get_focus_analytics are SECURITY DEFINER and
-- took any p_user_id, so anyone (even signed out, via /rest/v1/rpc) could read
-- another user's focus stats, and calculate_attention_score could overwrite
-- their attention score. The app only ever passes the signed-in user's id, so
-- both now refuse any other id. The bodies are otherwise unchanged; the
-- search_path is pinned as the security advisor asks.

create or replace function public.calculate_attention_score(p_user_id uuid, p_date date default current_date)
returns integer
language plpgsql
security definer
set search_path = public
as $function$
declare
    v_completion_rate float;
    v_recovery_rate float;
    v_consistency float;
    v_duration_score float;
    v_distraction_score float;
    v_score int;
    v_days_active int;
    v_total_sessions int;
    v_completed_sessions int;
    v_total_distractions int;
    v_total_resisted int;
    v_avg_duration_seconds float;
begin
    if p_user_id is null or p_user_id is distinct from auth.uid() then
        raise exception 'not authorized' using errcode = '42501';
    end if;

    -- Look at last 7 days for rolling score
    select
        coalesce(sum(sessions_completed), 0),
        coalesce(sum(sessions_attempted), 0),
        coalesce(sum(total_distractions), 0),
        coalesce(sum(total_resisted), 0),
        coalesce(avg(nullif(total_focus_seconds, 0)), 0),
        count(*)
    into v_completed_sessions, v_total_sessions, v_total_distractions,
         v_total_resisted, v_avg_duration_seconds, v_days_active
    from focus_daily_stats
    where user_id = p_user_id
      and stat_date between p_date - interval '6 days' and p_date;

    if v_total_sessions = 0 then
        return 0;
    end if;

    -- Completion rate (0-1): sessions completed / sessions attempted (weight: 30%)
    v_completion_rate := v_completed_sessions::float / greatest(v_total_sessions, 1);

    -- Recovery/resistance rate (0-1): distractions resisted / total distractions (weight: 20%)
    v_recovery_rate := case
        when v_total_distractions > 0 then v_total_resisted::float / v_total_distractions
        else 1.0
    end;

    -- Consistency (0-1): days active in last 7 / 7 (weight: 20%)
    v_consistency := v_days_active::float / 7.0;

    -- Duration score (0-1): avg duration normalized to 45 min = 1.0 (weight: 15%)
    v_duration_score := least(1.0, v_avg_duration_seconds / 2700.0);

    -- Low-distraction score (0-1): fewer distractions per session = better (weight: 15%)
    v_distraction_score := greatest(0.0, 1.0 - (v_total_distractions::float / greatest(v_total_sessions, 1) / 10.0));

    -- Weighted sum
    v_score := (
        v_completion_rate * 30 +
        v_recovery_rate * 20 +
        v_consistency * 20 +
        v_duration_score * 15 +
        v_distraction_score * 15
    )::int;

    -- Clamp to 0-100
    v_score := least(100, greatest(0, v_score));

    -- Update today's daily stats with the new score
    update focus_daily_stats
    set attention_score = v_score
    where user_id = p_user_id and stat_date = p_date;

    return v_score;
end;
$function$;

create or replace function public.get_focus_analytics(p_user_id uuid, p_start_date date, p_end_date date)
returns jsonb
language plpgsql
security definer
set search_path = public
as $function$
declare
    v_result jsonb;
    v_daily_data jsonb;
    v_totals jsonb;
    v_attention_score int;
begin
    if p_user_id is null or p_user_id is distinct from auth.uid() then
        raise exception 'not authorized' using errcode = '42501';
    end if;

    -- Aggregate totals
    select jsonb_build_object(
        'total_focus_seconds', coalesce(sum(total_focus_seconds), 0),
        'sessions_completed', coalesce(sum(sessions_completed), 0),
        'sessions_attempted', coalesce(sum(sessions_attempted), 0),
        'total_distractions', coalesce(sum(total_distractions), 0),
        'total_resisted', coalesce(sum(total_resisted), 0),
        'longest_session_seconds', coalesce(max(longest_session_seconds), 0),
        'avg_session_seconds', coalesce(avg(nullif(total_focus_seconds, 0)), 0)::int,
        'days_active', count(*),
        'current_streak', coalesce(max(focus_streak), 0)
    )
    into v_totals
    from focus_daily_stats
    where user_id = p_user_id
      and stat_date between p_start_date and p_end_date;

    -- Daily breakdown
    select coalesce(jsonb_agg(
        jsonb_build_object(
            'date', stat_date,
            'focus_seconds', total_focus_seconds,
            'sessions', sessions_completed,
            'attention_score', attention_score,
            'distractions', total_distractions,
            'resisted', total_resisted
        ) order by stat_date
    ), '[]'::jsonb)
    into v_daily_data
    from focus_daily_stats
    where user_id = p_user_id
      and stat_date between p_start_date and p_end_date;

    -- Current attention score
    v_attention_score := calculate_attention_score(p_user_id, p_end_date);

    v_result := jsonb_build_object(
        'totals', v_totals,
        'daily', v_daily_data,
        'attention_score', v_attention_score
    );

    return v_result;
end;
$function$;

-- Signed-out callers never need these (complete_focus_session already checks
-- auth.uid(), but has no business being callable signed out either).
revoke execute on function public.calculate_attention_score(uuid, date) from public, anon;
revoke execute on function public.get_focus_analytics(uuid, date, date) from public, anon;
revoke execute on function public.complete_focus_session(uuid, integer, boolean, boolean, integer, integer, text) from public, anon;
grant execute on function public.calculate_attention_score(uuid, date) to authenticated;
grant execute on function public.get_focus_analytics(uuid, date, date) to authenticated;
grant execute on function public.complete_focus_session(uuid, integer, boolean, boolean, integer, integer, text) to authenticated;
