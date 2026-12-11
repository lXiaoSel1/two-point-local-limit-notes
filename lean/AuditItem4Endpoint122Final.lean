import Item4.Relative

noncomputable section

namespace Integration122.AuditItem4

open AllScalesEPSElliott Real
open scoped Classical

set_option autoImplicit false
set_option Elab.async false

private def countFactors : PrimeCountMode → ℕ → ℕ
  | .total, n => ArithmeticFunction.cardFactors n
  | .distinct, n => n.primeFactors.card

private def frequency (X : ℝ) (l h : ℕ) (b : ℤ) (m₁ m₂ : PrimeCountMode)
    (k₁ k₂ : ℤ) : ℝ :=
  ((l : ℝ) / X) * (((Finset.Icc 1 ⌊X⌋₊).filter (fun n : ℕ =>
    (n : ℤ) ≡ b [ZMOD (l : ℤ)] ∧
    (countFactors m₁ n : ℤ) = k₁ ∧ (countFactors m₂ (n + h) : ℤ) = k₂)).card : ℝ)

private theorem frequency_eq (X : ℝ) (l h : ℕ) (b : ℤ) (m₁ m₂ : PrimeCountMode)
    (k₁ k₂ : ℤ) :
    frequency X l h b m₁ m₂ k₁ k₂ =
      ((l : ℝ) / X) * (ElliottItem4.countJointAP X l h b m₁ m₂ k₁ k₂ : ℝ) := by
  unfold frequency ElliottItem4.countJointAP
  apply congrArg (fun k : ℕ => ((l : ℝ) / X) * (k : ℝ))
  apply congrArg Finset.card
  ext n
  rw [Finset.mem_filter, Finset.mem_filter]
  cases m₁ <;> cases m₂ <;> rfl

private def inShiftRange (c X : ℝ) (h : ℕ) : Prop :=
  1 ≤ h ∧ (h : ℝ) ≤ exp (c * sqrt (log (log X)))

#check ((by simpa only [frequency_eq, inShiftRange, ElliottItem4.allowedShift] using
  ElliottItem4.moving_shift_joint_erdos_kac) :
  ModFiveThetaInput → ColemanVKPrimeSumInput → MRTShortExponentialInput →
  OpenAI007WordwiseTraceAndCutInput →
  ∃ c : ℝ, 0 < c ∧ ∀ l : ℕ, 1 ≤ l → ∃ C X₀ : ℝ, 0 < C ∧ 16 ≤ X₀ ∧
    ∀ X : ℝ, X₀ ≤ X → ∀ h : ℕ, inShiftRange c X h →
    ∀ (b : ℤ) (m₁ m₂ : PrimeCountMode) (k₁ k₂ : ℤ),
      |frequency X l h b m₁ m₂ k₁ k₂ - gaussian2D (log (log X)) k₁ k₂| ≤
        C / (log (log X)) ^ (9 / 8 : ℝ))

#check ((by simpa only [frequency_eq, inShiftRange, ElliottItem4.allowedShift] using
  ElliottItem4.moving_shift_joint_erdos_kac_relative) :
  ModFiveThetaInput → ColemanVKPrimeSumInput → MRTShortExponentialInput →
  OpenAI007WordwiseTraceAndCutInput →
  ∃ c : ℝ, 0 < c ∧ ∀ l : ℕ, 1 ≤ l → ∃ C X₀ : ℝ, 0 < C ∧ 16 ≤ X₀ ∧
    ∀ X : ℝ, X₀ ≤ X → ∀ h : ℕ, inShiftRange c X h →
    ∀ (b : ℤ) (m₁ m₂ : PrimeCountMode) (k₁ k₂ : ℤ) (δ : ℝ), 0 < δ → δ < 1 / 8 →
      let U := log (log X)
      (((k₁ : ℝ) - U) ^ 2 + ((k₂ : ℝ) - U) ^ 2) / (2 * U) ≤ (1 / 8 - δ) * log U →
        |frequency X l h b m₁ m₂ k₁ k₂ / gaussian2D U k₁ k₂ - 1| ≤ C / U ^ δ)

#check (gaussian2D_eq_exp_div : ∀ {U : ℝ}, 0 < U → ∀ k₁ k₂ : ℤ,
  gaussian2D U k₁ k₂ =
    exp (-(((k₁ : ℝ) - U) ^ 2 + ((k₂ : ℝ) - U) ^ 2) / (2 * U)) / (2 * π * U))

#check ElliottItem4.moving_joint_dyadic_llt
#print axioms ElliottItem4.moving_shift_joint_erdos_kac
#print axioms ElliottItem4.moving_shift_joint_erdos_kac_relative
#print axioms ElliottItem4.moving_joint_dyadic_llt

end Integration122.AuditItem4
