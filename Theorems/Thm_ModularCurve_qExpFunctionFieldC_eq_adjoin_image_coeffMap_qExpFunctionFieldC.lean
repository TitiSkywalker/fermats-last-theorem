module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_CohCarrier_Level
public import P2M.Util
public import P2M.Sol.S_ModularCurve_qExpFunctionFieldC_eq_adjoin_image_coeffMap_qExpFunctionFieldC
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

theorem ModularCurve.qExpFunctionFieldC_eq_adjoin_image_coeffMap_qExpFunctionFieldC
    (k : Type*) [Field k] (K : Type*) [Field K] [Algebra k K]
    (Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ)) :
    ModularCurve.qExpFunctionFieldC K Γ =
      IntermediateField.adjoin K
        (⇑(ModularCurve.coeffMap (algebraMap k K)) '' (ModularCurve.qExpFunctionFieldC k Γ : Set (LaurentSeries k))) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_qExpFunctionFieldC_eq_adjoin_image_coeffMap_qExpFunctionFieldC.solution
