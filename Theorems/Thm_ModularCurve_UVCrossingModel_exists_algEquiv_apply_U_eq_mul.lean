module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingModel
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_exists_algEquiv_apply_U_eq_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open ModularCurve ModularCurve.UVCrossingModel
theorem ModularCurve.UVCrossingModel.exists_algEquiv_apply_U_eq_mul
    {Ô : Type*} [CommRing Ô] [IsLocalRing Ô] (π : Ô) (hπu : ¬ IsUnit π) (γ : (UVCrossingModel Ô π)ˣ) :
    ∃ τ : UVCrossingModel Ô π ≃ₐ[Ô] UVCrossingModel Ô π,
      τ (U π) = (γ : UVCrossingModel Ô π) * U π ∧ τ (V π) = (↑γ⁻¹ : UVCrossingModel Ô π) * V π := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_exists_algEquiv_apply_U_eq_mul.solution
