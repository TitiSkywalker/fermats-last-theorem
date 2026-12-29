module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import P2M.Util
public import P2M.Sol.S_FreyPackage_freyCurveInt_map
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FreyPackage.freyCurveInt_map (P : FreyPackage) :
    P.freyCurveInt.map (Int.castRingHom ℚ) = P.freyCurve := by p2m_exact_reverting @_root_.P2MW.S_FreyPackage_freyCurveInt_map.solution
