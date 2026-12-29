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
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_RankinSelberg_exists_subgroup_isOpen_isCompact_forall_apply_mul_eq_and_det_eq_one_and_transposeInv_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory
  LanglandsTunnell.TateLocal NumberField.TateGlobal UnramifiedWhittaker
  LanglandsTunnell.Converse LanglandsTunnell.CubicInduction
open scoped nonZeroDivisors
open NumberField.AdelicLevel (diagOne)

open scoped Classical

theorem LanglandsTunnell.RankinSelberg.exists_subgroup_isOpen_isCompact_forall_apply_mul_eq_and_det_eq_one_and_transposeInv_mem
    (p : HeightOneSpectrum (𝓞 ℚ))
    (φ₁ : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ) → ℂ) (hφ₁ : IsLocallyConstant φ₁ ∧ HasCompactSupport φ₁)
    (χ : (p.adicCompletion ℚ)ˣ →* ℂˣ) (hχ : IsLocallyConstant χ) :
    ∃ Ω : Subgroup (GL (Fin 2) (p.adicCompletion ℚ)),
      IsOpen (Ω : Set (GL (Fin 2) (p.adicCompletion ℚ))) ∧ IsCompact (Ω : Set (GL (Fin 2) (p.adicCompletion ℚ))) ∧
      (∀ ω ∈ Ω, ∀ h : GL (Fin 2) (p.adicCompletion ℚ),
        φ₁ ((ω * h : GL (Fin 2) (p.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) = φ₁ ((h : GL (Fin 2) (p.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ))) ∧
      (∀ ω ∈ Ω, χ (Matrix.GeneralLinearGroup.det ω) = 1) ∧
      (∀ ω ∈ Ω, transposeInvN (Fin 2) ω ∈ Ω) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_RankinSelberg_exists_subgroup_isOpen_isCompact_forall_apply_mul_eq_and_det_eq_one_and_transposeInv_mem.solution
