module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_nonempty_addEquiv_affine_point_zero_of_charZero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.nonempty_addEquiv_affine_point_zero_of_charZero
    (L : Type*) [Field L] [CharZero L] [DecidableEq L] :
    Nonempty ((⟨0, 0, 0, 0, 0⟩ : WeierstrassCurve L).toAffine.Point ≃+ L) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_nonempty_addEquiv_affine_point_zero_of_charZero.solution
