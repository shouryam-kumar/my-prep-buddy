# scripts/

One-off tools from Medha's early content work, kept for the record. The app does not use them.

- `content_import/`: Python and JS scripts that parsed past-year question PDFs, cleaned the topic taxonomy and turned history batches into SQL. Most of them write to paths relative to the repo root (and a few to absolute paths on the original machine), so run them from the repo root if you run them at all.
- `sql/`: hand-written seed and fix-up SQL from before the project used `supabase/migrations/`. Everything that matters now lives in `supabase/migrations/`.

Current tooling lives in `tool/` (Dart content checks, run with `dart run tool/<name>.dart`).
