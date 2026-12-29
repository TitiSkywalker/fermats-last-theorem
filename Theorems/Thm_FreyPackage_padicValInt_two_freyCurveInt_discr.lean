module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import P2M.Util
public import P2M.Sol.S_FreyPackage_padicValInt_two_freyCurveInt_discr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FreyPackage.padicValInt_two_freyCurveInt_discr (P : FreyPackage) :
    padicValInt 2 P.freyCurveInt.Δ + 8 = 2 * P.p * padicValInt 2 (P.a * P.b * P.c) := by p2m_exact_reverting @_root_.P2MW.S_FreyPackage_padicValInt_two_freyCurveInt_discr.solution
