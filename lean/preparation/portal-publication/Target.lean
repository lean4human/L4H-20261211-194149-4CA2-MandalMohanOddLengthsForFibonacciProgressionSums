import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ r d : ℕ, 5 ≤ d → ¬ (4 ∣ d) →
    ∀ B : ℕ, ∃ n : ℕ, B < n ∧ Odd n ∧
      n ∣ ∑ i ∈ Finset.range n, Nat.fib (r + d * (i + 1))
