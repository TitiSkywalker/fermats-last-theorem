module
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Definitions.Def_FLTPrelim_FreyPackage
public import P2M.Util
public import P2M.Sol.S_FreyPackage_not_p_dvd_padicValInt_two_freyCurveInt_discr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FreyPackage.not_p_dvd_padicValInt_two_freyCurveInt_discr (P : FreyPackage) : ¬ P.p ∣ padicValInt 2 P.freyCurveInt.Δ := by p2m_exact_reverting @_root_.P2MW.S_FreyPackage_not_p_dvd_padicValInt_two_freyCurveInt_discr.solution
