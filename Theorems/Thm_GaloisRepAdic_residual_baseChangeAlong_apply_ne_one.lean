module
public import Mathlib
public import Definitions.Def_GaloisRep_Adic
public import P2M.Util
public import P2M.Sol.S_GaloisRepAdic_residual_baseChangeAlong_apply_ne_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem GaloisRepAdic.residual_baseChangeAlong_apply_ne_one
    {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]
    (φ : A →+* B) (hφ : IsLocalHom φ) (ρ : GaloisRepAdic A)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (h : ρ.residual.ρ σ ≠ 1) :
    (ρ.baseChangeAlong φ hφ).residual.ρ σ ≠ 1 := by p2m_exact_reverting @_root_.P2MW.S_GaloisRepAdic_residual_baseChangeAlong_apply_ne_one.solution
