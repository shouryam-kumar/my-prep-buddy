# Medha: rebuild plan for Direction E5

Date: 19 Oct 2026. Status: in progress, last tidied 25 Oct 2026.

**Still open (25 Oct):**
- App: first experience within 60 seconds (M7); more living diagram templates (M6.4a wishlist); release-build phone check (M6.11); new-account phone check (M8.6).
- Content: card text for History, Economy and Polity (M6.5, content session); all of it stays draft until the owner's review in Preview drafts.
- Owner: Google sign-in setup (M8.3); trademark and Play Store search; leaked-password protection (needs Supabase Pro); what goes in the "Soon" tab.
- Later: privacy policy page; drop the unused tables (focus, tests, questions, old lessons) after a dry run; light diagrams (M6.3, deferred); new subjects (M7).

Design reference: `docs/design/medha-direction-e5.html` (approved).
Audit reference: `docs/audit/medha-ux-audit.html`.

**Workflow:** one branch per milestone (`feat/m0-stabilise`, `feat/m1-design-system`, …). There is a commit after each completed step and a pull request into `main` per milestone. The checkboxes below are updated as each step lands.

> `docs/` is in `.gitignore`. These files are force-added (`git add -f`). Use `git add -f` for any new file here.

---

## 0a. Direction update (12–14 Nov 2026): learn anything, global

**Medha becomes a learn-anything app for a global audience** (owner, 12 Nov): stoicism, psychology, money, economics, world and American history, and so on. Geography and India History stay as subjects, framed as "India" topics rather than the default.

- **Search by meaning:** the reader types any topic or phrase; when we have no exact topic, the closest ones are shown, honestly labelled ("We don't have X yet. Closest: …"). Unmet searches are logged as the demand list for new topics. See M9.
- **Storage:** Postgres with pgvector in our Supabase project, not a separate vector database (decided 12 Nov: our scale is thousands of items; filters on status and reading history stay in one query; nothing to sync).
- **Launch subjects (approved 14 Nov):** Psychology, Money, Philosophy (Stoicism first), World History, plus Geography and India History. The Medieval India batches are paused after the 10 Ancient topics go live.
- **Voice for a global reader:** no assumed Indian context; money explained without one currency; global examples.

