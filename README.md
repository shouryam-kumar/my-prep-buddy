# Medha

Medha is a micro-learning app for short breaks: a metro ride, a queue, ten minutes between meetings. Instead of dense PDFs, you swipe through bite-sized cards on topics you pick, answer quick checks, and keep a daily streak.

It's built with Flutter (Android, iOS, web, desktop) and Supabase.

## What's in the app

- **Feed**: the main screen. Cards come in bundles, and each bundle covers one level of a topic: *Basics*, *How & why*, then *Connections*. A short check at the end of a level unlocks the next one. Card kinds include text cards, illustrated cards, cloze (fill-the-gap) and other exercises, quizzes, and app-drawn "living diagrams".
- **Personal pacing**: everyone reads a topic in the same order, but each person sets their own pace. Up to three topics are active at a time, with new topics rotated in. An in-feed card asks about broad interests (politics, mountains, the modern world, …) rather than school subjects.
- **Habit layer**: streaks, XP and streak freezes. XP is granted only on the server (`grant_xp`, logged in `xp_events`), so the client can't edit totals.
- **Community**: posts and discussion threads, which can link back to a card.
- **Me**: profile, what you read most, streak, interests and settings, with light and dark themes.
- **Accounts**: username and password (a Supabase Edge Function), phone, or Google sign-in.
- **Focus extension** (`medha_extension/`): a Chrome extension that blocks distracting sites during a focus session.

## Project layout

```
lib/
  feed/        feed engine: bundles, topic state, run chooser, read tracking
  learn/       lesson engine, feed builder, repositories
  screens/     UI by area (auth, feed, community, forum, me, …)
  services/    Supabase, auth, notifications, streaks, startup
  widgets/     shared widgets and the Medha design kit (kolam mark, motion, loaders)
  theme/       colour system and typography
supabase/
  migrations/  every schema change, named after its applied version
  functions/   Edge Functions (username-auth)
test/          widget and unit tests
tool/          content checks (dart run tool/content_check.dart, tool/feed_card_check.dart)
scripts/       archived one-off content import scripts and early seed SQL
medha_extension/  Chrome focus extension
```

## Running it

Requires the Flutter SDK (Dart ^3.11) and a Supabase project.

1. Copy `.env.public.example` to `.env.public` and fill in:
   - `SUPABASE_URL`, `SUPABASE_ANON_KEY`
   - `GOOGLE_WEB_CLIENT_ID`, `GOOGLE_IOS_CLIENT_ID` (only for Google sign-in)
2. Apply the schema: `supabase db push` (or run the files in `supabase/migrations/` in order).
3. Run the app:

   ```sh
   flutter pub get
   flutter run
   ```

4. Run the tests with `flutter test`.

`.env.public` holds only public, client-side values; it's gitignored so each checkout points at its own project.

## How it's built

Development happens in milestones, one branch and one pull request each, with a commit for every step. Database changes go through reviewed migrations.

## License

The source code is licensed under the [Apache License 2.0](LICENSE).

Learning content (card text, questions, illustrations, audio and other media in `assets/`, and content data in `supabase/` and `scripts/`) and the Medha name and logo are **not** covered by that licence. They are © Shouryam Kumar, all rights reserved. See [NOTICE](NOTICE).
