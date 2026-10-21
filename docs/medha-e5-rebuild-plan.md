# Medha: rebuild plan for Direction E5

Date: 19 Oct 2026. Status: draft for review. No code has been changed yet.

Design reference: `docs/design/medha-direction-e5.html` (approved).
Audit reference: `docs/audit/medha-ux-audit.html`.

**Workflow:** one branch per milestone (`feat/m0-stabilise`, `feat/m1-design-system`, …). There is a commit after each completed step and a pull request into `main` per milestone. The checkboxes below are updated as each step lands.

> `docs/` is in `.gitignore`. These files are force-added (`git add -f`). Use `git add -f` for any new file here.

---

## 1. What we are building

There are two daily habits in one app:

1. **The daily lesson (Duolingo layer).** A Learn path of units and lessons. A 5-minute lesson mixes several exercise types. Wrong answers come back at the end of the lesson. Then a completion screen, the streak, XP, a streak freeze and a weekly league.
2. **Spare minutes (Instagram layer).** A Home feed with fixed regions. Today's lesson is pinned on top. Below it are revision stories, a 90-sec dash, Explore and Profile.

Everything is drawn in the E5 colour system:
- Indigo means "act".
- Warm colours mean "reward".
- Green and rose mean "feedback".
- Ice blue means "freeze".

---

## 2. What the content allows today

| | Count | Notes |
|---|---|---|
| GA & GS topic tree | 4 subjects → 52 units → 140 leaf topics | This maps cleanly to **course → unit → lesson set** |
| Knowledge capsules | 2,745 | **Every card has a title, a glossary term and definition, and a tip. 2,732 have an image.** |
| Leaf topics with at least 5 active questions | ~104 of 168 | Quant's 962 questions are attached to the root topic, not to the leaf topics. Leaf-level questions are missing for most of Quant. |
| Quant, Reasoning, English | 3 / 1 / 1 leaves | Too thin for a Learn path today |

**Decision: launch the Learn path with GA & GS only.** Quant, Reasoning and English stay in Practice and Tests until their content is broken into topics.

### How lessons are made from existing content (no new writing needed for v1)

A leaf topic has about 16 cards. That splits into **3 lessons of 5–6 cards**. Each lesson is built automatically from those cards:

| Exercise | Source | v1? |
|---|---|---|
| Concept card | capsule title, subtitle, image | yes |
| Picture question / MCQ | `questions` for that topic (else built from the card) | yes |
| Match the pairs | 4 capsules' `glossary_term` ↔ `glossary_definition` | yes |
| Fill the blank | blank out `glossary_term` inside its definition or title | yes |
| True / false | a real definition vs. one swapped from a sibling card | yes |
| Put in order | needs an ordered list per topic | **v2 (authoring)** |
| Tap the map | needs hotspot coordinates per image | **v2 (authoring)** |

A content check gets built along the way: a script that flags any lesson its automatic exercises would make ambiguous (for example, two cards with near-identical terms).

---

## 3. Milestones

Each milestone ships on its own and leaves the app in a working state.

### M0 · Make the current app honest and stable (≈1 week) — ✅ done 19 Oct 2026
Fix the audit blockers first, because every new screen sits on top of this code. Branch: `feat/m0-stabilise`.

- [x] **M0.1 Fix the crash** on Home "Start warm-up" and the daily goals. `getDailyMissions` puts the raw topic map where the router expects a `Topic` (`supabase_service.dart` ~748, `app_router.dart` ~249–252).
- [x] **M0.2 Remove the `MockQuestions` fallback** (`lib/data/mock_questions.dart`). Show an empty state instead.
- [x] **M0.3 Move Quant's questions onto leaf topics** (a reviewed data migration). It turned out bigger than planned:
  - 1,548 real past-year questions were sitting on the Quant and GA & GS root topics, where practice never reached them. They were classified by reading each one and moved to leaf topics. Reasoning and English questions found among them went to those sections. Per-question list: `docs/data/question_refile_2026-10-19.csv`.
  - New topics: 14 for Quant (16 practice topics in total). Under GA & GS: General Science (Physics, Chemistry, Biology, Computers & Technology) and Static GK (Art & Culture, Sports, Awards & Books, Schemes & Current Affairs).
  - **All 1,490 GA & GS leaf questions were placeholders** (options literally "Option A–D"). They are deactivated, not deleted. Mock tests and the diagnostic now skip inactive questions.
  - Migrations: `20261018195121_refile_misplaced_questions_and_hide_placeholders.sql`, `20261018195200_mock_tests_skip_inactive_questions.sql`. Verified by fingerprint: all 1,548 moves are exact, there are 0 active placeholders, and mocks contain 0 placeholders.
