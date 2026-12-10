import Mathlib

open PowerSeries

/-- Hanna's parity conjecture for the exponential generating series of OEIS A396805. -/
def wishpool_target_prop : Prop :=
  ∀ (A : PowerSeries ℚ) (a : ℕ → ℕ),
    constantCoeff A = 0 →
    A = X * (exp ℚ).subst (A.subst (A.subst (A.subst (A.subst (A.subst X))))) →
    (∀ n : ℕ, (Nat.factorial n : ℚ) * coeff n A = (a n : ℚ)) →
    ∀ n : ℕ, 1 ≤ n → (Odd (a n) ↔ Odd n)
