# Lean formalization of the two conditional local limit theorems

Dated 11 December 2026 (UTC). This folder contains Lean 4 sources that formalize the two paper theorems at the top of this repository:

- `Item1/` — adjacent divisor ratios ([paper proof](../adjacent-divisor-ratio.zh.md));
- `Item4/` — joint prime-factor counts with a moving shift ([paper proof](../moving-shift-joint-erdos-kac.zh.md)).

Both formal theorems are conditional. They take the same four analytic inputs as the paper proofs as explicit hypotheses and prove nothing about those inputs.

## What is proved

`Item1/Main.lean`, namespace `ElliottItem1`:

```lean
theorem adjacent_divisor_ratio (hθ : ModFiveThetaInput)
    (hV : ColemanVKPrimeSumInput) (hMRT : MRTShortExponentialInput)
    (h007 : OpenAI007WordwiseTraceAndCutInput)
    (a b : ℕ) (ha : 0 < a) (hb : 0 < b) (hoa : Odd a) (hob : Odd b) (_hab : a.Coprime b) :
    ∃ c > (0:ℝ), Tendsto (fun X : ℝ => (prefixCount (fun n => oddMark a b (n,n+1)) X:ℝ)/X) atTop (𝓝 c) ∧
      ∃ C > (0:ℝ), ∀ᶠ X : ℝ in atTop, ∀ m : ℤ, let U := log (log X)
        |(prefixCount (ratioEvent a b m) X:ℝ)/X - c*latticeGaussianMass U m| ≤ C/U^(5/8:ℝ)
```

`Item1/Relative.lean` adds `adjacent_divisor_ratio_central`, the relative error `Crel/U^δ` in the window `m^2/(4*U) ≤ (1/8-δ)*log U`.

`Item4/Main.lean`, namespace `ElliottItem4`:

```lean
theorem moving_shift_joint_erdos_kac (hθ : ModFiveThetaInput) (hC : ColemanVKPrimeSumInput)
    (hMRT : MRTShortExponentialInput) (h007 : OpenAI007WordwiseTraceAndCutInput) :
    ∃ c : ℝ, 0 < c ∧ ∀ l : ℕ, 1 ≤ l → ∃ C X₀ : ℝ, 0 < C ∧ 16 ≤ X₀ ∧ ∀ X : ℝ, X₀ ≤ X →
      ∀ h : ℕ, allowedShift c X h → ∀ (b : ℤ) (m₁ m₂ : PrimeCountMode) (k₁ k₂ : ℤ),
        |((l : ℝ) / X) * (countJointAP X l h b m₁ m₂ k₁ k₂ : ℝ) -
          gaussian2D (log (log X)) k₁ k₂| ≤ C / (log (log X)) ^ (9 / 8 : ℝ)
```

`Item4/Relative.lean` adds `moving_shift_joint_erdos_kac_relative`, the relative error in the central window.

The files `AuditItem1Endpoint122Final.lean` and `AuditItem4Endpoint122Final.lean` restate the counts, the odd part, the ratio event and the Gaussians in plain Mathlib terms and check that the theorem types agree with those expansions.

## The four inputs

`ModFiveThetaInput`, `ColemanVKPrimeSumInput`, `MRTShortExponentialInput` and `OpenAI007WordwiseTraceAndCutInput` are the `Prop` structures defined in `lean/AllScalesEPSElliott/LiteratureInputs.lean` of [Visio-Vanitas/all-scales-eps-elliott at 54ddb410](https://github.com/Visio-Vanitas/all-scales-eps-elliott/tree/54ddb4109cf324e2c24b20917504e958e889082c). They remain hypotheses of every theorem here. The paper proofs describe their sources and status.

## Dependencies that are not copied here

The sources in this folder import modules that live elsewhere. They are referenced by pinned revision and are not redistributed in this repository.

| Dependency | Revision | Used for |
| --- | --- | --- |
| Lean | 4.36.0 | toolchain |
| Mathlib | `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` | library |
| Visio-Vanitas/all-scales-eps-elliott | `54ddb4109cf324e2c24b20917504e958e889082c` | `AllScalesEPSElliott.*` modules: the four input structures, the high-frequency, sieve-transfer and model theorems |
| CGandGameEngineLearner/goldbach-proofs | read at `b5ac4ca7570019b4a32b88d66e59652c49642b82` | four accepted community proofs, imported by `CommunityInputs122.lean` |

The four community proofs are the platform tasks posted for these two theorems and accepted on 11 December 2026:

| Module imported | Task | Last commit of the file in the main repository |
| --- | --- | --- |
| `Conjectures.Erdos.EpsMarkedSmoothPairUnsmoothing` | `L-erdos-eps-marked-smooth-pair-unsmoothing` | `48c8a739ca554db65c7c283b91016563bdb00d60` |
| `Conjectures.Erdos.EpsMarkedJointKernelTransfer` | `L-erdos-eps-marked-joint-kernel-transfer` | `374472170952d7aae25c469305e042e37d1a044e` |
| `Conjectures.Erdos.EpsPrimeValuationMoment` | `L-erdos-eps-prime-valuation-moment` | `c03ac7b2fd7241b7f68c42e9187b466aa6bafbb9` |
| `Conjectures.Erdos.EpsExceptionalProductKernelTransfer` | `L-erdos-eps-exceptional-product-kernel-transfer` | `007161843a9f0788f626b1af406cedfab8ce6418` |

`ElliottCommunity108.lean` states the four task propositions, `ElliottCommunity108Glue.lean` and `ElliottCommunity108Assembly.lean` connect them to the Visio modules, and `CommunityInputs122.lean` binds the accepted proofs to those propositions.

## How it was checked

- All modules were compiled with Lean 4.36.0 at `--trust=0` against the pinned dependencies above.
- A second, independent replay recompiled the 19 local modules reachable from the two endpoints and imported them afresh.
- `#print axioms` for `ElliottItem1.adjacent_divisor_ratio`, `ElliottItem1.adjacent_divisor_ratio_central`, `ElliottItem4.moving_shift_joint_erdos_kac` and `ElliottItem4.moving_shift_joint_erdos_kac_relative` reports only `propext`, `Classical.choice` and `Quot.sound`.
- The sources contain no `sorry`, `admit`, custom `axiom` or `native_decide`.

The build used a local overlay of precompiled dependency libraries rather than a Lake project, so this folder has no `lakefile`. To reproduce, place these sources next to the pinned Visio sources and the four accepted community modules in one Lean search path.

## Authorship and status

The Lean sources and the checks were produced by AI systems. No human has reviewed them. The four community proofs were written by platform contributors and are credited to them through the task records above. The formalization shows that the two paper theorems follow from the four inputs in Lean's logic. It does not establish the inputs. On this date the platform catalogue lists the four correspondingly named tasks, `L-erdos-eps-mod-five-theta`, `L-erdos-eps-coleman-vk-prime-sum`, `L-erdos-eps-mrt-short-exponential` and `L-erdos-eps-oai007-wordwise-trace`, with status proved (catalogue read at 2026-12-11 15:28:51 UTC). Their statements have not been compared here with the four input structures, and their proofs are not imported, so the four inputs remain hypotheses of the theorems in this folder.
