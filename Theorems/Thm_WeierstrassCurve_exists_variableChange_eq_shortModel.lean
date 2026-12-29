module
public import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
public import Mathlib.Data.Int.ModEq
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_exists_variableChange_eq_shortModel
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.exists_variableChange_eq_shortModel {K : Type*} [Field K] [CharZero K] (W : WeierstrassCurve K) : ∃ C : WeierstrassCurve.VariableChange K, C • W = ⟨0, 0, 0, -27 * W.c₄, -54 * W.c₆⟩ := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_variableChange_eq_shortModel.solution
