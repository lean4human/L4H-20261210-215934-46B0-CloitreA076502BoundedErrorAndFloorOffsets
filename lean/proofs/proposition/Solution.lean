-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Recurrence.Invariants.CloitreNestedRecurrenceFloorRefutation

open D5.S1.Recurrence.Invariants.CloitreNestedRecurrenceFloorRefutation

private theorem cloitreA076502_eq (n : ℕ) : cloitreA076502 n = a n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rcases n with _ | _ | n
    · simp [cloitreA076502, a]
    · simp [cloitreA076502, a]
    · rw [cloitreA076502, a]
      rw [ih (n + 1) (by omega)]
      let i2 := min (n + 2 - a (n + 1)) (n + 1)
      have hi2 : i2 < n + 2 :=
        lt_of_le_of_lt (min_le_right _ _) (by omega)
      change n + 2 - cloitreA076502 (min (n + 2 - cloitreA076502 i2) (n + 1)) =
        n + 2 - a (min (n + 2 - a i2) (n + 1))
      rw [ih i2 hi2]
      let i3 := min (n + 2 - a i2) (n + 1)
      have hi3 : i3 < n + 2 :=
        lt_of_le_of_lt (min_le_right _ _) (by omega)
      change n + 2 - cloitreA076502 i3 = n + 2 - a i3
      rw [ih i3 hi3]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hTarget
  have hc : 0 < c ∧ c ^ 3 - c ^ 2 + 2 * c - 1 = 0 := by
    simpa only [c] using (Classical.choose_spec cubic_positiveRoot_existsUnique).1
  have hClaim := hTarget c hc.1 hc.2
  apply result
  simpa only [claim, cloitreA076502_eq] using hClaim