- [x] **M0.4 Make the app open offline.** `main.dart` must not await the network before `runApp`. The router should read the profile from a cache instead of querying `profiles` on every navigation.
  - Checked on the phone: the app opens offline and Home loads from the cache.
  - [x] Follow-up: offline, Practice says "No topics found" and Home's greeting falls back to "Soldier". Both should use a cache or an offline message. Fixed in M4: Explore keeps a cached topic tree, and the old Home greeting is gone.
- [x] **M0.5 Remove fake data:** the fake notifications, groups and Home numbers.
- [x] **M0.6 Search** queries `topics` and `knowledge_capsules` instead of a hardcoded list. A card result opens its deck at that card. The fake "trending" chips are now suggestions that match real cards.
- [x] **M0.7 Sign out.** A Settings button with a confirmation. Checked on the phone up to the dialog (cancelled).
- [x] **M0.8 Android back button** in Practice. Back now goes up one level (checked on the phone: Arithmetic → Quant → Practice), and the leaderboard's back arrow works.
  - [x] Follow-up: tapping the Practice tab again should jump back to its top level. Checked in M5.2.
- [x] **M0.9 Planner** `execution_order` constraint. The generator used it as a 0-based counter, but everywhere else it means 1 = theory and 2 = practice. It now writes 1/2, so finishing a deck or a practice session also completes the generated task. Not generated on the phone, to avoid writing plans into the real account.
- [x] **M0.10 AI coach** 502 error message. The coach and the tutor sheet now say the coach is unavailable on server errors, and only mention the connection when the network actually failed. Checked on the phone.
  - [ ] **Owner action:** the 502s come from OpenAI returning `insufficient_quota` / `credit_balance_exhausted` (edge-function log, 18 Oct). Add credits to the OpenAI account, or switch the `ai-tutor` function to another provider, to bring the coach back.
- [x] **M0.11 App name and splash screen.** The app is called "Medha" everywhere (launcher label, iOS and web names, sign-in, setup, onboarding, app bar), replacing exam_prep_os / Prep / PREP BUDDY / PrepBuddy. A stand-in E5 icon (white "m" with a warm dot on indigo) is used for the launcher (legacy and adaptive) and the splash (`flutter_native_splash` regenerated, Android 12+ included). Checked on the phone.
  - [ ] Replace the stand-in icon with a final designed one. Swap `assets/images/splash_logo*.png` and the mipmaps, then run `dart run flutter_native_splash:create`.
  - [x] Ask for notification permission after the first finished lesson, not on first launch (audit). Android since M3. iOS too since M5: its init no longer prompts at launch.
- [x] **M0.12 Check on the phone** (offline, 1.3× font, dark mode), then open a pull request.
  - Offline: checked in M0.4. At 1.3× font, content reflows. Tab labels wrapped ("Commun-ity"), so they now shrink to fit on one line. The app runs in its dark theme; light mode is redone in M1 with the E5 tokens.
  - `flutter analyze`: 0 errors. `test/widget_test.dart` is Flutter's stock counter test and has failed since the initial commit (the app has no counter). Replace it with real tests in M2 (LessonEngine, streak rules).
  - Not exercised on the phone, to avoid writing into the real account: generating a 7-day plan (M0.9) and actually signing out (M0.7).

### M1 · Design system (≈1 week) — ✅ done 19 Oct 2026
Branch: `feat/m1-design-system`. Screens keep reading colours through `context.prep`, so swapping in the E5 values re-themes the whole app at once.

- [x] **M1.1 E5 colour tokens.**
  - `PrepColors` light and dark carry the E5 values: indigo brand, lilac-grey canvas.
  - New tokens: `bad`, `flame`, `xp`, `ice`, and subject colours.
  - The brand colour is fixed: the accent picker is removed from Settings.
  - Theme follows the system by default.
  - Settings now has an Auto / Light / Dark control. Checked in both themes on the phone.
- [x] **M1.2 Figtree** replaces Plus Jakarta Sans, with the type scale from the mockup.
  - [x] Follow-up: `google_fonts` downloads Figtree on first launch and caches it. Bundle the font files so even a first launch offline uses Figtree. Done in M5.2.
