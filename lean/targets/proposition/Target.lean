import Mathlib.Topology.Instances.Real.Lemmas

def cloitreA076502 : ℕ -> ℕ
  | 0 => 0
  | 1 => 1
  | n + 2 =>
      let i2 := min (n + 2 - cloitreA076502 (n + 1)) (n + 1)
      let i3 := min (n + 2 - cloitreA076502 i2) (n + 1)
      n + 2 - cloitreA076502 i3
termination_by n => n
decreasing_by all_goals omega

def wishpool_target_prop : Prop :=
  ∀ c : ℝ, 0 < c → c ^ 3 - c ^ 2 + 2 * c - 1 = 0 →
    (∃ M : ℝ, ∀ n : ℕ, 1 ≤ n → |(cloitreA076502 n : ℝ) - c * n| ≤ M) ∧
    (∀ n : ℕ, 1 ≤ n → ∃ j ∈ ({0, 1, 2} : Finset ℤ),
      (cloitreA076502 n : ℤ) = ⌊c * n⌋ + j)
