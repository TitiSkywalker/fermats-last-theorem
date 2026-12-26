module
public import Mathlib
public import Definitions.Def_ModularCurve_CharLDegeneracyHecke
public import Definitions.Def_ModularCurve_CoeffSemilinearAut
public import P2M.Sol.S_ModularCurve_exists_semilinearAut_intertwinesAlong_heckeAlphaC_heckeBetaC_coeffSemilinearAut
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false
open AlgebraicCurve ModularCurve

theorem ModularCurve.exists_semilinearAut_intertwinesAlong_heckeAlphaC_heckeBetaC_coeffSemilinearAut
    (N ℓ : ℕ) [NeZero N] [NeZero ℓ] {k : Type*} [Field k] (τ : k ≃+* k) :
    ∃ g' : SemilinearAut k ↥(charLDegeneracyRoof k N ℓ),
      SemilinearAut.IntertwinesAlong (heckeAlphaC k N ℓ).toRingHom (coeffSemilinearAut N τ) g' ∧
      SemilinearAut.IntertwinesAlong (heckeBetaC k N ℓ).toRingHom (coeffSemilinearAut N τ) g' := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_semilinearAut_intertwinesAlong_heckeAlphaC_heckeBetaC_coeffSemilinearAut.solution