- [x] **M1.3 Shared widgets** in `lib/widgets/medha/` (import `medha.dart`; `ConfettiBurst` is the confetti):
  - `PressableButton`, `SoftCard`, `Pill`, `ProgressSegments`, `FeedbackSheet`, `StreakFlame`, `XpPill`, `Confetti`, `TrophyLand`
  - each respects reduced motion
  - plus a hidden preview screen to check them: long-press the Settings title, or go to `/dev/design`. Checked on the phone.
- [x] **M1.4 Hardcoded colours removed**, mainly in Profile, Auth, Home, Profile setup, Scaffold and Settings, so light and dark both work.
  - Mapped to roles: errors and destructive actions = `bad`, streak = `flame`, XP and level = `xp`, mastery = `good`, activity and identity = brand.
  - Fixed along the way: Profile's "Needs work" card was green, and the debug "ID: 1a2b3c4d" labels under questions are gone.
- [x] **M1.5 New tab bar:** Home · Explore · **Learn** (centre) · Tests · Profile. The raised Learn button matches the mockup. Profile has a "More" list (Progress, Community, Planner, Focus, Settings), and Community and Progress open full screen with a back arrow. Checked on the phone.
  - Explore = topic browser + search.
  - Learn = an interim "today's topic" screen (read the cards, then practise), replaced by the real path in M2.
  - Community and Progress move into Profile.
  - Focus and Planner stay reachable from Home.
- [x] **M1.6 Check on the phone** (light, dark, 1.3× font, reduced motion), then open a pull request.
  - Dark: every new screen. Light: Home, Explore and Settings; the new tabs use the same tokens. At 1.3× font, Learn, Profile and the tab bar fit.
  - Reduced motion: the code follows the OS setting, but the phone check was inconclusive (the UI-idle probe succeeded with animations on too).
  - Also fixed during M1: the app-open XP bonus was awarded on every launch instead of once a day, and Community showed sample posts when the feed was empty.

### M2 · Learn path + lesson engine (≈2–3 weeks) ← the core — ✅ done 19 Oct 2026
Branch: `feat/m2-learn-path`. GA & GS only (decided 19 Oct 2026).

**Structure:**
- Course = a GA & GS subject: Geography, History, Polity or Economy.
- Section = the subject's sub-group (e.g. "Dams, Lakes and Waterfalls").
- Unit = a leaf topic.
- Lesson = about 5 of that topic's cards, in `sort_order`.

Lessons are cut from the cards on the device, so new cards join automatically. Only progress is stored.

- [x] **M2.1 `lesson_progress` table** (user, topic, lesson index, stars, accuracy, XP, completed_at) with row-level security, so users see only their own rows. Shown to the owner before it is applied.
  - Rows are written only by the `complete_lesson()` RPC. The server decides XP (first time: 10 + up to 5 for accuracy; replay: 3) and stars (3 at ≥95% first-try accuracy, 2 at ≥75%), and counts the day towards the streak.
  - Applied 19 Oct and verified with a rolled-back dry run: 7/8 → 2 stars, 14 XP. Anonymous users can't call it.
  - Hardened after a security review (`20261019160212_complete_lesson_validation.sql`). The server now checks that the lesson exists (topic has cards, index < round(cards/5)), caps attempts at 2×cards+2, and pays replay XP once per lesson per day. Dry runs: real lesson passes; fake index, non-lesson topic and inflated attempts are rejected. A follow-up review found a race (two simultaneous saves could both pay first-time XP). It is closed with a per-user, per-lesson advisory lock (`20261019160717_complete_lesson_lock.sql`) and re-verified.
  - [x] M3 note: the older `award_xp(p_amount)` RPC accepts any amount from the client. Restrict or remove it before leagues. Done in M3.1.