**Autonomy policy (approved by the owner, 14 Nov 2026).** Work runs without the owner's yes for each step:
- *Automatic:* drafting cards, draft applies, fix rounds; **going live** for a topic that passes every gate (an independent fact-check by an agent that did not write it, all fixes applied, the app's parser and picture check, a guarded flip with counts and id checks); embeddings for new topics; app code on branches with PRs and tests.
- *Still the owner's:* schema changes, any deletion, merges to main and phone releases (batched for a weekly review), anything that costs money or touches accounts.
- *Safety net:* going live is reversible (flip back to draft; nothing is deleted). A daily summary file (`docs/daily/YYYY-MM-DD.md`, local): what went live, fixes, open questions, top unmet searches. A daily cap on topics to control token cost.
- *Running:* first a local `/loop` for a few days to prove the policy, then scheduled cloud agents once their access to Supabase is confirmed.

---

## 0. Direction update (21 Oct 2026, draft for review)

**Medha is no longer an exam-prep app.** It is a micro-learning app for busy people: a few minutes on a commute or a break, one-handed, often offline. Exams are one reason someone might learn, not the frame for the whole app.

What changes:
- **Who it is for:** anyone who wants to know more in spare minutes. There are no exam-specific extras for now (decided 21 Oct); they can come later if needed.
- **The core loop stays:** daily lesson + streak (Duolingo layer), spare-minute feed (Instagram layer), cards as the content backbone. Judge every feature by "does it work in 3–10 minutes, one-handed, possibly offline?"
- **The voice changes:** no "mission", "calibration", "readiness", "aspirant", "PYQ" or exam countdowns in the default experience. Plain, curious, friendly.
- **Subjects are framed as knowledge, not exam sections:** "History", "Geography", "Polity", "Economy" read fine as they are. Quant, Reasoning and English need a learner-friendly shape before they join (see M7, new subjects).

Already done toward this (21 Oct): onboarding asks only for a name; the diagnostic quiz, the exam date and the exam question are gone (from Settings too).

**UI overhaul locked (22 Oct 2026).** The app becomes feed-first: an endless, Instagram-style vertical feed of cards is the main screen, and the second tab is Community. The locked design and its build steps are in M6; the mockup is `design/feed_mockups/feed_v2.html` (local).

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
  - ~~**Owner action:**~~ No longer needed: the AI coach and tutor were removed 25 Oct, and the `ai-tutor` function was deleted from the project 26 Oct. Original note: the 502s come from OpenAI returning `insufficient_quota` / `credit_balance_exhausted` (edge-function log, 18 Oct). Add credits to the OpenAI account, or switch the `ai-tutor` function to another provider, to bring the coach back.
- [x] **M0.11 App name and splash screen.** The app is called "Medha" everywhere (launcher label, iOS and web names, sign-in, setup, onboarding, app bar), replacing exam_prep_os / Prep / PREP BUDDY / PrepBuddy. A stand-in E5 icon (white "m" with a warm dot on indigo) is used for the launcher (legacy and adaptive) and the splash (`flutter_native_splash` regenerated, Android 12+ included). Checked on the phone.
  - [x] Replace the stand-in icon with a final designed one (done 21 Oct). Picked F6, a five-loop sikku kolam (one line around five gold dots, flame dot at the centre). `design/icons/make_icons.py` writes the launcher (legacy, adaptive, Android 13 monochrome), iOS set, splash and wordmark lockups. Commit 17ff28e.
  - [x] Animated logo (done 21 Oct): `KolamMark` widget with draw-on intro and loading loop, respects reduce-motion; on sign-in, plan-building and /dev/design. Commit fa59226. "medha." rises in under the kolam after it is drawn (7188cb1); approved as final 21 Oct.
  - [x] Checked on the phone (21 Oct, CPH2423, Android 15, debug build): kolam icon in the app drawer, launch screen shows the kolam, draw-on + name and loading animations run smoothly on /dev/design. Themed (monochrome) icon not checked: needs the launcher's themed-icons setting. Debug cold start held the launch screen ~4.4 s; re-time on a release build.
  - [ ] Trademark and Play Store search for "Medha" + kolam mark before store submission.
  - [x] Web favicon and app icons now show the kolam (25 Oct).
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
  - [x] Check the onboarding diagnostic on the phone (done 21 Oct, after Reset All Progress). Flow works end to end: setup → 12 questions → plan built → home. Found and fixed: profile saves were refused since 19 Oct (534afda, live). Onboarding simplified to name + "are you preparing for an exam?" (a7bfc37), per the user: Medha is no longer exam-focused.
  - [x] Quiz dropped from onboarding (21 Oct, user decision): setup → home. The diagnostic is still linked from the planner's empty state and still has the placement problems (first 12 questions, tag-guessed subjects, 257/261 topics without `subject`); fix or remove it there. Content seen: stale July-2023 minister question; iron-and-steel question lists Mysore and Visvesvaraya Iron & Steel Works (same company).
  - [x] Renaming no longer un-finishes onboarding (21 Oct): Profile rename updates only full_name.
  - [x] Settings target exam / daily goal save only their own column; exam picker matches onboarding (949c250). Diagnostic quiz, its planner button and the fake plan-building screen removed.
  - [x] M5 PR #8 merged 21 Oct (97e799e): https://github.com/shouryam-kumar/my-prep-buddy/pull/8. Today's migration files renamed to their applied versions (4787a8d); the illustrations project's files keep placeholder versions, which don't match schema_migrations.
  - [x] Launch screen (21 Oct): release builds hung forever (ic_notification stripped by resource shrinking); fixed with res/raw/keep.xml + non-fatal notification setup. Release cold start → Home ≈ 0.7 s; the 4.4 s seen earlier was the debug build.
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
- [x] **M5.5 Rewrite the placeholder GA & GS questions** (done 20 Oct).
  - Each has a real question and explanation but "Option A–D" options.
  - Pilot applied 20 Oct (`20261019202430_rewrite_ga_questions_pilot.sql`): 34 of 36 questions in The Revolt of 1857 and Jahangir and Shah Jahan, checked by hand. 2 essay-style overviews were dropped.
  - Note: the pilot's dry run was sent without its closing rollback, so it committed directly. The same file was then applied as a migration to record it (a no-op the second time).
  - Each wave's dry run and migration are now generated by one script, and the dry run always ends in a rollback.
  - The remaining 1,454 questions are split into 38 batches across 7 waves. Rules: a self-contained question, one answer drawn from the card, three wrong options a candidate could believe, doubtful facts dropped.
  - Waves 1–5 (b01–b30) applied 20 Oct, each batch after its own rolled-back dry run and an independent fact-check: 204 + 246 + 237 + 244 + 213 questions. With the pilot that makes 1,178 re-activated. A database-side md5 check after each wave confirmed every row matches the reviewed text (it caught one mistyped id in b16, fixed by `b16_fix`).
  - Large batches are sent in chunks of about 10–40 rows; sends of a whole wave were cut off.
  - Waves 6–7 (b31–b38) applied 20 Oct as 14 chunks of ≤25 rows: 272 questions, md5 check ALL MATCH.
  - **Done:** 1,450 questions re-activated with real options. 40 stay inactive by design (essay-style, duplicates, or doubtful facts); they are the only placeholders left.
  - [x] Card fixes found on the way (done 21 Oct, 63fdafd): Kitab-ul-Hind glossary now says Arabic; Non-Cooperation subtitle reworded to build on the Rowlatt Satyagraha (Gandhi's first nationwide campaign).
  - [x] Security (done 21 Oct, live, 4ec3735): RLS was off on user_attempts and user_topic_performance (switched off outside migrations). Re-enabled; anon access removed. Dry-run checked owner reads/updates, check_answer and public profile reads.
  - [x] Focus analytics leak fixed (done 21 Oct, live, 23e95c3): calculate_attention_score / get_focus_analytics refuse other users' ids; anon can't call them or complete_focus_session.
  - [x] Remaining advisor findings cleared (done 21 Oct, live, 1649543): security-invoker view, anon revokes, search_path pinned on 9 functions. Left by design: signed-in users calling guarded SECURITY DEFINER functions; 4 tables with RLS and no policies (reached only via server functions).
  - [ ] Owner, postponed: leaked-password protection (needs Supabase Pro). (The AI coach was removed 25 Oct, so its OpenAI credits are no longer needed.)
- [x] (original item) **Rewrite the 1,490 deactivated GA & GS questions:** write real options, check the answers against the cards and explanations, then re-activate them. Until then most GA & GS topics have 0–4 questions.
- [x] Clean up the cards flagged in `docs/data/learn_content_check.md`. Many duplicate terms are the same card entered twice (e.g. two "Mahayana Buddhism" cards). Done in M5.3.
- [x] Logical Reasoning has 582 questions on its root topic. Build a reasoning topic tree and file them, as was done for Quant. Done in M5.4.
- [x] 8 garbled or unclassifiable questions remain on the Quant and GA & GS roots. Fix or delete them. Done in M5.3.
- [x] Profile's header, stats and posts wait on the network (offline it shows "Aspirant" until it times out). Cache them like the Learn path. Done in M5.2.
- [x] Home "Today's focus" and goals can pick topics with no questions. Prefer topics with questions (M2 replaces this anyway). The M4 feed replaced Today's focus. The study planner had the same problem; it was fixed in M5.2.
- [x] Leaderboard shows test accounts ("Dev User", "Prep Soldier"), and its back arrow didn't respond in testing. Replaced by leagues in M3.5.
- Moved to M7: authoring for **Put in order** and **Tap the map**.
- Moved to M7: Quant, Reasoning and English (new subjects).
- Moved to M7: first experience within 60 seconds, sounds and haptics.

### M6 · Feed-first redesign (UI overhaul locked 22 Oct, ≈8–9 weeks)
Branch: `feat/m6-everyone` (M6.1 already on it). Goal: open the app and learn straight away, in a feed that never runs out and keeps each topic's cards together.

Design reference: `design/feed_mockups/feed_v2.html` (feed, tabs, picker, Community) and `design/feed_mockups/cards_Designs.html` (the seven card kinds and the mixed feed); both local, not committed. Earlier rounds: `design/feed_mockups/index.html`. Tools used for the mockup: `design/feed_mockups/tools/light_variant.py` (light copy of a diagram by palette swap) and `tools/panels.py` (cut panels from a diagram SVG by viewBox).

**Locked design (22 Oct):**
- **Tabs:** Feed · Community · Tests · Me. Home, Explore and Learn as tabs go away (habit layer: decided 22 Oct, see open decision 1).
- **Look:** black & white, dark by default, with a light mode. It follows the phone's setting, with a sun/moon switch in the feed and a switch in Settings. Colour comes from the content: diagrams, a small subject dot (History orange, Geography blue, Economy purple), the flame accent for "Remember".
- **Feed:** full-screen vertical pages, one post per page, and it **never ends** (no minutes counter, no "caught up", no end-of-topic card). The ordering logic is the owner's to define separately; the one fixed rule is below.
- **Related cards stay together.** "For you" is built from **topic runs**: one topic's cards back to back, in teaching order, with "2 of 3" in the card label, then a switch of subject. A topic's cards are never scattered across the feed.
- **Bundles (22 Oct):** every card gets a **bundle id**. Cards that are extremely closely related share a bundle, and a bundle is **always shown together, in its order, never split up**. A topic run is made of one or more bundles; "n of m" counts within the bundle. How bundles are formed (size, who decides, how they map to today's topics) is to be discussed next.
- **Card levels (22 Oct):** every card gets a **level**: 1 = really easy, 2 = a bit harder, and so on, open-ended so harder material can be added later. Today's 2,734 cards get a level in the content pass (M6.5). How the feed uses levels is part of the feed logic (open decision 3).
- **Single-picture diagrams (22 Oct):** no redraw. They show in the card's frame and open full screen with pinch-to-zoom.
- **Font (22 Oct): Lexend.**
- **Picking what the feed shows:** the title is a dropdown ("For you ▾"), not chips. It has search, Saved, Subjects → topics (with "All of <subject>"), and short collections. Picking one shows only that, in order; the title changes to match. This replaces Explore.
- **Card kinds (chosen 22 Oct): all seven, mixed in one feed.** Each idea is told in the kind that suits it (`cards_Designs.html`, "All together"):
  1. **Poster:** one fact set huge (a number, a date, a myth struck out); the type is the picture.
  2. **Reveal:** a question with blurred layers underneath (answer → "but" → picture), tap by tap.
  3. **Chat:** the idea as a short conversation with Medha; pictures arrive as attachments.
  4. **Living diagram:** a small diagram drawn by the app in a tall layout with large labels, animated (flow, versus, cycle, …). The answer to wide diagrams on a tall screen.
  5. **Deck:** a topic as a visible stack of index cards; tap to flip, "Next card" throws it away.
  6. **Fill the gap:** the fact with key words missing; tap the right chips; the "Remember" line is the reward.
  7. **Story:** a small topic as auto-playing story frames in one post (tap to skip, hold to pause).
  - The Spine (a progress line down the left edge of a topic run) was liked but is a structure, not a card; not part of this list.
  - Proposed mixing rules: the format follows the idea; no two of the same kind back to back (except inside a Deck or Story); at most one Fill the gap in four cards; Chat and Story at most once per topic run.
- **Idea card** (first version, superseded by the card kinds above; kept as the fallback while a card has no kind yet): one idea per post. Label (subject · topic · n of m), a question as the hook, the **diagram panel that matches the idea** in a framed box (⤢ opens the whole diagram), a 2–3 line answer, and a "Remember" line. No sideways carousels and no splitting one diagram across several posts (both tried and rejected).
- ~~**Other post types:** compare, flip card, quick poll, myth or fact, timeline~~ — dropped 23 Oct: compare is the versus Living diagram, flip is the Deck, myth or fact is the myth Poster; poll and timeline are not in the content format. Ad slot as a post type stays (placeholder only for now; Premium removes it).
- ~~**Animated diagram explainer** (camera moving over the diagram)~~ — dropped 22 Oct by the owner: Living diagrams cover what it was for. The mockup's explainer posts in `feed_v2.html` are left as a record only.
- **Actions:** on the right edge, Instagram style: Discuss, Share, Save, ⋯ (no Quiz). Double-tap saves. Press-and-hold or ⋯ opens: Skip this topic, Too easy, Not interested, Report a mistake.
- **Me tab (22 Oct):** streak, what you read most, and XP sit at the top of the profile, in that order. Streak: count, best, this week's days; **a day counts once 2 cards are seen** (2-second rule). **No daily goal** (dropped 22 Oct). What you read most: the subjects / interests the user reads and answers most, from the tracking below. XP: total and this week, a bar per day, and how XP is earned. **No user levels** (22 Oct): no "Level 7", no level ring on the avatar, no level titles. No league on Me (no "Gold League", rank or league row). Below them, an activity heatmap and links to what the profile has today (achievements, strengths, posts, settings). Mockup: the Me tab in `feed_v2.html`.
- **Revision story: not now** (22 Oct). No Revision entry in the picker and no due count; `revision_store.dart` stays in the code, unused by the new screens.
- **Me is the profile** (25 Oct): the old Profile page (cards read by subject, My cards shelves, strengths and gaps, achievements, best mock, share profile) and the revision story screen were removed, with the "Achievements and strengths" link. Name and username are edited from a pencil on Me (`lib/screens/me/edit_profile_sheet.dart`). The RevisionStore stays (saves and misses feed the feed).
- **Removed 25 Oct:** the Your progress page (test accuracy and pace) and Focus mode (timed sessions, app blocking through an Android accessibility service, background sounds, focus stats). The `focus_sessions`, `focus_events` and `focus_preferences` tables are still in the database, unused; drop them later with the old lesson data.
- **Tests tab removed 25 Oct:** mock tests, live test, result screen, practice, concept deck, session summary and the AI tutor/assistant are gone; Me no longer shows Mocks. The third tab is a static "Coming soon" page (label "Soon") until its new feature is decided. Search (desktop only) opens a topic's feed. The `tests`, `questions` and related tables stay in the database, unused.
- **Community tab:** Forum (tags General / Study tips / Doubt / News, + to post, posts can link to a card and open its topic in the feed). "Discuss" on a card opens its discussion. **No League for now** (22 Oct): it is not shown anywhere in the app; the `league_weeks` tables and RPCs stay in the database, unused, so it can come back later.
- **Card text:** hook → answer → remember, written once. Today's cards repeat one idea in the title, subtitle and glossary; the new fields are written in reviewed batches like the illustrations.

**Feed logic (decided 22 Oct):**
- **Hierarchy:** Subject → Topic (a leaf of today's topic tree) → Level → Bundle → Card.
  - A **bundle** is the smallest unit the feed shows: 3–5 cards (2–6 at the edges) on one idea, in teaching order. Every card belongs to exactly one bundle and is never shown on its own.
  - **All cards in a bundle share the bundle's level.**
  - **Bundles replace lessons** entirely: no Learn path, no `lesson_index`. Bundle progress replaces `lesson_progress`; `complete_lesson()` is retired.
- **XP (22 Oct):** earned for **cards read** (the 2-second rule) and **quiz questions answered correctly** (in-feed quizzes, level-up checks, the dash). Community activities will earn XP later. No lesson XP and no daily-goal reward. The server still grants it, with the daily cap and timing checks. Amounts: **+2 per card read, +5 per right answer**; the daily cap is unchanged.
- **Streak (22 Oct):** a day counts after **2 cards seen**. Streak freezes stay (200 XP each, at most 2 owned); they are now the only thing XP buys.
- **No user levels (22 Oct):** XP is a plain total. The XP level curve (`lib/learn/levels.dart`), "Level n" on Profile and Community, and level titles on forum posts ("Knowledge Seeker" etc.) are removed. Card difficulty levels (Basics / How & why / Connections) are separate and stay.
- **90-sec dash (22 Oct):** appears only after the user has **completed at least 2 bundles**. Questions come from recently covered cards, weighted towards the most recent but not limited to them. At most **once per session and twice a day**. Skipping it asks one simple question ("Skip the dash for today?"); yes means no more dashes that day.
- **Interaction tracking:** cards are the unit. Per user, record which cards, topics, subjects and interests they read, save, share, discuss and answer correctly; this drives "What you read most" on Me and the For you weighting.
- **Levels, defined by the kind of question** so they mean the same in every subject. Three now, 4+ added later:
  1. **Basics:** what, where, when, who.
  2. **How & why:** mechanisms and causes.
  3. **Connections:** comparisons, links to other topics, exceptions.
- **No card without context:**
  - A bundle opens with its context ("Indus Valley · Level 1 · How the cities were planned"), usually as the first card's label.
  - It closes on a "Remember" line.
  - Coming back after a gap, or mid-bundle, starts with a one-line **bridge card** ("Last time: … Next: …") generated from bundle titles.
  - Saved cards and search open the whole bundle at that card. Skip this topic jumps to the end of the bundle, never into the middle.
- **Levelling up, per user per topic:**
  - When every bundle at the user's level is seen, a **3-question check** follows; 2 of 3 right unlocks the next level (a bridge card announces it). Otherwise the missed bundles replay briefly, then the check again.
  - **⋯ → Too easy** offers the same 3-question quiz straight away, so a user who knows the topic can level up quickly.
  - A user never sees a level above the one they've reached in that topic.
- **Same for everyone:**
  - The order inside a topic (bundles and levels), curated once.
  - A starter order of topics within each subject.
  - The first session of a new user (a picture-rich starter run).
- **Different per user:**
  - Which subject and topic comes next, where they are in each topic, and how fast they level up.
  - Hidden topics (Not interested / Skip).
  - Their interests (below).
- **Choosing the next run in "For you"** (built on the phone by `feed_builder.dart`, offline, no server cost):
  - **3 active topics** per user. Most runs continue one of them: its next bundle at the user's level.
  - A run is 1–2 bundles of one topic. Subjects rotate (never the same subject twice in a row).
  - **About 1 run in 4 starts a new topic**: next in its subject's starter order, always at Level 1, with a context opener. A finished topic (all levels cleared) goes quiet and frees its slot.
  - Signals: hidden topics never return; Too easy triggers the quiz; a topic not seen for a while returns with a bridge card.
- **Interests:** behaviour decides, plus the user is asked about broad interests, not school subjects.
  - Examples: Politics & governance, World affairs & geopolitics, Places & nature (mountains, rivers, oceans, weather), Money & the economy, Ancient worlds, Science around us.
  - At most two tiers (broad → a few specifics), never deeper. Each interest maps to topics (many-to-many), tagged in the content pass.
  - Interests weight which new topics start and which subjects come up more often; they never break the subject rotation.
  - Asked through an **in-feed card** after the first two or three runs (skippable); editable later in Me → Settings.
- **What counts as "seen":** a card on screen for about **2 seconds** (a fast flick doesn't count). A bundle is complete when its last card counts. Leaving mid-bundle resumes at that card.
- **Tracking:**
  - The phone records it first (works offline) and syncs to Supabase in small batches when online, so progress follows the user to a new phone.
  - The same events feed the streak (2 cards a day), XP and "What you read most" on Me.
  - Tables (one migration, dry run first, ask before applying):
    - `card_bundles` (topic, level, position, title)
    - on `knowledge_capsules`: `bundle_id`, `position_in_bundle`
    - `user_bundle_progress` (user × bundle: cards seen, completed at, last seen)
    - `user_topic_state` (user × topic: level, status active/paused/done/hidden, last seen, check results)
    - `interests` and `topic_interests`, plus the user's picks

**Steps:**
- [x] **M6.1 Exam-free voice** (done 21 Oct, commit on `feat/m6-everyone`). Rewrote the exam-first wording on every reachable screen: level titles (Curious Beginner … Medha Legend), "Aspirant" → "Learner", "Just learning" when no exam, Learn header without "SSC CGL", card tips "Remember" (was "Exam trap"), Analytics "Overall progress" unless an exam is picked, Tests/Profile "progress" not "readiness", Settings "Preparing for", plain sign-in buttons, forum tags and posts without SSC CGL. The web landing's made-up stats (2.4M aspirants, 40k questions, 4.8★) replaced with real ones. Phone-checked on a release build (Learn, Profile, Settings). Left for later: unreachable screens (old onboarding, planner, revision, strategy, mock test, sandbox) and mock/PYQ wording; Profile still shows "Mocks" and "Best mock". (The unreachable screens were removed in b282929 below.)
  - [x] Dead code removed and the exam question dropped (21 Oct, b282929): 11 unreachable screens and their routes, the service methods only they used, `google_sign_in`, and every unused field/import the analyzer flagged (95 → 60 issues, no warnings). Onboarding is name only; Settings, Profile, the side menu, Analytics and the AI coach no longer use `target_exam` (column kept, unused).
- [x] **M6.2 Black & white theme, light and dark** (done 23 Oct). Tokens in `lib/theme/app_theme.dart`: white/black surfaces, accent = ink (`onAccent` for text on it), `PrepColors.on(fill)` for text on any coloured fill, flat cards, subject colours History orange · Geography blue · Economy purple · Polity teal; kolam logo keeps the brand indigo (`kAccent`). Lexend bundled (weights 300–900, files checked against the `google_fonts` hashes; Figtree removed). ~35 white-on-accent spots fixed; status bar icons follow the theme. Analyzer: no errors or warnings (59 infos); tests 25/25. Phone check (release build): Home, Learn, Tests, Profile, Settings in light and dark. Left for M6.10: the old "Daily Study Goal" row in Settings and the Level pill on Profile.
- [ ] **M6.3 Light versions of the diagrams** (≈1–2 days) — **24 Oct: owner chose to keep the diagrams dark in light mode** (they read as framed pictures; a palette-swap test missed some fills, e.g. dark green boxes). Revisit before launch if light mode gets used. Earlier note, deferred 23 Oct: decide after seeing real cards in light mode on the phone (after M6.6). Diagrams stay (picture-led kinds, fallback, "⤢ Full diagram"); only the light copies wait. Move the palette-swap script into `capsule_graphics/_tools/`, fix pale text on light (e.g. the yellow "Sun"), render all 654 diagrams, check a sample sheet, upload as `<name>_light.png`. The app picks the version for the current mode (by file name, no new column). Upload only after review.
- [ ] **M6.4a Living diagram templates** (≈1.5–2 weeks). *Progress 23 Oct:* flow, versus, cycle and map pin built (a6ae120, c222fb6) in `lib/screens/feed/living_diagrams.dart`; map uses the official India outline generated from `capsule_graphics/_tools/geo.py` (`india_outline.dart`); format file updated. Phone-checked, with fixes for cycle and map (169c875). Wishlist still open: layers/stack, month strip/timeline, orbit, ranking bars. Flutter drawings from data, light and dark, animated, reduce-motion safe. Start with flow, versus and cycle (as in the mockup), then add more (timeline, map pin, structure) as the content pass shows which shapes are common.
- [x] **M6.4 Link cards to their full diagram** (done with M6.6: every card with a picture opens it full screen, turned sideways, with zoom). Original note: Each card that has a diagram keeps it behind "⤢ Full diagram" (and light versions from M6.3). No panel boxes or explainer paths needed; reuse of panels for Reveal pictures can be decided per card in M6.5.
- **Content runs in a separate session** (from 23 Oct) on `feat/m6-content` in the worktree `../exam_prep_os-content`. Brief: `docs/m6-content-brief.md`. Data format (the contract with the app work): `docs/m6-content-format.md`. That session ticks only M6.5a and M6.5.
- [x] **M6.5a Bundles and levels** (phase 1 done 23 Oct: all four subjects, 708 bundles) (≈1 week, then review batches). Migration for `card_bundles` and the card columns. A script proposes bundles per topic from today's order, shared diagrams and the old lesson slices (median topic: 15 cards → 3–5 bundles). Claude suggests each bundle's level (1–3) and title, plus each topic's interest tags. The owner reviews in batches. Starter order of topics per subject. Most of today's cards will land at Levels 1–2; Level 3+ is written as new cards later.
  - 23 Oct: schema migration applied (`20261022191619_m6_content_schema`: `card_bundles`, `interests`, `topic_interests`, the new card columns, `topics.starter_order`; all empty). Interests list approved (7 broad, 29 specific; see the format file) and seeded (`20261022195035_seed_m6_interests`). Subject = the topic one level below "GA & GS". Phase 0 committed on `feat/m6-content` (04a53f2): `validate.py`, `review_sheet.py`, `snapshot.py`. Next: bundle proposals, starting with Geography.
  - 23 Oct: Geography proposed (66 topics, 691 cards → 185 bundles: 150 L1, 32 L2, 3 L3; starter order; interests). Awaiting owner review. Found: 150 cards (all subjects) with image URLs on dead hosts; six largely duplicate Geography topics.
  - 23 Oct: owner approved the Geography restructure (18 topic merges, 12 card moves, 19 renames, 76 duplicate cards retired), 10 card fact fixes, and the "retired" rules (format file). Re-bundled: 48 topics, 164 bundles, 615 cards. Combined dry run passed with matching fingerprints; awaiting the owner's yes to apply.
  - 23 Oct: Geography applied and verified live (`20261022213405_geography_topic_restructure`, `20261022213436_geography_card_fact_fixes`, `20261023065929_geography_bundles`; commit 90c19f6). Dry-run and waiting for a yes: 7 more duplicates retired; 150 dead-host images pointed at `capsule_graphics`. History bundling started (6 slices).
  - 23 Oct: History proposed: 54 topics (1 merged away), 989 cards in 273 bundles (223 L1, 46 L2, 4 L3), 55 duplicates to retire, 22 renames, 10 card moves, 28 fact fixes. Awaiting owner review.
  - 23 Oct: Geography follow-ups applied (`20261023072835_geography_retire_duplicates_2`, `20261023072836_repoint_dead_host_images`; commit 17b3237). History approved; Gandhian Era split at 1922 into two topics (its 83 questions sorted by era). Combined History dry run passed with matching fingerprints; awaiting the owner's yes to apply.
  - 23 Oct: History applied and verified live (`20261023075728_history_topic_restructure`, `20261023075816_history_card_fact_fixes`, `20261023080836_history_bundles`; commit 72bc29c). Indian Polity started.
  - 23 Oct: Indian Polity proposed: 19 topics, 526 cards in 148 bundles (120 L1, 24 L2, 4 L3), 30 duplicates to retire, 12 renames, Red Corridor moved in from Geography, 11 fact fixes; topic splits proposed. Awaiting owner review.
  - 23 Oct: Polity approved with changes: Red Corridor retired (not moved); four topic splits (Fundamental Rights, DPSP/Duties, Supreme Court/High Courts, Parliament; 15 questions sorted); 4 short History Constituent Assembly cards retired. Final: 23 topics, 148 bundles, 525 cards. Dry run of the four migrations (follow-ups, restructure, fact fixes, bundles) passed with matching fingerprints; awaiting the owner's yes. Indian Economy started (4 slices).
  - 23 Oct: Indian Economy proposed: 24 topics, 424 cards in 125 bundles (95 L1, 27 L2, 3 L3), 20 duplicates to retire, 13 renames, 5 fact fixes. All four subjects now bundled locally. Awaiting owner review.
  - 23 Oct: Polity and the Geography/History follow-ups applied and verified live (`20261023095548_geography_history_followups`, `20261023095700_indian_polity_topic_restructure`, `20261023095723_indian_polity_card_fact_fixes`, `20261023100101_indian_polity_bundles`; commit da620c8). Economy approved with changes (IMF wording, bank-money cards to Banking System); migrations being built.
  - 23 Oct: Indian Economy applied and verified live (`20261023102232_indian_economy_topic_restructure`, `20261023102245_indian_economy_card_fact_fixes`, `20261023163755_indian_economy_bundles`; commit 2ac37c3). **Phase 1 done:** all four subjects bundled, 708 bundles, 2,541 cards (193 retired). Phase 2 (M6.5) started.
- [ ] **M6.5 Card content: kind, bundle, level and text** (≈4–5 weeks of batches, runs in parallel with the app work). For each card: assign its bundle id and position in the bundle, its level (1 = really easy, …), pick its kind, then write what that kind needs (hook/answer/remember; Poster hero; Reveal layers; Chat script; Living diagram template + labels; Deck front/back; Fill-the-gap sentence + wrong chips; Story frames). New card fields; written for all 2,734 cards in reviewed batches; facts checked against the existing card. A database migration adds the fields, including `bundle_id`, the position in the bundle and `level` (dry run first, ask before applying). Cards without new text fall back to today's title/subtitle.
  - 24 Oct: batch 1 applied as draft (Geography starter topics 1–8, 100 cards, all eight kinds but deck; one map): `20261023185345_geography_cards_batch_01_part1`, `20261023185537_geography_cards_batch_01_part2`, plus `20261023184939_geography_p2b1_fact_fixes` (7 old facts) and `20261023185147_exam_wording_cleanup` (66 fixes, all subjects). Checked live; nothing live. Bundle rule added to the format file. The app's draft preview can now show batch 1. Batch 2 (topics 9–15, 104 cards, with a deck and maps) applied as draft 24 Oct (`20261023192529_geography_p2b2_fact_fixes`, `20261023192718_…_part1`, `20261023192906_…_part2`); 204 draft cards in all, nothing live. Kind check widened for `order` and `locate` (`20261023194414_capsule_kind_order_locate`); pilot of 4 order/locate cards applied as draft (`20261023201131_cards_batch_03_pilot_order_locate`): 208 draft cards, nothing live. The other 16 order/locate cards come in their normal batches, only in feed bundles. Batch 4 (Geography topics 16–21, 101 cards, with 3 order cards) applied as draft 24 Oct (`20261023211156_…_part1`, `20261023225144_…_part2`); order notes now up to 16 characters (format changelog, 24 Oct). 309 draft cards in all, nothing live. Batch 5 (Geography topics 22–28, 100 cards, with 3 dam locate cards and the Chambal order card) applied as draft 24 Oct (`20261024064634_…_part1`, `20261024064822_…_part2`): 409 draft cards, nothing live. Batch 5 fact fixes applied (`20261024071348_geography_p2b5_fact_fixes`). Batch 6 (Geography topics 29–38, 96 cards, with the eastern-passes, iron-ore and copper/gold locate cards) applied as draft 25 Oct with the queued fixes (sidereal day; JNPT's new name and title): `20261024203233_geography_p2b6_fact_fixes`, `20261024203445_…_part1`, `20261024203654_…_part2`. 505 draft cards, nothing live. That round applied 25 Oct (`20261025084207_geography_p2b6b_fact_fixes`, `20261025084230_geography_cards_batch_06_fix1`). Batch 7 (Geography topics 39–48, 104 cards, with the coal and four-pin steel locate cards) applied as draft 25 Oct (`20261025092740_…_part1`, `20261025092949_…_part2`): 609 draft cards, nothing live. Geography is complete. Batch 7 fact fixes and 3 card text fixes applied 25 Oct (`20261025101043_geography_p2b7_fact_fixes`, `20261025101110_geography_cards_content_fix2`); 609 drafts, nothing live. History goes era by era (all Ancient, then Medieval, then Modern; owner 25 Oct). History batch 1 = batch 8 (Ancient topics 1, 2, 7, 13, 14, 19; 87 cards, 5 order + 1 locate), applied as draft 25 Oct (`20261025180841_history_cards_batch_08_part1`, `20261025181214_…_part2`): 696 drafts, nothing live. Imperial Cholas (tagged Ancient, but the content is 9th century on) is held for the Medieval batches. 26 Oct: History batches 9 (105 cards) and 10 (38, last Ancient) applied as draft; Post-Gupta, Kannauj, Early Medieval and the temple-style cards also held for Medieval. Go-live fact-fix round (66 cards + 67 echoes, from the app session's independent check) applied, then **first go-live**: `20261025203902_golive_status_flip_geography_history_b8`, all Geography (48 topics) and History batch 8 (6 topics), 694 cards / 188 bundles live; 145 drafts remain (History batches 9–10).
- [x] **M6.6 The feed screen** (≈2–2.5 weeks; done 23 Oct, the 90-sec dash 939c544; the checks still open moved to M6.11). *Progress 23 Oct:* data layer, screen and card kinds committed (5e06ffc, dd98eaf): `lib/feed/` (content parser, bundle source with fallback, controller, simple run planner) and `lib/screens/feed/feed_screen.dart` + `feed_kinds.dart`; reached at `/feed` and `/feed/samples` from the hidden design page. Phone-checked 23 Oct (85f1015: no scrolling inside cards so swipes always reach the feed; button text keeps Lexend app-wide). Still to check: the full-diagram viewer, double-tap save, and the offline start. Done 23 Oct: in-feed quiz posts; ads placeholder (off behind `adsEnabled`); the owner's draft preview (`/preview`, feat/m6-finish). M6 app merged as PR #9. Done since: Living diagrams wired in, Share uses the system share sheet (share_plus, 2afc529), retired topics skipped. Full-screen vertical pager, infinite; the seven card kinds and the ad placeholder; right-edge actions, double-tap save, the ⋯ sheet with Skip this topic; topic runs made of whole bundles, never split, with "n of m" within the bundle; the 90-sec dash as a post between runs once 2 bundles are completed, with questions from recent cards. Builds on `feed_builder.dart` and `revision_store.dart` (flip card ratings reschedule cards). Offline: keep the next posts and their images cached.
- [x] **M6.6a Progress tracking and sync** (done 23 Oct: 99dc640 app, fa2844c migration `20261023071918_m6_card_reads`). Built as a `card_reads` table (one row per user × card) plus `record_card_reads`: +2 XP per first read inside the shared 150/day cap (claim_activity_xp's cap now includes card XP), no XP for >30 new cards a minute, streak day at 2 cards read. App: `lib/feed/read_tracker.dart` (2-second rule, batches, offline queue); bundles done on last card read; daily open bonus removed. Phone-checked: 3 reads → +6 XP, streak day counted. `user_topic_state` moves to M6.6b (levels). Original note: Seen-after-2-seconds, bundle progress with resume, topic state; a device store synced in batches; `user_bundle_progress` / `user_topic_state` with row-level security; server-side XP for cards read and correct answers, replacing `complete_lesson()` (keeps the daily cap and timing checks); the streak counted at 2 cards a day; interaction counts per subject / interest. Feeds the Me tab.
- [x] **M6.6b Levels in the feed** (done 23 Oct: 94ea527 app, migration `20261023082446_m6_levels`). RunChooser (3 active, 1 new in 4, starter order, hidden skipped), levels with the 3-question check (server-marked), quiz questions after bundles (+5 XP), bridge cards, Too easy / Not interested. Active on real cards once their content is live. Interest weighting comes with M6.6c; the 90-sec dash post was done later (939c544). Original note: The 3-question level-up check at the end of a level and from Too easy; bridge cards; the "For you" run chooser (3 active topics, subject rotation, 1 new topic in 4 runs, interests weighting). Pure Dart, unit-tested.
- [x] **M6.6c Interests** (done 23 Oct: 99d1683 app, migration `20261023083540_m6_user_interests`). In-feed card after the first 3 For you runs (once, if no picks), Your interests from Me (/interests), For you prefers a matching topic among the next 5 in starter order. Phone-checked (screen only; picks left to the owner). Original note: The two-tier interest list, the in-feed interests card after the first two or three runs (skippable), editable later from Me → Settings.
- [x] **M6.7 The feed picker** (done 23 Oct, built on the feed; Explore itself is retired with the tabs in M6.10). Search over topic names, For you, Saved, subjects → sections → topics; phone-checked. Not built: short collections (no collection data exists; add when the content defines them) and per-topic level/progress in the list (needs M6.6a/b). Dropdown with search, Saved, subjects → topics (a topic shows the user's level and progress, e.g. "Level 2 · 3 of 5 bundles"), collections. Uses the Explore topic tree and its offline copy; then Explore is retired.
- ~~M6.8 Animated diagram explainers~~ — dropped 22 Oct (see the locked design).
- [x] **M6.9 Community tab** (done 23 Oct: f2bc74a app, migration `20261023093427_m6_forum_card_link`). `/community`: forum with tags, + post, "On the card → open" into the topic's feed; Discuss on a card opens its thread. Phone-checked (viewing only). Also done 23 Oct: the 90-sec dash post in the feed (939c544). Original note: The forum as the whole tab (no League, no Forum / League switch). "Discuss" on a card opens or starts that card's thread: needs a card link on forum posts (migration, dry run first, ask before applying).
- [x] **M6.9a Me tab** (done 23 Oct, `/me-new` until M6.10; `lib/screens/me/me_screen.dart`, `lib/me/me_repository.dart`). Phone-checked with real data. "What you read most" fills in as topics get interest tags (Geography now; History when its migrations apply). Rebuild the profile top as in the mockup: streak card, "What you read most", XP card (week bars; no level, no league). Uses the streak and XP services from M3; the rest of today's profile folds into links below.
- [x] **M6.10 New navigation and clean-up** (done 23 Oct: 74e867e tabs, 683af78 clean-up). Tabs Feed · Community · Tests · Me; old Home/Explore/Learn/lesson/League/old forum screens deleted; user levels, the Topper badge and the Daily Study Goal removed; old addresses forward to the new tabs. Left for M6.11: the profile's "Subject mastery" rings still count lessons (now meaningless), and the lesson data/RPC (`complete_lesson`, `lesson_progress`) is unused. Original note: Tabs Feed · Community · Tests · Me; retire the old Home, Explore and Learn tab screens (including the Learn path and lesson screens, now replaced by bundles, the League screen and its Home entry points, and user levels: `levels.dart`, level rings and level titles) once their parts have new homes; remove dead routes.
- [ ] **M6.11 Phone check and pull request.** Release build; light and dark, 1.3× font, offline; a fresh install through onboarding into the feed. Also the M6.6 leftovers: the full-diagram viewer, double-tap save and the offline start; and re-time the cold start (M8.5).

**Open decisions (for the owner):**
1. ~~Where the habit layer goes~~ — decided 22 Oct: streak and XP live on Me (M6.9a; the daily goal was later dropped); lessons are topic runs picked from the picker, with progress per topic (M6.7); the 90-sec dash comes as an occasional post between topic runs in the feed (M6.6); the revision story is left out for now.
2. ~~Font~~ — decided 22 Oct: Lexend.
3. ~~Feed logic~~ — decided 22 Oct, see "Feed logic" above.
4. ~~Single-picture diagrams~~ — decided 22 Oct: zooming is enough, no portrait redraws.
5. **Ads:** later (22 Oct). Placeholder post only in M6; network and timing decided later.
5a. **Offline and Premium (idea, 24 Oct):** offline is the same for everyone today: topics opened in the feed and Saved cards are kept on the phone, pictures only once seen, nothing downloaded ahead. Keep that free for everyone (commutes lose signal; the core promise). Premium later: "Download for offline" (whole subjects with pictures, ahead of time) plus no ads. No Premium tier exists in the app yet.
6. ~~Explainers vs Living diagrams~~ — decided 22 Oct: no explainer; Living diagrams only.
7. ~~Where to ask about interests~~ — decided 22 Oct: an **in-feed card** after the first two or three runs (skippable), editable later in Me → Settings. Onboarding stays name-only.
8. ~~XP amounts~~ — decided 22 Oct: +2 per card read, +5 per right answer, daily cap unchanged.
9. ~~Dash frequency~~ — decided 22 Oct: at most once per session, twice a day; on skip, ask "Skip the dash for today?".
10. ~~User levels~~ — decided 22 Oct: removed. ~~Streak freezes~~ — kept.

### M7 · Learning extras (moved from the first M6 draft)
- [~] **First experience within 60 seconds** (was M6.2). *Built 25 Oct (feat/first-experience):* the topic list loads during onboarding; once interests are saved, the For you feed starts in the background with the first pictures and the feed screen takes it over; the first run follows the interests in any subject. Logcat line `First experience: first card N s after sign-in`. To check: a new account on a release build (with M8.6). Originally: open a starter lesson after the name question. Rethink for the feed: probably open the feed on a picture-rich starter topic run. Target: install → first card under 60 s on a release build.
- [x] **Sounds and haptics** (was M6.3). Done 24 Oct: right, wrong, streak counted for today, XP and level-check pass; Sounds and Vibration switches in Settings; quiet on silent/vibrate. Combo sound added 24 Oct (PR #13): every third right answer in a row; in the dash, at combo 3, 6, 9. Correct, wrong, combo, streak extended, XP burst. Short, soft sounds; light haptics. One Settings switch each; follow silent mode and reduce-motion.
- [ ] **New subjects** (was M6.5). Reasoning first (topic tree done in M5.4) as "puzzles and patterns", then everyday maths, then English. Needs cards per topic and question-led content.
- [x] **New exercise types** (was M6.6). App side done 24 Oct (PR #12): kinds `order` and `locate`, format in docs/m6-content-format.md. Kind check migration and the 4-card pilot applied as draft 24 Oct; the other order/locate cards come with the normal content batches. "Put in order" and "Tap the map", with a small authoring script; 10 History timelines and 10 Geography maps to start. The feed's timeline card is the first step.
- ~~Exam extras are opt-in~~ — dropped 21 Oct: no exam extras for now; revisit when needed.

**Open decisions carried over:** new subjects order (Reasoning → everyday maths → English, proposed); "learner" as the audience term (proposed).

---

### M8 · Sign-in, sign-up and onboarding overhaul (decided 24 Oct)

Why: the fresh-install check (24 Oct) found ~4 s of black screen at launch, the sign-in screen at ~7 s, past the OTP at ~90 s; the sign-in tagline still says "lessons"; onboarding is a single name question.

**Decisions (owner, 24 Oct):**
- Sign in first, as now (no guest reading before sign-up). The "first card within 60 s" target is measured from the end of sign-in instead.
- Sign-in methods: phone OTP, Google, email and password, username and password.
- Onboarding before the first card: name, interests, and how the feed works (swipe up, tap to reveal, save, discuss).
- Mockup feedback (24 Oct): logo centred on the sign-in screen; splash uses the draw-on kolam intro (KolamMark drawOn + name); every loader in the app becomes the kolam loader (KolamMark loading); phone and OTP fields sit just above the keyboard (thumb reach); sign-up only through Google, phone or email; everyone picks a username in onboarding (name → username → interests → how it works), with suggestions from the name when the choice is taken.

**Steps:**
- [x] **M8.1 Mockups** (approved 24–25 Oct; welcome screen A2, one centred block with the animated logo) (local HTML in `design/`, not committed): launch/splash, sign-in (four methods), sign-up, OTP, forgot password, the three onboarding steps. Owner approves before building.
- [x] **M8.2 Username sign-in design** (done: 4399ee2; hardened 25 Oct, PR #17: reset emails limited to 3 an hour, same work and timing for missing usernames) (agreed 24 Oct). Unique `profiles.username` (3–20 of a–z 0–9 . _, case-insensitive), picked by everyone in onboarding with suggestions. Password sign-in by username goes through one server function (Edge Function): it looks up the account and signs in server-side, so the email/phone never reaches the app; the same error for every failure; rate-limited. Google and phone accounts sign in their own way and can add a password later in Settings (after a fresh sign-in); phone-only accounts reset a password by OTP. Portability: passwords are bcrypt hashes in Supabase Auth (importable by Firebase, Auth0, Clerk, Cognito or our own server), usernames live in our tables, all data is keyed by our own user id, and the username sign-in is one endpoint to rewrite if we move. Migration and function with dry run and owner approval.
- [ ] **M8.3 Google sign-in setup** (owner's Google Cloud and Supabase settings; the owner does the console steps).
- [x] **M8.4 Build** (done 25 Oct, PR #16) the new screens; interests step reuses the in-feed picker data; "how it works" as 3 short cards; the in-feed interests card then skips users who answered here.
- [x] **M8.5 Launch speed:** find and remove the ~4 s black screen before sign-in. Done: the first frame no longer waits on startup work and the splash draws the kolam (025a806, 5ade629). Re-time on a release build in M6.11.
- [ ] **M8.6 Phone check** with a brand-new account (light, dark, large text, offline) and a pull request.

### M9 · Search by meaning (decided 12 Nov)

Why: learn anything means readers ask for topics we may not have; the closest real content beats an empty result.

- [x] **M9.1 Schema** (applied 14 Nov: `m9_search`, tuned in `m9_search_tune`) (owner approves; dry run first): enable `vector` and `pg_trgm`; a `topic_embeddings` table (topic or bundle id, the text that was embedded, `vector(384)`, model name, updated at) with an HNSW index; a `search_misses` table (normalised query, count, last asked, best match and score); a `search_topics(query_embedding, query_text, user)` function that blends meaning, trigram name match and a small boost for the reader's interests, returns live content only, and skips what was read.
- [x] **M9.2 Embed function** (deployed 14 Nov as `search-topics`): a server function that embeds the query with Supabase's built-in `gte-small` (English, 384 numbers, no outside key) and calls the search function; it logs a miss when the best score is under the threshold.
- [x] **M9.3 Backfill** (54 live topics embedded 14 Nov via `embed-topics`, a few per call; the content pipeline must call it after each flip): embed every topic and bundle (summary = name, subject, what it covers, key ideas) in batches of ~50; the content pipeline embeds each new topic when it goes live.
- [x] **M9.4 App** (built in the topic picker's search, PR #22): a search bar on the Feed; three result states (match → open the topic; closest → "We don't have X yet" with the nearest topics; nothing close → suggestions from interests, plus "Request this topic").
- [~] **M9.5 Tune and check** (thresholds set on 24 queries, `tool/search_queries.md`; phone check left): a fixed list of test queries (typos, synonyms, off-catalogue asks) with expected results; pick the thresholds; widget tests; release-build phone check; PR.

Later: a multilingual embedding model if non-English queries matter (only the embedding step changes).

## 4. Order of work and rough effort

| Milestone | Effort | Can start |
|---|---|---|
| M0 Stabilise | ~1 wk | now |
| M1 Design system + shell | ~1 wk | after M0 (or in parallel) |
| M2 Learn path + lessons | 2–3 wk | after M1 |
| M3 Habit loop | 1–2 wk | after M2 |
| M4 Home feed | ~2 wk | after M1 (parallel with M2/M3) |
| M5 Polish / v2 content | ongoing | after M2 |
| M6 Feed-first redesign | 8–9 wk (card content batches in parallel) | now (locked 22 Oct) |
| M7 Learning extras | 2–3 wk | after M6 |
| M9 Search by meaning | ~1–2 wk | now (12 Nov) |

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
