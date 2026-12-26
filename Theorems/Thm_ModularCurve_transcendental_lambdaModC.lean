module
public import Mathlib
public import Definitions.Def_ModularCurve_LambdaSeries
public import P2M.Util
public import P2M.Sol.S_ModularCurve_transcendental_lambdaModC
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

open ModularCurve

theorem ModularCurve.transcendental_lambdaModC (K : Type*) [CommRing K] :
    Transcendental K (lambdaModC K) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_transcendental_lambdaModC.solution