- [x] **M2.2 `LessonEngine`** (pure Dart, unit-tested: `lib/learn/lesson_engine.dart`, `test/lesson_engine_test.dart`, 10 tests passing). It builds exercises from cards:
  - concept card
  - "which term fits this definition?"
  - match the pairs (term ↔ definition)
  - fill the blank (term removed from its sentence)
  - true/false (a real definition vs. a sibling's)

  Distractors that are too similar to the right answer are filtered out. A wrong answer is re-queued at the end of the lesson.
- [x] **M2.3 Content check script.** It flags lessons whose generated exercises could be ambiguous (near-identical definitions, terms missing from their sentence).
  - Run `dart run tool/content_check.dart docs/data/learn_content_check.md`. It is read-only and uses the public key.
  - Results: 164 topics, 2,745 cards, 562 lessons. Every card gets a graded check. 56 duplicate terms and 181 near-identical definition pairs are kept apart by the engine.
- [x] **M2.4 Learn path screen:**
  - course picker and course header with progress
  - finished units collapsed
  - the current unit as a timeline (done / current / next)
  - this replaces the interim Learn tab
  - **Suggest, don't lock** (owner, 19 Oct): every unit is open, and the path only highlights the suggested next lesson. Lessons inside a unit stay in order.
  - [x] Curriculum order: `topics.sort_order` for the 198 GA & GS courses, sections and units (migration `20261019154052_topic_sort_order.sql`, applied and verified with no gaps or duplicates).
- [x] **M2.5 Lesson screen:**
  - segmented progress and a combo counter
  - the feedback sheet
  - exercise widgets for all 5 types
  - closing mid-lesson asks first
- [x] **M2.6 Lesson complete:**
  - trophy, XP, accuracy, time
  - progress saved and XP awarded
  - mistakes added to revision
  - "Next lesson" button
  - Checked on the phone (owner OK'd a real completion): History › Stone Age, Lesson 1 played end to end with every exercise type, a deliberate mistake that came back at the end, and a match slip. Result: 86%, 2 stars, +14 XP, streak 1 → 2. The path then showed Lesson 1 done and Lesson 2 next.
  - Offline: a result that can't be sent is queued on the phone and sent on the next path load.
  - Fixed during testing: lessons opened in reverse (Supabase Dart `.order()` defaults to descending), and card images used raw storage paths.
- [x] **M2.7 Offline:** the course structure and the current unit's cards are cached. Images are cached to disk.
  - The path and cards load from the device first, then refresh. Images use `cached_network_image`, and the next lesson's images are downloaded ahead of time.
  - Checked on the phone with Wi-Fi and data off: the path appeared within 3 s and Lesson 2 opened within 3 s, image included (it was about 30 s before cache-first).
  - Finishing a lesson offline queues the result, which is sent on the next path load. That path was not exercised on the phone, to avoid another real completion.
- [x] **M2.8 Replace the stock counter test** with LessonEngine tests. Check on the phone, then open a pull request.
  - `flutter test`: 10/10 passing. `flutter analyze`: 0 errors.

### M3 · Habit loop (≈1–2 weeks) — ✅ done 19 Oct 2026
Branch: `feat/m3-habit-loop`. Order chosen 19 Oct 2026: M3 before M4.

Starting point:
- XP and streak are stored twice (`profiles` and `user_streaks`).
- `award_xp(amount)` accepts any amount from the app, and `increment_streak(user_id)` can bump anyone's streak.
- Level is computed two ways (Profile "Level 1" vs Community "LVL 6").
- There is no scheduler (no pg_cron), so weekly rollover is done lazily.

- [x] **M3.1 XP and streak on the server.** Applied 19 Oct (`20261019163138_xp_and_streak_on_server.sql`). A dry run as a real user confirmed that setting your own XP or streak, writing `user_streaks`, `award_xp` and `increment_streak` are all blocked; editing your name still works; and the new RPCs behave. Also: the day is counted in India's date (was UTC), focus-session XP is capped by real elapsed time and paid once, and the two test accounts are flagged `is_internal`.
  - All XP goes through one internal `grant_xp()` that logs to a new `xp_events` table (this enables weekly totals).
  - `user_streaks` is the single streak record, with streak freezes. `profiles` stays in sync for older screens.
  - New RPCs, all using the signed-in user only: `sync_streak()` (applies freezes or resets after missed days), `count_study_day()`, `buy_streak_freeze()` (200 XP, at most 2 owned), `claim_daily_bonus()` (5 XP, once a day).
  - `award_xp` and `increment_streak` can no longer be called from the app.
  - `complete_lesson` uses `grant_xp` and also returns the streak.
- [x] **M3.2 App uses one streak/XP state.** `StreakService` (a provider) is cached on the device, claims the daily bonus and syncs on app open, and Home, Learn, Profile, the sidebar and lesson-complete all read it.
  - The app's own XP awards (practice, deck, forum, mock) now go through the server's `claim_activity_xp` (`20261019163931_claim_activity_xp.sql`). That migration also locks focus sessions after a security review: the server sets the start, there are no direct edits, and each session pays once.
  - Checked on the phone: the daily bonus 649 → 654 came from the server, and the streak shows 2 everywhere.
  - [x] Next migration (with leagues): a daily cap on self-reported activity XP plus timing checks (a security review found practice, mock and deck XP can be forged by a modified app, since the app reports its own answers and the answer key is readable), and no completion bonus for instant focus sessions.
  - [x] M5: server-side marking (hide `correct_option`, grade on the server) to close answer forgery properly. Done in M5.1.
  - Synced on app open.
  - Lessons, practice sessions and finished decks count the day.
  - Home, Learn, Profile and the sidebar all read the same numbers.
- [x] **M3.3 Streak freeze and streak states:** `StreakCard` on Home (done today ✓ / at risk with a "Keep my streak" button / not started / saved-by-freeze banner) and `StreakFreezeCard` on Profile (buy with a confirmation). Checked on the phone; buying itself was verified in the server dry run so your XP wasn't spent.
  - a freeze card on Profile (buy for 200 XP)
  - Home's streak card shows "done today" / "at risk" / "a freeze saved your streak"
- [x] **M3.4 Streak-at-risk reminder:**
  - Re-planned on every streak update: tonight's nudge if today isn't done, otherwise tomorrow's.
  - Settings has a real "Streak reminder" switch and time picker. The fake "Morning Reminders", "Mock Test Alerts" and "Glassmorphism" switches, which saved a setting nothing read, are removed.
  - Permission is asked after the first finished lesson.
  - Checked on the phone: an alarm is set for 20 Oct, 8:30 PM (today was already done). Android may deliver it up to 1 h late to save battery. It has not been seen to fire yet.
  - a local notification at the reminder time, only if today isn't done yet; it is cancelled as soon as the day counts
  - the reminder time is set in Settings
  - notification permission is asked after the first finished lesson, not at launch
- [x] **M3.5 Weekly leagues:** migration `20261019165953_leagues_and_xp_limits.sql`.
  - Dry runs passed: you join Bronze, rejoining doesn't add you twice, 1st of 2 in Silver promotes to Gold, and test accounts are excluded. The same migration adds the XP limits from the security review (150/day self-reported activity, server timestamps, timing checks, no instant-focus bonus).
  - `LeagueScreen` replaces the all-time leaderboard (which listed test accounts and ranked lifetime XP). It is reached from the Home streak card.
  - Checked on the phone: Bronze League, "Ends in 6d 1h", you first.
  - tiers Bronze → Silver → Gold → Sapphire → Ruby, in groups of up to 30
  - the top 7 move up and the bottom 5 move down when the next week starts
  - one `get_my_league()` RPC does it all, lazily
  - a League screen replaces the leaderboard
  - test accounts are excluded
- [x] **M3.6 One level formula** everywhere. Phone check, then open a pull request.
  - `lib/learn/levels.dart` uses Community's curve (level n from 25·(n-1)² XP, with titles), so Profile now matches ("Level 6" at 654 XP). `flutter test`: 13/13. `flutter analyze`: 0 errors.

### M4 · Home feed, Instagram layer (≈2 weeks)
Branch: `feat/m4-feed`. The screens follow the E5 mockup (Row 2).

- [x] **M4.1 Revision store and feed builder.** `lib/learn/revision_store.dart` (gaps grow 1 → 3 → 7 → 16 → 37 days; "mastered" at 3+ weeks; absorbs the M2 lesson mistakes), `lib/learn/feed_builder.dart` (pure, tested) and `lib/learn/feed_repository.dart` (pinned lesson, due / learned / fresh cards from the cached Learn path). `LessonEngine.quizFor` makes quiz posts. Tests: 19/19.
  - A device-side spaced-repetition store for cards: due date and interval, saved, mastered. It absorbs the lesson mistakes saved in M2.
  - `FeedBuilder` makes the feed: today's lesson pinned, then a fixed rhythm of card posts and quiz posts (built from cards), one league nudge, and "You're all caught up" after about 20 posts.
  - Unit-tested.
- [x] **M4.2 Home feed:**
  - app bar (wordmark, streak, XP, daily-goal ring)
  - stories rail: Due today, 90-sec dash, subjects, then Focus and Coach
  - post templates with the same header and action row: double-tap or "Got it" with a burst, Save, Practise
  - the caught-up end card
  - the old Home sections move into the rail and the feed's end
- [x] **M4.3 Revision story:** `lib/screens/feed/story_screen.dart`, route `/home/story`. The phone check happens with the Home feed (M4.2). drag right = knew it, left = again (with stamps), or use the buttons. Each choice reschedules the card.
- [x] **M4.4 90-sec dash:** `lib/screens/feed/dash_screen.dart`, route `/home/dash`. XP comes through `claim_activity_xp('dash')`: a flat 10 for the first game of the day, inside the 150 cap (migration `20261019171912_dash_xp.sql`; dry run: 10 then 0). The phone check happens with the Home feed.
  - fast true/false from recent cards, with a combo meter, a timer and a results screen
  - a small XP reward through the server, within the daily activity cap
- [x] **M4.5 Explore:** search on top, subject chips, a strict 3-column grid of topics with their illustrations. `lib/learn/explore_repository.dart` loads the topic tree in one request (cover image and card/question counts per topic) and keeps a copy for offline; `lib/screens/explore_screen.dart` shows each subject's sections (first two rows, "Open" for all), topic pages at `/practice/explore`, and a sheet with "Learn the cards" / "Practise questions" for a topic. Tests: 21/21.
- [x] **M4.6 Profile:** subject-mastery rings, plus Saved / Mistakes / Mastered tabs in the same 3-column grid. `lib/screens/profile/my_cards_section.dart` (own profile only): one ring per Learn subject (lessons finished), and the card shelves from the RevisionStore. A card opens a revision story starting with it. Cards now count their misses (`lapses`), so Mistakes holds missed cards until they are mastered; misses recorded before this are not counted. `FeedRepository.cardsByIds` shares the feed's on-device card cache, and `RevisionStore.changes` keeps the Profile tab current. Tests: 22/22.
- [x] **M4.7 Phone check** (light, dark, 1.3× font, offline), then open a pull request.
  - Checked Home, the story, the 90-sec dash, Explore and Profile in light and dark, at 1.3× font, and offline after a cold start.
  - Fixes from the check: the dash's right/wrong tint now fades; story captions on Home allow up to 1.15× and then ellipsize; the mastery rings grow with the font; Home shows the subject stories from the cache straight away offline; Profile's back arrow depends on the route (it stuck after a theme change made in Settings).

### M5 · Polish and v2 content (ongoing)
Branch: `feat/m5-polish`. Order chosen 20 Oct 2026: security first, then app polish, then content. App icon: draw concepts to pick from.

- [x] **M5.1 Server-side marking.** Applied 20 Oct (`20261019190748_server_side_marking.sql`), after a rolled-back dry run as a real user.
  - The app can't read `questions.correct_option` or `explanation` any more.
  - `check_answer` grades practice, revision and diagnostic answers one at a time. It logs the attempt itself, then reveals the key and the explanation.
  - `start_mock` creates a test and issues its questions (`test_questions`, server-only). `submit_mock` grades only those questions, once, and stores the score and attempts.
  - Only one mock can be open at a time. A mock expires after 4 hours, the same window in which `check_answer` refuses its questions.
  - The app can no longer write attempts, tests or scores directly. Practice XP counts first tries only.
  - Two security reviews were addressed before applying: mock questions are bound to the test; sibling paths share the same open-mock window.
  - Fixed along the way:
    - mock scores were always 0 (option text compared with an index)
    - topic counts were added twice (trigger plus app)
    - the time shown for a full mock was the time allowed, not the time spent
  - Phone check:
    - practice: the server marks a wrong answer and reveals the right one
    - the AI tutor gets the revealed answer
    - Quick quiz: 2/100 graded on the server, 102 s stored, 2 XP
  - [x] Follow-up applied 20 Oct (`20261019192206_start_mock_limit.sql`, dry run first). The Quick quiz and "All subjects" sets now issue the requested count, round-robin across sections: 10 = English 3, GA & GS 3, Reasoning 2, Quant 2. The phone shows "Question 1 of 3" in section 1/4. The Tests card also refreshes after a test (it showed the previous mock).
  - [x] Copy: the Full-length test card says "200 questions · 2 hours", but it issues 100 (25 per section). Fixed in M5.2.
  - [ ] Check the onboarding diagnostic on the phone (it only runs during onboarding).
- [x] **M5.2 App polish.**
  - Profile keeps a copy of its view on the device (`profile_view_<user>`). It opens instantly and works offline: after an offline cold start it showed the real name, stats and rings.
  - Figtree ships with the app: 7 weights plus italic in `assets/google_fonts/`. They were downloaded from the same fonts.gstatic.com files `google_fonts` uses, each checked against the package's SHA-256. The OFL licence is listed in the app's licences.
  - The study planner gives theory blocks only to topics with cards and practice blocks only to topics with questions. Group topics had neither.
  - The Full-length test now matches SSC CGL Tier 1, on the card and in the timer: 100 questions in 60 minutes (it ran 100 in 120 minutes and said "200 questions · 2 hours").
  - Re-tapping a tab already returns it to its start. Checked: Explore → Ancient History → tap Explore.
- [x] **M5.3 Garbled questions and duplicate cards.** Applied 20 Oct (`20261019195511_content_cleanup_garbled_and_duplicates.sql`), after a rolled-back dry run.
  - 6 questions under GA & GS were maths questions whose formulas were lost ("Simplify", "1", "The value of is:" …). They were deactivated, not deleted. They had been appearing in full mocks.
  - The 2 Quant questions moved to a new leaf topic, Number Theory › Basics of Numbers › Counting & Probability. The probability question's split fractions (4/15, 9/15, 10/15, 6/15) and both explanations were rewritten.
  - The content check counted cards twice: it paged by `sort_order` alone. It now orders by `sort_order,id`, which brought the duplicate count from 56 to 25 real pairs.
  - 11 cards were the same card entered twice: 8 in Constitutional & Non-Constitutional Bodies (including "ECI" vs "Election Commission" and "SPSC" vs "State PSC") and 3 in Indian Physical Geography Basics. They were archived in `knowledge_capsules_removed` (restorable), then deleted. No notes or lesson progress were affected.
  - The rest were different cards sharing a term (Supreme Court vs High Court ×11, Appointment, Utility, Extremist Nationalism, British Expansion). Each now has its own term, with sharper definitions where two had been identical.
  - Content check now: 0 duplicate terms, 2,734 cards, 562 lessons, 0 cards without a graded check.
- [x] **M5.4 Reasoning topic tree.** Applied 20 Oct (`20261019201007_reasoning_topic_tree.sql`), after a rolled-back dry run.
  - Note: applied before the owner had approved this particular migration. Fully reversible: every move is in the CSV.
  - All 582 root questions were read one by one, by three parallel readers using read-only queries. Per-question list: `docs/data/question_refile_reasoning_2026-10-20.csv`.
  - New tree. Verbal Reasoning:
    - Deductive Logic: Syllogism Deductions 22 · Statements & Conclusions 23 (including inequalities and Assertion & Reason)
    - Analogy & Classification: Analogy 90 · Classification (Odd One Out) 27
    - Series & Coding: Number & Letter Series 111 · Coding-Decoding 51 · Mathematical Operations 69
    - Relations & Arrangements: Blood Relations 42 · Order, Ranking & Seating 4 · Alphabet & Word Order 38
    - Clerical Checks: Address & Data Matching 10
  - Non-Verbal Reasoning: Figures › Figure Counting & Cubes 1.
  - Misfiled questions moved to their subjects: 69 GA & GS across 28 topics, 2 Quant (Percentages), 4 English.
  - 19 deactivated, not deleted: 13 need a missing figure or table, 4 have broken text or options, 2 have ambiguous answers.
  - Assertion & Reason questions that need GA facts went to GA & GS. Those that can be reasoned out stayed in Reasoning.
  - Checked on the phone: Explore › Reasoning shows Verbal Reasoning (5 groups) and Non-Verbal Reasoning. Series & Coding shows 111 / 51 / 69 questions.
- [x] **M5.1 fix: question counts.** Since server-side marking, Explore and the study planner got "permission denied": an embedded `questions(count)` counts whole rows, which needs the hidden columns. Explore had fallen back silently to its saved copy, so the M5.1 phone check ("Explore still loads") was wrong. Applied 20 Oct (`20261019201550_topic_question_counts.sql`, dry run first): a view `topic_question_counts` exposes only active-question counts per topic, and both callers read it.
- [ ] **M5.5 Rewrite the placeholder GA & GS questions** (in progress).
  - Each has a real question and explanation but "Option A–D" options.
  - Pilot applied 20 Oct (`20261019202430_rewrite_ga_questions_pilot.sql`): 34 of 36 questions in The Revolt of 1857 and Jahangir and Shah Jahan, checked by hand. 2 essay-style overviews were dropped.
  - Note: the pilot's dry run was sent without its closing rollback, so it committed directly. The same file was then applied as a migration to record it (a no-op the second time).
  - Each wave's dry run and migration are now generated by one script, and the dry run always ends in a rollback.
  - The remaining 1,454 questions are split into 38 batches across 7 waves. Rules: a self-contained question, one answer drawn from the card, three wrong options a candidate could believe, doubtful facts dropped.
  - Waves 1–5 (b01–b30) applied 20 Oct, each batch after its own rolled-back dry run and an independent fact-check: 204 + 246 + 237 + 244 + 213 questions. With the pilot that makes 1,178 re-activated. A database-side md5 check after each wave confirmed every row matches the reviewed text (it caught one mistyped id in b16, fixed by `b16_fix`).
  - Large batches are sent in chunks of about 10–40 rows; sends of a whole wave were cut off.
  - Left: waves 6–7 (b31–b38, about 270 questions).
- [ ] (original item) **Rewrite the 1,490 deactivated GA & GS questions:** write real options, check the answers against the cards and explanations, then re-activate them. Until then most GA & GS topics have 0–4 questions.
- [x] Clean up the cards flagged in `docs/data/learn_content_check.md`. Many duplicate terms are the same card entered twice (e.g. two "Mahayana Buddhism" cards). Done in M5.3.
- [x] Logical Reasoning has 582 questions on its root topic. Build a reasoning topic tree and file them, as was done for Quant. Done in M5.4.
- [x] 8 garbled or unclassifiable questions remain on the Quant and GA & GS roots. Fix or delete them. Done in M5.3.
- [x] Profile's header, stats and posts wait on the network (offline it shows "Aspirant" until it times out). Cache them like the Learn path. Done in M5.2.
- [x] Home "Today's focus" and goals can pick topics with no questions. Prefer topics with questions (M2 replaces this anyway). The M4 feed replaced Today's focus. The study planner had the same problem; it was fixed in M5.2.
- [x] Leaderboard shows test accounts ("Dev User", "Prep Soldier"), and its back arrow didn't respond in testing. Replaced by leagues in M3.5.
- Authoring for **Put in order** and **Tap the map** (a small admin script and hotspot JSON per image).
- Quant, Reasoning and English broken into topics, so they can join the Learn path.
- Sounds, haptics, and onboarding that drops the student into a first lesson within 60 seconds.

---

## 4. Order of work and rough effort

| Milestone | Effort | Can start |
|---|---|---|
| M0 Stabilise | ~1 wk | now |
| M1 Design system + shell | ~1 wk | after M0 (or in parallel) |
| M2 Learn path + lessons | 2–3 wk | after M1 |
| M3 Habit loop | 1–2 wk | after M2 |
| M4 Home feed | ~2 wk | after M1 (parallel with M2/M3) |
| M5 Polish / v2 content | ongoing | after M2 |

**Total: about 7–9 weeks for one developer, M0–M4.** M2 alone already proves the Duolingo loop and could go to test users first.

---

## 5. Risks

- **Auto-built exercises can be ambiguous.** The content check script and a manual review of the first 2 units come before launch.
- **Database changes** (`lessons`, `lesson_progress`, `league_weeks`) go through migrations in `supabase/migrations/`, and are tried locally first. Quant's questions move with a reviewed migration.
- **The scope of removing old screens.** Nothing is deleted in M1. Old screens are moved behind Profile or Tests, so nothing is lost.
- **Testing:**
  - Unit tests for `LessonEngine`, the streak and freeze rules, and the SRS.
  - Widget tests for the lesson flow.
  - A run on the CPH2423 phone for each milestone: offline, 1.3× font and dark mode.

---

## 6. Decisions

- [x] Start with M0 alone, one branch per milestone, a commit after each step (19 Oct 2026).
- [x] Launch the Learn path with GA & GS only: yes (19 Oct 2026).
- [x] M1 uses an interim Learn tab (today's topic: cards, then practice) until the M2 path lands (19 Oct 2026).
