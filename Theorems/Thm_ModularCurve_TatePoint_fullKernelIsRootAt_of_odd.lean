module
public import Definitions.Def_ModularCurve_CycSubRootBridgeN
public import P2M.Sol.S_ModularCurve_TatePoint_fullKernelIsRootAt_of_odd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped Classical
theorem ModularCurve.TatePoint.fullKernelIsRootAt_of_odd (N : ℕ) [NeZero N] (hN : Odd N) : FullKernelIsRootAt N := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_TatePoint_fullKernelIsRootAt_of_odd.solution
