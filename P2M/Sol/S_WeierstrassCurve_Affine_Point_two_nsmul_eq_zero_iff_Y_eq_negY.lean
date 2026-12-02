import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import P2M.Util

namespace P2MW.S_WeierstrassCurve_Affine_Point_two_nsmul_eq_zero_iff_Y_eq_negY

open WeierstrassCurve.Affine.Point
theorem solution {F : Type*} [Field F] [DecidableEq F]
    {W : WeierstrassCurve.Affine F} {x y : F} (h : W.Nonsingular x y) :
    2 • (some _ _ h : W.Point) = 0 ↔ y = W.negY x y := by
  rw [two_nsmul, add_eq_zero_iff_eq_neg, neg_some]
  exact ⟨fun hP => (some.inj hP).right, fun hy => by simp only [some.injEq]; exact ⟨trivial, hy⟩⟩

end S_WeierstrassCurve_Affine_Point_two_nsmul_eq_zero_iff_Y_eq_negY
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_Affine_Point_two_nsmul_eq_zero_iff_Y_eq_negY.lean
section
namespace WeierstrassCurve.Affine.Point
theorem two_nsmul_eq_zero_iff_Y_eq_negY {F : Type*} [Field F] [DecidableEq F]
    {W : WeierstrassCurve.Affine F} {x y : F} (h : W.Nonsingular x y) :
    2 • (some _ _ h : W.Point) = 0 ↔ y = W.negY x y := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Affine_Point_two_nsmul_eq_zero_iff_Y_eq_negY.solution
end WeierstrassCurve.Affine.Point

end
