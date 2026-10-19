import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show PostgrestException;
import 'package:exam_prep_os/services/streak_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/pressable_button.dart';
import 'package:exam_prep_os/widgets/medha/rewards.dart';

/// The streak as one card: done today, at risk, saved by a freeze, or not
/// started. Tapping opens the weekly league.
class StreakCard extends StatelessWidget {
  const StreakCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final s = context.watch<StreakService>().state;

    final (String title, String body) = switch (s) {
      StreakState(streak: 0) => ('Start a streak today', 'One 5-minute lesson starts it.'),
      StreakState(activeToday: true) => ('${s.streak}-day streak', "Today's done. See you tomorrow."),
      _ => ('${s.streak}-day streak', 'Do one lesson before midnight to keep it.'),
    };
    final atRisk = s.atRisk;

    return Column(children: [
      if (s.freezeUsedYesterday && !s.activeToday) ...[
        _Banner(
          icon: Icons.ac_unit_rounded,
          color: c.ice,
          background: c.iceWeak,
          text: 'A streak freeze saved your streak yesterday.',
        ),
        const SizedBox(height: 10),
      ],
      Material(
        color: c.surface,
        borderRadius: BorderRadius.circular(R.card),
        child: InkWell(
          borderRadius: BorderRadius.circular(R.card),
          onTap: () => context.push('/home/leaderboard'),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(R.card),
              border: Border.all(color: atRisk ? c.flame : c.line, width: atRisk ? 1.5 : 1),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(
                  width: 46,
                  height: 46,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: c.flameWeak, shape: BoxShape.circle),
                  child: StreakFlame(days: s.streak, size: 22, showCount: false),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 16.5)),
                    const SizedBox(height: 2),
                    Text(body, style: TextStyle(color: c.ink2, fontSize: 13)),
                  ]),
                ),
                if (s.activeToday) Icon(Icons.check_circle_rounded, color: c.good),
                if (s.freezes > 0) ...[
                  const SizedBox(width: 8),
                  Icon(Icons.ac_unit_rounded, color: c.ice, size: 18),
                  Text('${s.freezes}', style: TextStyle(color: c.ice, fontWeight: FontWeight.w800)),
                ],
              ]),
              if (atRisk || s.streak == 0) ...[
                const SizedBox(height: 14),
                PressableButton(
                  label: s.streak == 0 ? 'Start a lesson' : 'Keep my streak',
                  icon: Icons.play_arrow_rounded,
                  onPressed: () => context.go('/learn'),
                ),
              ],
            ]),
          ),
        ),
      ),
    ]);
  }
}

/// Owned freezes, and buying one for 200 XP (E4 Profile).
class StreakFreezeCard extends StatefulWidget {
  const StreakFreezeCard({super.key});

  @override
  State<StreakFreezeCard> createState() => _StreakFreezeCardState();
}

class _StreakFreezeCardState extends State<StreakFreezeCard> {
  bool _buying = false;

  Future<void> _buy() async {
    final service = context.read<StreakService>();
    final messenger = ScaffoldMessenger.of(context);
    final c = context.prep;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: c.surface,
        title: Text('Buy a streak freeze?', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800)),
        content: Text(
          'It costs ${StreakService.freezePrice} XP and covers one day you miss, automatically.',
          style: TextStyle(color: c.ink2),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text('Not now', style: TextStyle(color: c.ink2, fontWeight: FontWeight.w700)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text('Buy for ${StreakService.freezePrice} XP', style: TextStyle(color: c.accent, fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _buying = true);
    try {
      await service.buyFreeze();
      messenger.showSnackBar(const SnackBar(content: Text('Streak freeze added. It covers one missed day.')));
    } catch (e) {
      final text = e is PostgrestException ? e.message : "Couldn't buy a freeze. Check your connection.";
      messenger.showSnackBar(SnackBar(content: Text(text), backgroundColor: c.bad));
    } finally {
      if (mounted) setState(() => _buying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final s = context.watch<StreakService>().state;
    final full = s.freezes >= StreakService.maxFreezes;
    final affordable = s.totalXp >= StreakService.freezePrice;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.iceWeak,
        borderRadius: BorderRadius.circular(R.card),
        border: Border.all(color: c.ice.withValues(alpha: 0.4), width: 1.5),
      ),
      child: Row(children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(color: c.ice, borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.ac_unit_rounded, color: Colors.white),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Streak freeze · ${s.freezes} of ${StreakService.maxFreezes}',
                style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 15)),
            Text(
              full ? 'Covers missed days automatically.' : 'Covers one missed day. ${StreakService.freezePrice} XP.',
              style: TextStyle(color: c.ink2, fontSize: 12.5),
            ),
          ]),
        ),
        const SizedBox(width: 8),
        PressableButton(
          label: _buying ? '…' : 'Buy',
          expand: false,
          onPressed: full || !affordable || _buying ? null : _buy,
        ),
      ]),
    );
  }
}

class _Banner extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color background;
  final String text;
  const _Banner({required this.icon, required this.color, required this.background, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(14)),
      child: Row(children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: TextStyle(color: context.prep.ink, fontSize: 13, fontWeight: FontWeight.w600))),
      ]),
    );
  }
}
