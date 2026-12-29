module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_finite_stabilizer_variableChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.finite_stabilizer_variableChange (F : Type*) [Field F] (E : WeierstrassCurve F) [E.IsElliptic] : Finite (MulAction.stabilizer (WeierstrassCurve.VariableChange F) E) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_finite_stabilizer_variableChange.solution
