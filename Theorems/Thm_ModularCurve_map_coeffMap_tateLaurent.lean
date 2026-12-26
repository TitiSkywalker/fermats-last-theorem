module
public import Definitions.Def_ModularCurve_TateFormal
public import Definitions.Def_ModularCurve_LaurentCoeff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_map_coeffMap_tateLaurent
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open PowerSeries HahnSeries ModularCurve
theorem ModularCurve.map_coeffMap_tateLaurent (K : Type*) [CommRing K] (K' : Type*) [CommRing K']
    (f : K →+* K') : (tateLaurent K).map (coeffMap f) = tateLaurent K' := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_map_coeffMap_tateLaurent.solution
