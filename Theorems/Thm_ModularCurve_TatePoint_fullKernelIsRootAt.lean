module
public import Definitions.Def_ModularCurve_CycSubRootBridgeN
public import P2M.Sol.S_ModularCurve_TatePoint_fullKernelIsRootAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] WeierstrassCurve.veluPointMap2_zero

open scoped Classical
theorem ModularCurve.TatePoint.fullKernelIsRootAt (N : ℕ) [NeZero N] : FullKernelIsRootAt N := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_TatePoint_fullKernelIsRootAt.solution
