module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_CyclicQuotientJ
public import Definitions.Def_WeierstrassCurve_VariableChangePointEquiv
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_cyclicQuotientJ_variableChange_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve

universe u in

theorem WeierstrassCurve.cyclicQuotientJ_variableChange_eq
    {L : Type u} [Field L] [DecidableEq L] (C : VariableChange L) (E : WeierstrassCurve L)
    (H : AddSubgroup E.toAffine.Point) (H' : AddSubgroup (C • E).toAffine.Point)
    (hH' : ∀ P, P ∈ H' ↔ WeierstrassCurve.Affine.Point.vcFun C E P ∈ H)
    (N : ℕ) (hN : (N : L) ≠ 0) :
    (C • E).cyclicQuotientJ H' N = E.cyclicQuotientJ H N := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_cyclicQuotientJ_variableChange_eq.solution
