import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Data.Nat.Prime.Defs

def pangSplitPrime (p : ℕ) : Prop :=
  Nat.Prime p ∧ ∃ a b : ℕ, 0 < a ∧ 0 < b ∧ a ^ 2 ≠ b ^ 2 ∧
    p ^ 2 = a ^ 2 * 10 ^ (Nat.digits 10 (b ^ 2)).length + b ^ 2

def wishpool_target_prop : Prop :=
  ∀ N : ℕ, ∃ p : ℕ, N < p ∧ pangSplitPrime p
