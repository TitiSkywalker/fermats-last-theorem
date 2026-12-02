import Definitions.Def_EllipticCurve_DivisionPolynomialOmega
import Definitions.Def_WeierstrassCurve_EDSEngine
import Mathlib.NumberTheory.EllipticDivisibilitySequence
import Mathlib.Algebra.Ring.NegOnePow
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.FieldSimp
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Degree
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.FieldTheory.Separable
import Mathlib.Data.Nat.Factorization.Induction
import Mathlib.Logic.Embedding.Set
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Set.Card
import Mathlib.Algebra.Module.Torsion.Basic
import P2M.Util
namespace P2MW.S_WeierstrassCurve_two_mul_omega

section PortCardMulXY

namespace PortCard

p2m_open "WeierstrassCurve P2MW.S_WeierstrassCurve_two_mul_omega.WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point Polynomial"
open scoped Polynomial.Bivariate

end PortCard

end PortCardMulXY

universe u v

section M4WilesOmega

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "Affine map Jacobian.nonsingular_of_Z_ne_zero Jacobian.Point.toAffineAddEquiv_symm_apply mk Jacobian Jacobian.Point.ext Jacobian.Point.fromAffine Jacobian.Point.toAffineAddEquiv_apply ΨSq toAffine Affine.Point Jacobian.Point.toAffineAddEquiv Jacobian.Point baseChange Jacobian.Point.toAffineLift_of_Z_ne_zero Jacobian.Point.mk ψDbl twoω Universal.curve Universal.map_specialize ω ω_eq_map_of_twoω_eq two_mul_ω_of_twoω_universal_eq map_specialize ψc ωe two_mul_ωe map_ωe smulEval zsmul_eq_smulEval evalEval_ψ_sq evalEval_φ"
p2m_open "WeierstrassCurve"

open Polynomial
open scoped Polynomial.Bivariate

variable {R : Type*} [CommRing R] (W : WeierstrassCurve R)

lemma ψc_eq_ψDbl (n : ℤ) : W.ψc n = W.ψDbl n := rfl

lemma twoω_eq_two_mul_ωe (n : ℤ) : W.twoω n = 2 * W.ωe n := by
  rw [two_mul_ωe, ψc_eq_ψDbl, twoω]
  ring

namespace Universal p2m_export "WeierstrassCurve.Universal" "curve map_specialize" end Universal
p2m_open_scoped "WeierstrassCurve.Universal" in

lemma Universal.twoω_curve_eq (n : ℤ) : Universal.curve.twoω n = 2 * Universal.curve.ωe n :=
  twoω_eq_two_mul_ωe _ n

private theorem _root_.WeierstrassCurve.two_mul_ω_eq_twoω (n : ℤ) : 2 * W.ω n = W.twoω n :=
  W.two_mul_ω_of_twoω_universal_eq (Universal.twoω_curve_eq n)

p2m_export "WeierstrassCurve" "two_mul_ω_eq_twoω"
end WeierstrassCurve

end M4WilesOmega

open Polynomial
open scoped Polynomial.Bivariate

theorem solution {R : Type*} [CommRing R] (W : WeierstrassCurve R) (n : ℤ) : 2 * W.ω n = W.twoω n :=
  W.two_mul_ω_eq_twoω n
