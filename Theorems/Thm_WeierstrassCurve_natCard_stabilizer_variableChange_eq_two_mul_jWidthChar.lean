module
public import Mathlib
public import Definitions.Def_ModularCurve_PlaceWidthChar
public import P2M.Sol.S_WeierstrassCurve_natCard_stabilizer_variableChange_eq_two_mul_jWidthChar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem WeierstrassCurve.natCard_stabilizer_variableChange_eq_two_mul_jWidthChar
    (K : Type*) [Field K] [IsAlgClosed K] [DecidableEq K] (p : ℕ) [Fact p.Prime] [CharP K p]
    (E : WeierstrassCurve K) [E.IsElliptic] :
    Nat.card (MulAction.stabilizer (WeierstrassCurve.VariableChange K) E) = 2 * ModularCurve.jWidthChar p E.j := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_natCard_stabilizer_variableChange_eq_two_mul_jWidthChar.solution
