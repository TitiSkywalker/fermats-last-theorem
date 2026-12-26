module
public import Definitions.Def_ModularCurve_ComponentGroup
public import P2M.Util
public import P2M.Sol.S_ModularCurve_finite_componentGroup_of_pos
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularCurve.coordOf_apply ModularCurve.coordOfEquiv_apply ModularCurve.diffChar_coe_apply ModularCurve.gramRangeBasisOf_coe ModularCurve.gramMatrixOf_apply

theorem ModularCurve.finite_componentGroup_of_pos {ι : Type*} [Fintype ι] (e : ι → ℕ)
    (he : ∀ x, 0 < e x) : Finite (componentGroup e) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_finite_componentGroup_of_pos.solution
