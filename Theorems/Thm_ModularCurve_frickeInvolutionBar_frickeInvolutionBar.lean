module
public import Definitions.Def_ModularCurve_CuspidalClass
public import P2M.Util
public import P2M.Sol.S_ModularCurve_frickeInvolutionBar_frickeInvolutionBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
theorem ModularCurve.frickeInvolutionBar_frickeInvolutionBar (N : ℕ) [NeZero N] (y : ModularCurve.modularFunctionFieldBar N) : ModularCurve.frickeInvolutionBar N (ModularCurve.frickeInvolutionBar N y) = y := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_frickeInvolutionBar_frickeInvolutionBar.solution
