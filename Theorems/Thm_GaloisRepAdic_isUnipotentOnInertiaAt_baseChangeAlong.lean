module
public import Definitions.Def_GaloisRep_LocalConditions
public import P2M.Util
public import P2M.Sol.S_GaloisRepAdic_isUnipotentOnInertiaAt_baseChangeAlong
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem GaloisRepAdic.isUnipotentOnInertiaAt_baseChangeAlong
    {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]
    (φ : A →+* B) (hφ : IsLocalHom φ)
    (ρ : GaloisRepAdic A) {q : ℕ} (h : ρ.IsUnipotentOnInertiaAt q) :
    (ρ.baseChangeAlong φ hφ).IsUnipotentOnInertiaAt q := by p2m_exact_reverting @_root_.P2MW.S_GaloisRepAdic_isUnipotentOnInertiaAt_baseChangeAlong.solution
