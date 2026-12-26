module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingModel
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_existsUnique_algHom_apply_U_eq_apply_V_eq_of_isAdicComplete
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open ModularCurve ModularCurve.UVCrossingModel

theorem ModularCurve.UVCrossingModel.existsUnique_algHom_apply_U_eq_apply_V_eq_of_isAdicComplete
    {W : Type*} [CommRing W] (π : W) {C : Type*} [CommRing C] [Algebra W C]
    (I : Ideal C) [IsAdicComplete I C] (ξ η : C) (hξ : ξ ∈ I) (hη : η ∈ I) (h : ξ * η = algebraMap W C π) :
    ∃! φ : UVCrossingModel W π →ₐ[W] C, φ (U π) = ξ ∧ φ (V π) = η := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_existsUnique_algHom_apply_U_eq_apply_V_eq_of_isAdicComplete.solution
