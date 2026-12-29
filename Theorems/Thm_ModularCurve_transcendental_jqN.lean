module
public import Definitions.Def_ModularCurve_X0
public import P2M.Util
public import P2M.Sol.S_ModularCurve_transcendental_jqN
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve IntermediateField
theorem ModularCurve.transcendental_jqN (N : ℕ) [NeZero N] : Transcendental ℚ (jqN N) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_transcendental_jqN.solution
