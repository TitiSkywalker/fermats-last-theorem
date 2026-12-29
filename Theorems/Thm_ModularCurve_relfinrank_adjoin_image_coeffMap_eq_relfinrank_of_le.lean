module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_CohCarrier_Level
public import P2M.Util
public import P2M.Sol.S_ModularCurve_relfinrank_adjoin_image_coeffMap_eq_relfinrank_of_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

theorem ModularCurve.relfinrank_adjoin_image_coeffMap_eq_relfinrank_of_le
    (k : Type*) [Field k] (K : Type*) [Field K] [Algebra k K]
    (E E' : IntermediateField k (LaurentSeries k)) (hEE' : E ≤ E')
    (hfin : 0 < IntermediateField.relfinrank E E') :
    IntermediateField.relfinrank
        (IntermediateField.adjoin K (⇑(ModularCurve.coeffMap (algebraMap k K)) '' (E : Set (LaurentSeries k))))
        (IntermediateField.adjoin K (⇑(ModularCurve.coeffMap (algebraMap k K)) '' (E' : Set (LaurentSeries k)))) =
      IntermediateField.relfinrank E E' := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_relfinrank_adjoin_image_coeffMap_eq_relfinrank_of_le.solution
