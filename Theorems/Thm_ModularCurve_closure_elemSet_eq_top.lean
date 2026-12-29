module
public import Definitions.Def_ModularCurve_SL2Elementary
public import Mathlib.Data.ZMod.Basic
public import P2M.Util
public import P2M.Sol.S_ModularCurve_closure_elemSet_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.closure_elemSet_eq_top (N : ℕ) [NeZero N] :
    Subgroup.closure (ModularCurve.elemSet (ZMod N)) = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_closure_elemSet_eq_top.solution
