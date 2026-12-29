module
public import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
public import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_AutomorphicForm_SmoothingKernel
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_CubicInduction_exists_polynomial_sum_coeff_smul_rightTranslate_pow_mem_span_radical_of_admissible
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] LanglandsTunnell.CubicInduction.diagonal3_coe LanglandsTunnell.CubicInduction.halfModulus3_one LanglandsTunnell.CubicInduction.torusChar3_one

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory
  LanglandsTunnell.TateLocal UnramifiedWhittaker LanglandsTunnell.CubicInduction
open scoped nonZeroDivisors

theorem LanglandsTunnell.CubicInduction.exists_polynomial_sum_coeff_smul_rightTranslate_pow_mem_span_radical_of_admissible
    (v : HeightOneSpectrum (𝓞 ℚ))
    (W : LocalGL3 v → ℂ)
    (hsm : ∃ Uv : Subgroup (LocalGL3 v), IsOpen (Uv : Set (LocalGL3 v)) ∧
      ∀ k ∈ Uv, ∀ g : LocalGL3 v, W (g * k) = W g)
    (hadm : ∀ Uv : Subgroup (LocalGL3 v), IsOpen (Uv : Set (LocalGL3 v)) →
      ∃ B : Finset (LocalGL3 v → ℂ), ∀ F ∈ gl3CyclicSubspace W,
        (∀ k ∈ Uv, ∀ g : LocalGL3 v, F (g * k) = F g) → F ∈ Submodule.span ℂ (B : Set (LocalGL3 v → ℂ)))
    {ϖ : v.adicCompletionIntegers ℚ}
    (hπ : algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) ϖ ≠ 0)
    (hϖ : Valued.v (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) ϖ) = WithZero.exp (-1 : ℤ))
    (Φ : LocalGL3 v → ℂ) (hΦ : Φ ∈ gl3CyclicSubspace W) :
    (∃ C : Polynomial ℂ, C ≠ 0 ∧
      (∑ i ∈ Finset.range (C.natDegree + 1),
          C.coeff i • (fun g : LocalGL3 v =>
            Φ (g * iotaGL (diagUnitGL2 (Units.mk0 (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) ϖ) hπ)) ^ i))) ∈
        Submodule.span ℂ {F : LocalGL3 v → ℂ | ∃ (w : Fin 2 → v.adicCompletion ℚ) (G : LocalGL3 v → ℂ),
          G ∈ gl3CyclicSubspace W ∧ F = fun g => G (g * radicalP12 w) - G g}) ∧
    (∃ C : Polynomial ℂ, C ≠ 0 ∧
      (∑ i ∈ Finset.range (C.natDegree + 1),
          C.coeff i • (fun g : LocalGL3 v =>
            Φ (g * iotaGL (UnramifiedWhittaker.scalarPi (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ) ϖ) hπ) ^ i))) ∈
        Submodule.span ℂ {F : LocalGL3 v → ℂ | ∃ (w : Fin 2 → v.adicCompletion ℚ) (G : LocalGL3 v → ℂ),
          G ∈ gl3CyclicSubspace W ∧ F = fun g => G (g * radicalP21 w) - G g}) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_exists_polynomial_sum_coeff_smul_rightTranslate_pow_mem_span_radical_of_admissible.solution
