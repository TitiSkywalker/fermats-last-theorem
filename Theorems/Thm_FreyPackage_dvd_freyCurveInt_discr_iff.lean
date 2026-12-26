module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import P2M.Util
public import P2M.Sol.S_FreyPackage_dvd_freyCurveInt_discr_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FreyPackage.dvd_freyCurveInt_discr_iff (P : FreyPackage) {q : ℕ} (hq : q.Prime) :
    (q : ℤ) ∣ P.freyCurveInt.Δ ↔ (q : ℤ) ∣ P.a * P.b * P.c := by p2m_exact_reverting @_root_.P2MW.S_FreyPackage_dvd_freyCurveInt_discr_iff.solution
