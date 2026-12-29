module
public import Definitions.Def_GaloisRep_Adic
public import P2M.Util
public import P2M.Sol.S_GaloisRepAdic_isUnramifiedAt_residual
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem GaloisRepAdic.isUnramifiedAt_residual {A : Type} [CommRing A] [IsLocalRing A] (ρ : GaloisRepAdic A) {q : ℕ} (h : ρ.IsUnramifiedAt q) : ρ.residual.IsUnramifiedAt q := by p2m_exact_reverting @_root_.P2MW.S_GaloisRepAdic_isUnramifiedAt_residual.solution
