module
public import Definitions.Def_GaloisRep_Flat
public import P2M.Util
public import P2M.Sol.S_GaloisRep_ratLocalizedAt_isUnit_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem GaloisRep.ratLocalizedAt.isUnit_iff
    {p : ℕ} (hp : p.Prime) (x : GaloisRep.ratLocalizedAt p) :
    IsUnit x ↔ ¬ p ∣ (x : ℚ).num.natAbs := by p2m_exact_reverting @_root_.P2MW.S_GaloisRep_ratLocalizedAt_isUnit_iff.solution
