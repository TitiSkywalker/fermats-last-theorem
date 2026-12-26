module
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Definitions.Def_FLTPrelim_FreyPackage
public import P2M.Util
public import P2M.Sol.S_FreyPackage_p_dvd_padicValInt_freyCurveInt_discr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FreyPackage.p_dvd_padicValInt_freyCurveInt_discr (P : FreyPackage) {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓ2 : ℓ ≠ 2) : P.p ∣ padicValInt ℓ P.freyCurveInt.Δ := by p2m_exact_reverting @_root_.P2MW.S_FreyPackage_p_dvd_padicValInt_freyCurveInt_discr.solution
