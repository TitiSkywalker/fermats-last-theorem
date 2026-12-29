module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_Correspondence
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_Place_restrictAlong_algEquiv_eq_ofAlgAut_symm_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve

theorem AlgebraicCurve.Place.restrictAlong_algEquiv_eq_ofAlgAut_symm_smul
    {K F : Type*} [Field K] [Field F] [Algebra K F]
    (σ : F ≃ₐ[K] F) (hσ : σ.toAlgHom.toRingHom.IsIntegral) (v : Place K F) :
    v.restrictAlong σ.toAlgHom hσ = SemilinearAut.ofAlgAut σ.symm • v := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_Place_restrictAlong_algEquiv_eq_ofAlgAut_symm_smul.solution
