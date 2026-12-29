module
public import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_LanglandsTunnell_CubicInduction_ArchZeta31
public import Definitions.Def_LanglandsTunnell_HeckeTate
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_RatIdele_Normalizer
public import Definitions.Def_LanglandsTunnell_ArchBaseChange
public import Definitions.Def_LanglandsTunnell_RSCarrierSplit
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_LanglandsTunnell_CubicInduction_ArchCentre3
public import Definitions.Def_LanglandsTunnell_CubicInduction_JacquetVector3
public import Definitions.Def_LanglandsTunnell_ArchCasimirCompanion
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_CubicInduction_jacquetVector3_iota_upperUnit_eq_integral_godementInner3_mulShift
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell LanglandsTunnell.Converse
open NumberField.TateGlobal NumberField.AdelicLevel NumberField.AdelicBox NumberField.InfinitePlace.Completion
open LanglandsTunnell.RankinSelberg LanglandsTunnell.CubicInduction LanglandsTunnell.CubicLambda MeasureTheory
open scoped nonZeroDivisors
attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel

open scoped Classical in

theorem LanglandsTunnell.CubicInduction.jacquetVector3_iota_upperUnit_eq_integral_godementInner3_mulShift
    {P : RealArchParam} (D : ArchDatumR P) (u₃ : ℂ) (a₃ : ZMod 2) (a : ℝ)
    (ψ : AddChar (InfiniteAdeleRing ℚ) ℂ) (S : Matrix (Fin 2) (Fin 3) ℝ → ℂ)
    (a₁ a₂ : ℝ) (ha₁ : a₁ ≠ 0) (ha₂ : a₂ ≠ 0) :
    jacquetVector3 D u₃ a₃ a ψ S
        (archComponent3 (𝓞 ℚ) ℚ (iota (𝓞 ℚ) ℚ
          (archRealGLAt (IsTotallyReal.isReal (default : InfinitePlace ℚ))
            (AutomorphicForm.SiegelCoordinates.upperUnit a₁ 0 a₂ ha₁ ha₂)))) =
      ∫ e : Fin 2 → Fin 2 → ℝ,
        godementInner3 (ψ.mulShift (AutomorphicForm.StandardKernel.ofReal a₂)) S (Matrix.of e) 1 *
          ArchR.quasiChar (u₃ + 2) a₃ (Matrix.of e).det * (((|(Matrix.of e).det| ^ 2)⁻¹ : ℝ) : ℂ) *
            D.W (ArchR.diagOne a * !![a₁, 0; 0, a₂] * (Matrix.of e)⁻¹) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_jacquetVector3_iota_upperUnit_eq_integral_godementInner3_mulShift.solution
