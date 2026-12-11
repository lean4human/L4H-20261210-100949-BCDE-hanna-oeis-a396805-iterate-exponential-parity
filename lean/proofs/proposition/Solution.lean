-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.IterateExponentialParity

open PowerSeries
open D5.S1.Recurrence.Residue.IntegralEGFComposition (eCoeff)
open D5.S1.Recurrence.Residue.QuarticEGFFixedPoint (eCoeff_encode iterateComp)
open D5.S1.Recurrence.Residue.IterateExponentialParity
  (AK aK A_equation fixed_unique parity_iterate_five)

theorem wishpool_solution : wishpool_target_prop := by
  intro A a hzero hfixed hcoeff n hn
  change A = X * (exp ℚ).subst (iterateComp A 5) at hfixed
  have hAK := A_equation 5
  have hA : A = AK 5 := fixed_unique 5 hzero hAK.1 hfixed hAK.2
  have hscaled : (a n : ℚ) = (aK 5 n : ℚ) := calc
    (a n : ℚ) = eCoeff A n := (hcoeff n).symm
    _ = eCoeff (AK 5) n := congrArg (fun B => eCoeff B n) hA
    _ = (aK 5 n : ℚ) := eCoeff_encode (fun j => (aK 5 j : ℚ)) n
  have ha : a n = aK 5 n := by exact_mod_cast hscaled
  rw [ha]
  exact parity_iterate_five n hn
