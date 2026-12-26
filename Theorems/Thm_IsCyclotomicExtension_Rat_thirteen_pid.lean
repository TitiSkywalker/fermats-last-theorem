module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsCyclotomicExtension_Rat_thirteen_pid
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped NumberField
theorem IsCyclotomicExtension.Rat.thirteen_pid (K : Type*) [Field K] [NumberField K] [IsCyclotomicExtension {13} ℚ K] : IsPrincipalIdealRing (𝓞 K) := by p2m_exact_reverting @_root_.P2MW.S_IsCyclotomicExtension_Rat_thirteen_pid.solution
