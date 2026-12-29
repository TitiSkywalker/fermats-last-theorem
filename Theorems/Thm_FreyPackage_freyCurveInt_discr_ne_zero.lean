module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import P2M.Util
public import P2M.Sol.S_FreyPackage_freyCurveInt_discr_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FreyPackage.freyCurveInt_discr_ne_zero (P : FreyPackage) : P.freyCurveInt.Δ ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_FreyPackage_freyCurveInt_discr_ne_zero.solution
