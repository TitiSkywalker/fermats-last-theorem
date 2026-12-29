module
public import Mathlib
public import Definitions.Def_ModularCurve_LevelNFunctionField
public import P2M.Util
public import P2M.Sol.S_ModularCurve_LevelN_isDomain_ring
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.LevelN.isDomain_ring (M : ℕ) [NeZero M] : IsDomain (ModularCurve.LevelN.ring M) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_LevelN_isDomain_ring.solution
