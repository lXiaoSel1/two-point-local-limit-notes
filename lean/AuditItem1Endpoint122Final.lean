import Item1.Relative

noncomputable section

namespace Integration122.AuditItem1

open AllScalesEPSElliott Filter Real
open scoped Classical Topology

set_option autoImplicit false
set_option Elab.async false

private def divisorCount (n : ℕ) : ℕ := n.divisors.card

private def oddComponent (n : ℕ) : ℕ := n / 2 ^ n.factorization 2

private def frequency (P : ℕ → Prop) (X : ℝ) : ℝ :=
  (((Finset.Icc 1 ⌊X⌋₊).filter P).card : ℝ) / X

private def densityMark (a b n : ℕ) : Prop :=
  b * oddComponent (divisorCount (n + 1)) = a * oddComponent (divisorCount n)

private def exactRatio (a b : ℕ) (m : ℤ) (n : ℕ) : Prop :=
  (divisorCount (n + 1) : ℚ) / (divisorCount n : ℚ) = (2 : ℚ) ^ m * (a : ℚ) / (b : ℚ)

private def gaussian (U : ℝ) (m : ℤ) : ℝ :=
  exp (-(m : ℝ) ^ 2 / (4 * U)) / (2 * sqrt (π * U))

private theorem frequency_eq (P : ℕ → Prop) (X : ℝ) :
    frequency P X = (ElliottItem1.prefixCount P X : ℝ) / X := rfl

private theorem densityFunction_eq (a b : ℕ) :
    frequency (densityMark a b) =
      (fun X : ℝ =>
        (ElliottItem1.prefixCount (fun n => ElliottItem1.oddMark a b (n, n + 1)) X : ℝ) / X) := rfl

private theorem exactRatio_eq (a b : ℕ) (m : ℤ) :
    exactRatio a b m = ElliottItem1.ratioEvent a b m := rfl

private theorem gaussian_eq (U : ℝ) (m : ℤ) :
    gaussian U m = latticeGaussianMass U m := rfl

#check ((by simpa only [frequency_eq, densityFunction_eq, exactRatio_eq, gaussian_eq] using
  ElliottItem1.adjacent_divisor_ratio) :
  ModFiveThetaInput → ColemanVKPrimeSumInput → MRTShortExponentialInput →
  OpenAI007WordwiseTraceAndCutInput →
  ∀ a b : ℕ, 0 < a → 0 < b → Odd a → Odd b → a.Coprime b →
    ∃ c > (0 : ℝ), Tendsto (frequency (densityMark a b)) atTop (𝓝 c) ∧
    ∃ C > (0 : ℝ), ∀ᶠ X : ℝ in atTop, ∀ m : ℤ,
      let U := log (log X)
      |frequency (exactRatio a b m) X - c * gaussian U m| ≤ C / U ^ (5 / 8 : ℝ))

#check ((by simpa only [frequency_eq, densityFunction_eq, exactRatio_eq, gaussian_eq] using
  ElliottItem1.adjacent_divisor_ratio_central) :
  ModFiveThetaInput → ColemanVKPrimeSumInput → MRTShortExponentialInput →
  OpenAI007WordwiseTraceAndCutInput →
  ∀ a b : ℕ, 0 < a → 0 < b → Odd a → Odd b → a.Coprime b →
    ∃ c > (0 : ℝ), Tendsto (frequency (densityMark a b)) atTop (𝓝 c) ∧
    ∃ C > (0 : ℝ), ∀ᶠ X : ℝ in atTop,
      let U := log (log X)
      ∀ (δ : ℝ) (m : ℤ), 0 < δ → δ < 1 / 8 →
        (m : ℝ) ^ 2 / (4 * U) ≤ (1 / 8 - δ) * log U →
        |frequency (exactRatio a b m) X / (c * gaussian U m) - 1| ≤ C / U ^ δ)

#check ElliottItem1.marked_dyadic_estimates
#check ElliottItem1.ratioConstant_pos
#print ElliottItem1.ratioConstant
#print axioms ElliottItem1.adjacent_divisor_ratio
#print axioms ElliottItem1.adjacent_divisor_ratio_central
#print axioms ElliottItem1.marked_dyadic_estimates
#print axioms ElliottItem1.ratioConstant_pos

end Integration122.AuditItem1
