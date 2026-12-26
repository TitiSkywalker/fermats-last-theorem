module
public import Mathlib
public import Definitions.Def_ModularCurve_TateFormal
public import Definitions.Def_ModularCurve_TateSlots
public import Definitions.Def_ModularCurve_LaurentCoeff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_tateBase_map_coeffMap
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.tateBase_map_coeffMap {K K' : Type*} [CommRing K] [CommRing K'] (f : K →+* K') (N : ℕ) [NeZero N] :
    (ModularCurve.tateBase K N).map (ModularCurve.coeffMap f) = ModularCurve.tateBase K' N := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_tateBase_map_coeffMap.solution
