import Mathlib

/-- A nonzero `k`th power residue modulo `p`. -/
def erdos436IsPowerResidue (k p a : ℕ) : Prop :=
  (a : ZMod p) ≠ 0 ∧ ∃ x : ZMod p, x ^ k = a

/-- Erdős Problem 436, the question about pairs. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 2 ≤ k →
    ∃ B N : ℕ, ∀ p : ℕ, p.Prime → N ≤ p →
      ∃ r : ℕ, 1 ≤ r ∧ r ≤ B ∧
        ∀ i : ℕ, i < 2 → erdos436IsPowerResidue k p (r + i)
