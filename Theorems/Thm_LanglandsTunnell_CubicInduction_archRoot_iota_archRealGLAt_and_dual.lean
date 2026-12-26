module
public import Definitions.Def_LanglandsTunnell_CubicInduction_Structure
public import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
public import Definitions.Def_LanglandsTunnell_CubicInduction_AutomorphyDatum31
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_LanglandsTunnell_CubicInduction_ArchZeta31
public import Definitions.Def_LanglandsTunnell_HeckeTate
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_RatIdele_Normalizer
public import Definitions.Def_AutomorphicForm_ProductionPinsGeneral
public import Definitions.Def_AutomorphicForm_FormalBaseChange
public import Definitions.Def_AutomorphicForm_IsotypicCuspSpace
public import Definitions.Def_AutomorphicForm_ArchWeightCharTransport
public import Definitions.Def_AutomorphicForm_FactorizableTestFn
public import Definitions.Def_LanglandsTunnell_ArchBaseChange
public import Definitions.Def_LanglandsTunnell_RSGlobalIntegral
public import Definitions.Def_AutomorphicForm_CuspidalConstituent
public import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
public import Definitions.Def_LanglandsTunnell_RSCarrierSplit
public import Definitions.Def_AutomorphicForm_UnipotentQuotient
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_CubicInduction_archRoot_iota_archRealGLAt_and_dual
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

theorem LanglandsTunnell.CubicInduction.archRoot_iota_archRealGLAt_and_dual (h : GL (Fin 2) ℝ) (w : InfinitePlace ℚ) :
    archRoot₁ ℚ w (iota (𝓞 ℚ) ℚ (archRealGLAt (IsTotallyReal.isReal (default : InfinitePlace ℚ)) h)) =
        |(Matrix.GeneralLinearGroup.det h : ℝ)| /
          (((h : Matrix (Fin 2) (Fin 2) ℝ) 1 0) ^ 2 + ((h : Matrix (Fin 2) (Fin 2) ℝ) 1 1) ^ 2) ∧
      archRoot₂ ℚ w (iota (𝓞 ℚ) ℚ (archRealGLAt (IsTotallyReal.isReal (default : InfinitePlace ℚ)) h)) =
        Real.sqrt (((h : Matrix (Fin 2) (Fin 2) ℝ) 1 0) ^ 2 + ((h : Matrix (Fin 2) (Fin 2) ℝ) 1 1) ^ 2) ∧
      archRoot₁ ℚ w (longWeyl3 * transposeInv3
          (iota (𝓞 ℚ) ℚ (archRealGLAt (IsTotallyReal.isReal (default : InfinitePlace ℚ)) h))) =
        Real.sqrt (((h : Matrix (Fin 2) (Fin 2) ℝ) 1 0) ^ 2 + ((h : Matrix (Fin 2) (Fin 2) ℝ) 1 1) ^ 2) ∧
      archRoot₂ ℚ w (longWeyl3 * transposeInv3
          (iota (𝓞 ℚ) ℚ (archRealGLAt (IsTotallyReal.isReal (default : InfinitePlace ℚ)) h))) =
        |(Matrix.GeneralLinearGroup.det h : ℝ)| /
          (((h : Matrix (Fin 2) (Fin 2) ℝ) 1 0) ^ 2 + ((h : Matrix (Fin 2) (Fin 2) ℝ) 1 1) ^ 2) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_archRoot_iota_archRealGLAt_and_dual.solution
