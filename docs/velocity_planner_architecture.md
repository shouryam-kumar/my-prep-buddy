# 🚀 Proposal: The Velocity-Based Adaptive Planner (Exam Horizon Engine)

To build a plan that works for both a **1-year horizon** and a **1-month "sprint,"** we need to shift from "static scheduling" to **"Velocity-Based Planning."**

---

## 1. The Core Concept: Required Velocity ($V$)

The engine calculates how many "Mastery Units" you need to clear per day to hit 100% readiness by your exam date.

$$V = \frac{\text{Remaining Syllabus Weight}}{\text{Days until Exam}}$$

### 🧬 Scenario A: The Marathon (1 Year Left)
- **Velocity**: Low (e.g., 0.5 topics/day).
- **Engine Behavior**: 
    - Focuses on **Deep Mastery**.
    - Allocates more time to **Foundation Theory** and **Spaced Repetition**.
    - Schedules "Buffer Days" for rest and mock tests.

### 🔥 Scenario B: The Sprint (1 Month Left)
- **Velocity**: Extremely High (e.g., 4 topics/day).
- **Engine Behavior**:
    - Focuses on **High-Yield Topics** (Weightage-based selection).
    - Uses **"Aggressive Catch-up"** mode: Skips basic cards, jumps straight to "Performance Drills."
    - Prioritizes "Most Frequent Exam Questions" over 100% syllabus breadth.

---

## 2. Architecture: Three-Tier Adaptive Planning

### Tier 1: The Timeline Pulse (Global)
- **Inputs**: `exam_date`, `target_score`, `total_syllabus_nodes`.
- **Function**: Recalculates $V$ every morning. If you missed tasks yesterday, your $V$ for today increases slightly.

### Tier 2: The Daily Bucket (Local)
- **Inputs**: `study_hours_daily`, `current_weakness_map`.
- **Function**: Fills your hours using the "Bucket Filler" logic (Revision vs. New Content vs. Weakness Fix), but the **ratio** is dictated by Velocity.
    - *High Velocity* = 70% New Content, 30% Rapid Review.
    - *Low Velocity* = 40% Deep Study, 60% Revision & Mastery.

### Tier 3: The Tracker (Feedback Loop)
- **Action**: Every time you complete a task, the engine logs "Time Spent" vs "Mastery Gained."
- **Response**: If you are slower than average at "Algebra," the engine **auto-reschedules** future English tasks to make room, or alerts you that your "1-month goal" needs 1 extra hour of study today.

---

## 3. Data Requirements (What we need to "Wire")

To make this "Perfect," we need to track these in the database:
1.  **`exam_date`**: Stored in the user profile (Required).
2.  **`topic_mastery_index`**: A composite of accuracy and speed (In progress).
3.  **`syllabus_priority`**: Every topic needs a "Yield Score" (How often it appears in exams).

---

## 🛠️ The Implementation Plan: "The Plan Generator"

### Step 1: The Onboarding Update
We add a "Date of Exam" picker to the profile setup.

### Step 2: The Global Strategy Function
A new backend function `calculate_user_velocity()` that determines if the user is in **Marathon**, **Steady**, or **Sprint** mode.

### Step 3: The Task Prescription
Instead of `Practice: Algebra`, the task becomes:
- **(Sprint Mode)**: `High-Yield Drill: Algebra (Top 20 Formulas)`
- **(Marathon Mode)**: `Deep Dive: Algebra (Foundations & Derivations)`

---

**Does this "Velocity" approach align with your vision for a tailor-made plan?** If yes, I will start by adding the `exam_date` field to your profile system and building the Velocity calculator.
