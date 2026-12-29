module
public import Definitions.Def_LanglandsTunnell_CubicInduction_CellBumps
public import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_AutomorphicForm_SmoothingKernel
public import Definitions.Def_LanglandsTunnell_LambdaSquared
public import Definitions.Def_LanglandsTunnell_CubicInduction_ArchZeta31
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_RatIdele_Normalizer

public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries2
public import Definitions.Def_LanglandsTunnell_CubicInduction_JacquetWhittaker

public import Definitions.Def_LanglandsTunnell_CubicInduction_GodementSection
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_CubicInduction_jacquetWhittaker3_diagonal3_mul_eq_mul_integral_psiLocal_cellSectionOf
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instCountableOfNumberField_definitions
attribute [-simp] LanglandsTunnell.CubicInduction.translateRepStep_apply_coe LanglandsTunnell.CubicInduction.translateFn_apply

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory
  LanglandsTunnell.TateLocal NumberField.TateGlobal UnramifiedWhittaker
  LanglandsTunnell.Converse LanglandsTunnell.CubicInduction
open scoped nonZeroDivisors
open NumberField.AdelicLevel (diagOne)

open scoped Classical

theorem LanglandsTunnell.CubicInduction.jacquetWhittaker3_diagonal3_mul_eq_mul_integral_psiLocal_cellSectionOf
    (p : HeightOneSpectrum (𝓞 ℚ))
    (lam : Fin 3 → ((p.adicCompletion ℚ)ˣ →* ℂˣ)) (hlam : ∀ i, IsLocallyConstant (lam i))
    (σ : Fin 3 → ℝ)
    (hσ : ∀ (i : Fin 3) (a : (p.adicCompletion ℚ)ˣ), ‖((lam i a : ℂˣ) : ℂ)‖ = ‖(a : p.adicCompletion ℚ)‖ ^ (σ i))
    (h01 : σ 1 < σ 0) (h12 : σ 2 < σ 1)
    (Φ : (Fin 3 → p.adicCompletion ℚ) → ℂ) (hΦ : IsLocallyConstant Φ ∧ HasCompactSupport Φ)
    (Y : LocalGL3 p) :
    letI : MeasurableSpace (p.adicCompletion ℚ) := localBorel ℚ p
    Integrable (fun q : p.adicCompletion ℚ × p.adicCompletion ℚ × p.adicCompletion ℚ =>
        cellSectionOf p lam Φ (antidiagonal3 p * upperUnipotent3 q.1 q.2.1 q.2.2 * Y)) (jacquetHaar3 p) ∧
    jacquetWhittaker3 p lam Φ (diagonal3 p ![1, -1, 1] * Y) =
      ((lam 1 (-1) : ℂˣ) : ℂ) *
        ∫ q : p.adicCompletion ℚ × p.adicCompletion ℚ × p.adicCompletion ℚ,
          NumberField.StandardAddChar.psiLocal ℚ p (q.1 + q.2.1) *
            cellSectionOf p lam Φ (antidiagonal3 p * upperUnipotent3 q.1 q.2.1 q.2.2 * Y) ∂(jacquetHaar3 p) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_jacquetWhittaker3_diagonal3_mul_eq_mul_integral_psiLocal_cellSectionOf.solution
