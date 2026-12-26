module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_natCard_stabilizer_variableChange_eq_twelve_of_j_eq_zero_of_charP_three
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem WeierstrassCurve.natCard_stabilizer_variableChange_eq_twelve_of_j_eq_zero_of_charP_three
    {F : Type*} [Field F] [IsAlgClosed F] [CharP F 3]
    (E : WeierstrassCurve F) [E.IsElliptic] (hj : E.j = 0) :
    Nat.card (MulAction.stabilizer (WeierstrassCurve.VariableChange F) E) = 12 := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_natCard_stabilizer_variableChange_eq_twelve_of_j_eq_zero_of_charP_three.solution
