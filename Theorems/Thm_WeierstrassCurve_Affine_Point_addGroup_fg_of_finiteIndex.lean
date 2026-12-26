module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_Affine_Point_addGroup_fg_of_finiteIndex
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.Affine.Point.addGroup_fg_of_finiteIndex (W : WeierstrassCurve.Affine ℚ) (hΔ : W.Δ ≠ 0) (hweak : (nsmulAddMonoidHom 2 : W.Point →+ W.Point).range.FiniteIndex) : AddGroup.FG W.Point := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Affine_Point_addGroup_fg_of_finiteIndex.solution
