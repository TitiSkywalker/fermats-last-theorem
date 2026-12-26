module
public import Mathlib
public import Definitions.Def_ModularCurve_XHOperators
public import P2M.Util
public import P2M.Sol.S_ModularCurve_diamondHBar_apply_eq_self_of_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularCurve.qExpandAlgHomC_apply ModularCurve.jqNModC_one

set_option autoImplicit false

open scoped TensorProduct MatrixGroups

theorem ModularCurve.diamondHBar_apply_eq_self_of_mem
    (M : ℕ) [NeZero M] (H : Subgroup (ZMod M)ˣ) (d : (ZMod M)ˣ) (hd : d ∈ H) (x : ModularCurve.JH M H) :
    ModularCurve.diamondHBar M H d x = x := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_diamondHBar_apply_eq_self_of_mem.solution
