module
public import Mathlib
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Definitions.Def_ModularCurve_GeometricBaseChange
public import Definitions.Def_FieldTheory_RatAlgClosureGalois
public import P2M.Util
public import P2M.Sol.S_ModularCurve_isFractionRing_tensorProduct_laurentBaseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped TensorProduct

theorem ModularCurve.isFractionRing_tensorProduct_laurentBaseChange
    (L : Type*) [Field L] [Algebra ℚ L] (F₀ : IntermediateField ℚ (LaurentSeries ℚ)) :
    letI := ((ModularCurve.baseChangeHom L F₀).codRestrict (ModularCurve.laurentBaseChange L F₀).toSubalgebra
      (ModularCurve.baseChangeHom_mem L F₀)).toRingHom.toAlgebra
    IsFractionRing (L ⊗[ℚ] ↥F₀) ↥(ModularCurve.laurentBaseChange L F₀) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_isFractionRing_tensorProduct_laurentBaseChange.solution
