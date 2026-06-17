# 🛡️ Technical Specification: Robust Self-Correcting Study Engine

This document defines the high-level logic and mathematical pillars for the "Robust" tier of the Prep Buddy Planning Engine.

---

## Pillar 1: The Triage Protocol (Automated Pruning)
**Goal**: Prevent "Plan Collapse" when time runs out.

- **Formula**: `TopicPriority = (ExamWeightage * 0.7) + (UserWeakness * 0.3)`
- **Logic**:
    - When `Required_Velocity > User_Daily_Capacity`, the engine enters **Triage Mode**.
    - It sorts all remaining topics by `TopicPriority`.
    - It moves topics in the bottom 20% to a "Secondary Bucket" (Optional) until the `Required_Velocity` drops back to a sustainable level.
- **Outcome**: You might not finish the *entire* syllabus, but you are guaranteed to finish the *highest-scoring* 80%.

---

## Pillar 2: Subject-Specific Velocity ($V_{sub}$)
**Goal**: Account for the fact that a user might be a "Math Whiz" but a "Slow Reader."

- **Calibration**: 
    - `SubjectFactor = ActualTimeSpent / EstimatedTime`
    - The engine tracks this over the last 5 tasks per subject.
- **Logic**:
    - If your `SubjectFactor` for Mathematics is 1.5, the engine automatically increases the `estimated_minutes` for all future Math tasks by 50%.
    - To compensate, it searches for subjects with a `SubjectFactor < 1.0` and compresses them.
- **Outcome**: The 7-day view stays realistic to *your* actual reading and solving speed.

---

## Pillar 3: The "Revision Tax" (SRS Lockdown)
**Goal**: Guarantee long-term retention over short-term "checking boxes."

- **Logic**:
    - Before any "New Content" is planned, the engine calculates the **Revision Load** (topics where `DaysPastDue > 0` in the SRS table).
    - **Rule**: `Daily_New_Content_Time = User_Daily_Hours - Revision_Load_Time`.
    - If `Revision_Load_Time` exceeds 50% of your daily hours, the engine forces a **"Consolidation Day"**—no new topics are added until your retention baseline stabilizes.
- **Outcome**: Prevents the "Waterfall Effect" where you study everything but remember nothing.

---

## Pillar 4: The Validation Loop (Mock Alignment)
**Goal**: Sync "Perceived Progress" with "Actual Performance."

- **Constraint**: Every topic has two states: `Theory_Mastery` (Plan-based) and `Performance_Mastery` (Mock-based).
- **Logic**:
    - If `Theory_Mastery > 80%` but `Performance_Mastery < 40%` (based on recent Mock Tests), the engine triggers an **"Integrity Alert."**
    - It marks the topic as **"Invalidated"** and schedules an emergency "Remedy Drill" instead of proceeding to the next advanced topic.
- **Outcome**: Your dashboard reflects your *actual* exam readiness, not just how many pages you've read.

---

## 🛠️ Data Infrastructure Requirements

| Field | Table | Description |
| :--- | :--- | :--- |
| `weightage_rank` | `topics` | Global rank of importance (1-100). |
| `subject_velocity` | `profiles` | JSON object storing factors per subject. |
| `last_mock_accuracy` | `user_topic_performance`| Latest score from a full/sectional mock. |
| `triage_status` | `study_plans` | Enum: `Core`, `Secondary`, `Pruned`. |

---
**Next Step**: I will now update the `Profile` model and `SupabaseService` to support the `exam_date` and `subject_velocity` tracking.
