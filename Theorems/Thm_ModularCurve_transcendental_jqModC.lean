module
public import Definitions.Def_ModularCurve_JqCoeff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_transcendental_jqModC
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
theorem ModularCurve.transcendental_jqModC (K : Type*) [CommRing K] :
    Transcendental K (jqModC K) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_transcendental_jqModC.solution
