# 🧠 Prep Buddy: Advanced Study Planner (V2) Analysis & Proposal

This document analyzes the current "V1" Study Planner and outlines the architecture for a "V2" **Time-Buffered Score Engine**.

---

## 🔍 Current State Analysis (V1 Heuristic Engine)

The current planner operates on a **Priority Injection** model. It scans for specific triggers (Revisions Due, Critical Weaknesses) and injects them into a 7-day calendar.

### ✅ Strengths
- **Retention First**: Spaced Repetition (SRS) tasks are prioritized to prevent memory decay.
- **Strategy Aware**: Respects the user's "Tactical Strategy" (e.g., Quant vs. Verbal focus).
- **Emergency Handling**: Detects and schedules "Remedy" tasks for topics with critically low accuracy.

### ❌ Weaknesses ("The Unwired Gaps")
1.  **Time Blindness**: It creates tasks regardless of the user's `study_hours_daily`. A user might get 5 hours of work for a 2-hour window.
2.  **No Path to 100%**: It fixes weaknesses but doesn't systematically move the user through the "New Content" needed to finish the syllabus before the exam date.
3.  **Static Difficulty**: It doesn't adjust question difficulty. A "Master" and a "Beginner" get the same generic "Practice" task.
4.  **Recency Neglect**: It doesn't track "Days since last studied," leading to some topics being neglected for weeks if they aren't "critically weak."

---

## 🚀 Proposal: The V2 "Time-Buffered Score Engine"

Instead of "picking topics," the V2 engine treats the user's daily study time as a **Bucket** and the topics as **Items** with different "Study Weights."

### 1. The Topic Scoring Formula ($S$)
Every topic in the syllabus gets a dynamic score every day:
$$S = (W \times 0.4) + (D \times 0.3) + (R \times 0.2) + (I \times 0.1)$$

- **$W$ (Weakness)**: $(1 - \text{Accuracy})$. Higher score for lower accuracy.
- **$D$ (Decay)**: Days since last studied. Higher score for "stale" topics.
- **$R$ (Relevance)**: Exam weightage/importance.
- **$I$ (Incompleteness)**: $1 - \text{Learning Progress}$. Higher score for "New" content.

### 2. The Daily "Time Bucket" Allocation
The planner will fill the user's `study_hours_daily` (e.g., 120 mins) using a balanced ratio:
- **40% Fix (Weakness)**: High $W$ score topics.
- **30% Maintain (Revision)**: SRS tasks due today.
- **30% Grow (Syllabus)**: High $I$ score topics (New content).

### 3. Smart Task Generation
Tasks won't be generic. They will be "prescriptions":
- **Mastery < 50%**: *Foundation Drill* (Focus on Level 1-2 questions + Theory Cards).
- **Mastery 50-80%**: *Performance Sprint* (Focus on Level 3 questions + Timed solving).
- **Mastery > 80%**: *Elite Challenge* (Focus on Level 4-5 questions + Shortcut analysis).

---

## 🛠️ Proposed Implementation Steps

### Phase A: Database & Service Prep
- Add `last_studied_at` column to `user_topic_performance`.
- Update `SupabaseService` to fetch user `study_hours_daily` from the profile.

### Phase B: The Selection Logic
- Implement the `calculateTopicScore()` helper.
- Build the "Bucket Filler" loop that stops adding tasks once `total_estimated_minutes >= daily_limit`.

### Phase C: UI Feedback
- Update the `PlannerScreen` to show "Daily Capacity" (e.g., "105/120 mins allocated").
- Add "Topic Score" tooltips to show *why* a task was recommended.

---

## 🎯 Success Criteria
- The user is never overwhelmed by more work than they committed to.
- 100% syllabus coverage is achieved by the target exam date.
- The "Weakness Score" across all subjects shows a steady downward trend.

---
**Next Step**: If approved, I will begin by refactoring the `generateDailyStudyPlans` method in `supabase_service.dart` to implement this score-based bucket logic.
