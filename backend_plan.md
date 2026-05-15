# 🏗️ Exam Prep OS: Backend & DB Schema Plan (Supabase)

This document defines the **Adaptive Decision Engine** and its supporting database architecture.

## 1. ⚙️ Supabase Setup
- **Project**: `exam_prep_os`
- **Auth**: Email/Password + Google Provider.
- **Database**: PostgreSQL with PostGIS and PGVector.
- **Automation**: `update_updated_at_column()` trigger attached to all tables.
- **Standards**: All timestamps use `TIMESTAMPTZ` for global consistency.

---

## 2. 🗄️ Database Schema (Production Hardened)

### `profiles`
- `id`: uuid (references auth.users, NOT NULL)
- `target_exam`: text
- `study_hours_daily`: int
- `streak_count`: int
- `total_xp`: int
- `onboarding_completed`: boolean
- `created_at`: TIMESTAMPTZ (DEFAULT: NOW())
- `updated_at`: TIMESTAMPTZ (DEFAULT: NOW())

### `topics` (Strict Hierarchy + No Self-Ref)
- `id`: uuid (PK)
- `parent_id`: uuid (references topics.id, RESTRICT)
- **Constraint**: `CHECK (parent_id != id)`
- **Constraint**: `CHECK ((parent_id IS NULL AND subject IS NOT NULL) OR (parent_id IS NOT NULL AND subject IS NULL))`
- `name`: text (NOT NULL)
- `weightage`: float
- `is_active`: boolean (default: true)
- `created_at`: TIMESTAMPTZ (DEFAULT: NOW())
- `updated_at`: TIMESTAMPTZ (DEFAULT: NOW())

### `questions` (Safe JSON + Bounds)
- `id`: uuid (PK)
- `topic_id`: uuid (references topics, NOT NULL, RESTRICT)
- `question_text`: text (NOT NULL)
- `options`: jsonb (NOT NULL)
- `correct_option`: int (NOT NULL)
- **Constraint**: `CHECK (jsonb_typeof(options) = 'array' AND jsonb_array_length(options) > 0 AND correct_option >= 0 AND correct_option < jsonb_array_length(options))`
- `difficulty`: int (CONSTRAINT: 1-5)
- `tags`: text[]
- `is_active`: boolean (default: true)
- `created_at`: TIMESTAMPTZ (DEFAULT: NOW())
- `updated_at`: TIMESTAMPTZ (DEFAULT: NOW())

### `user_attempts` (Sequential + Positive Time)
- `id`: uuid (PK)
- `user_id`: uuid (FK -> profiles, NOT NULL, CASCADE)
- `question_id`: uuid (FK -> questions, NOT NULL, RESTRICT)
- `session_id`: uuid (groups practices)
- `is_correct`: boolean (DEFAULT: FALSE)
- `time_taken_seconds`: int (CONSTRAINT: >= 0)
- `mistake_category`: ENUM ('concept', 'calculation', 'time_pressure', 'silly_error')
- `created_at`: TIMESTAMPTZ (DEFAULT: NOW())
- `updated_at`: TIMESTAMPTZ (DEFAULT: NOW())

### `user_topic_performance` (Mathematical Integrity)
- `user_id`: uuid (PK)
- `topic_id`: uuid (PK)
- `accuracy`: float
- `avg_time_seconds`: float
- `total_attempts`: int (CONSTRAINT: >= 0)
- `correct_attempts`: int
- **Constraint**: `CHECK (correct_attempts <= total_attempts)`
- `level_1_accuracy` to `level_5_accuracy`: float
- `created_at`: TIMESTAMPTZ (DEFAULT: NOW())
- `last_updated`: TIMESTAMPTZ

### `study_plans` (Behavioral Tracking)
- `id`: uuid (PK)
- `user_id`: uuid (FK -> profiles, NOT NULL, CASCADE)
- `topic_id`: uuid (FK -> topics, NOT NULL, RESTRICT)
- `scheduled_date`: date (NOT NULL)
- `status`: ENUM ('pending', 'completed', 'missed') (NOT NULL)
- `completed_at`: TIMESTAMPTZ (Tracks exact finishing time)
- `priority`: int (CONSTRAINT: 1-5)
- `execution_order`: int (CONSTRAINT: > 0)
- `estimated_time_minutes`: int
- `generated_by`: text
- `ai_reason`: text
- **Constraint**: UNIQUE(user_id, topic_id, scheduled_date)
- `created_at`: TIMESTAMPTZ (DEFAULT: NOW())
- `updated_at`: TIMESTAMPTZ (DEFAULT: NOW())

### `topic_revision` (Retention Cycle Guard)
- `id`: uuid (PK)
- `user_id`: uuid (FK -> profiles, NOT NULL, CASCADE)
- `topic_id`: uuid (FK -> topics, NOT NULL, RESTRICT)
- `next_revision_date`: date (NOT NULL)
- `cycle_count`: int (CONSTRAINT: IN (1, 3, 7, 15))
- **Constraint**: UNIQUE(user_id, topic_id)
- `created_at`: TIMESTAMPTZ (DEFAULT: NOW())

---

## 3. 🧠 Adaptive Decision Engine Logic

### A. Weakness Score ($W$)
- **Formula**: `(1 - accuracy) * 50 + (LEAST(days_since_last_attempt, 30) / 30.0) * 30 + (concept_mistake_ratio * 20)`
- **Goal**: Prioritize healing topics with high concept errors and low recency.

### B. Efficiency Index ($E$)
- **Formula**: `(TargetTime / ActualTime) * Accuracy`
- **Goal**: Measure "Speed vs Accuracy." Score > 0.8 triggers difficulty progression.

### C. Mastery Levels
- **Weak** ($M < 40$): Focus on foundation + level 1 questions.
- **Improving** ($40-70$): Focus on variety + level 2/3 questions.
- **Strong** ($70-90$): Timed drills + level 4 questions.
- **Mastered** ($> 90$): Maintain via spaced repetition.

### D. Revision Priority ($RP$)
- **Formula**: `(DaysPastDue / TotalInterval) * WeaknessScore`
- **Goal**: Ensure the user never forgets strong topics while fixing weak ones.

---

## 4. ⚡ Automation & Performance
- **Partial Indexing**: `idx_revision_due_now` (Today or Earlier).
- **Division Safety**: `CASE WHEN total_attempts = 0 THEN 0 ELSE ... END`.
- **Triggers**: `update_updated_at_column` and `update_performance_stats`.
