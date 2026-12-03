import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.ClassGroup.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WeierstrassCurve_nonempty_addEquiv_affine_point_zero_of_charZero

set_option maxHeartbeats 12800000
open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

namespace CuspAddEquiv

variable {L : Type*} [Field L] [CharZero L] [DecidableEq L]

abbrev W₀ : WeierstrassCurve L := ⟨0, 0, 0, 0, 0⟩

@[scoped simp] lemma W₀_a₁ : (W₀ (L := L)).toAffine.a₁ = 0 := rfl
@[scoped simp] lemma W₀_a₂ : (W₀ (L := L)).toAffine.a₂ = 0 := rfl
@[scoped simp] lemma W₀_a₃ : (W₀ (L := L)).toAffine.a₃ = 0 := rfl
@[scoped simp] lemma W₀_a₄ : (W₀ (L := L)).toAffine.a₄ = 0 := rfl
@[scoped simp] lemma W₀_a₆ : (W₀ (L := L)).toAffine.a₆ = 0 := rfl

lemma nonsing (u : L) (hu : u ≠ 0) :
    (W₀ (L := L)).toAffine.Nonsingular (u⁻¹ ^ 2) (u⁻¹ ^ 3) := by
  have hui : u⁻¹ ≠ 0 := inv_ne_zero hu
  rw [WeierstrassCurve.Affine.nonsingular_iff']
  refine ⟨?_, Or.inr ?_⟩
  · rw [WeierstrassCurve.Affine.equation_iff']; ring1
  · show (2 : L) * u⁻¹ ^ 3 + 0 * u⁻¹ ^ 2 + 0 ≠ 0
    simp only [zero_mul, add_zero]
    exact mul_ne_zero two_ne_zero (pow_ne_zero 3 hui)

noncomputable def psi (t : L) : (W₀ (L := L)).toAffine.Point :=
  if ht : t = 0 then 0 else .some (t⁻¹ ^ 2) (t⁻¹ ^ 3) (nonsing t ht)

lemma psi_zero : psi (0 : L) = 0 := by simp [psi]
lemma psi_ne_zero {t : L} (ht : t ≠ 0) :
    psi t = .some (t⁻¹ ^ 2) (t⁻¹ ^ 3) (nonsing t ht) := by simp [psi, ht]

lemma eq_and_ne {x y : L} (h : (W₀ (L := L)).toAffine.Nonsingular x y) :
    y ^ 2 = x ^ 3 ∧ y ≠ 0 := by
  rw [WeierstrassCurve.Affine.nonsingular_iff', WeierstrassCurve.Affine.equation_iff'] at h
  obtain ⟨heq, hns⟩ := h
  have hcurve : y ^ 2 = x ^ 3 := by linear_combination heq
  refine ⟨hcurve, fun hy => ?_⟩
  subst hy
  have hx : x = 0 :=
    pow_eq_zero_iff (n := 3) (by norm_num) |>.mp (by linear_combination -hcurve)
  subst hx
  rcases hns with h1 | h2
  · exact h1 (by ring)
  · exact h2 (by ring)

noncomputable def phi : (W₀ (L := L)).toAffine.Point → L
  | .zero => 0
  | .some x y _ => x / y

lemma phi_zero : phi (0 : (W₀ (L := L)).toAffine.Point) = 0 := rfl
@[scoped simp] lemma phi_zero' : phi (.zero : (W₀ (L := L)).toAffine.Point) = 0 := rfl
lemma phi_some {x y : L} (h : (W₀ (L := L)).toAffine.Nonsingular x y) :
    phi (.some x y h) = x / y := rfl

lemma phi_psi (t : L) : phi (psi t) = t := by
  by_cases ht : t = 0
  · simp [ht, psi_zero, phi_zero]
  · rw [psi_ne_zero ht, phi_some]
    rw [show (t⁻¹ ^ 2 : L) / t⁻¹ ^ 3 = t from by field_simp]

lemma phi_injective : Function.Injective (phi (L := L)) := by
  intro P Q hPQ
  rcases P with _ | ⟨x₁, y₁, h₁⟩ <;> rcases Q with _ | ⟨x₂, y₂, h₂⟩
  · rfl
  · exfalso
    obtain ⟨hc2, hy2⟩ := eq_and_ne h₂
    have hx2 : x₂ ≠ 0 := fun h0 => hy2
      (pow_eq_zero_iff (n:=2) two_ne_zero |>.mp (by rw [hc2, h0]; ring))
    rw [phi_zero', phi_some] at hPQ
    exact hx2 ((div_eq_zero_iff.mp hPQ.symm).resolve_right hy2)
  · exfalso
    obtain ⟨hc1, hy1⟩ := eq_and_ne h₁
    have hx1 : x₁ ≠ 0 := fun h0 => hy1
      (pow_eq_zero_iff (n:=2) two_ne_zero |>.mp (by rw [hc1, h0]; ring))
    rw [phi_zero', phi_some] at hPQ
    exact hx1 ((div_eq_zero_iff.mp hPQ).resolve_right hy1)
  · obtain ⟨hc1, hy1⟩ := eq_and_ne h₁
    obtain ⟨hc2, hy2⟩ := eq_and_ne h₂
    have hx1 : x₁ ≠ 0 := fun h0 => hy1
      (pow_eq_zero_iff (n:=2) two_ne_zero |>.mp (by rw [hc1, h0]; ring))
    have hx2 : x₂ ≠ 0 := fun h0 => hy2
      (pow_eq_zero_iff (n:=2) two_ne_zero |>.mp (by rw [hc2, h0]; ring))
    rw [phi_some, phi_some] at hPQ
    have key : ∀ {a b : L}, b ≠ 0 → b^2 = a^3 → (a/b)⁻¹^2 = a ∧ (a/b)⁻¹^3 = b := by
      intro a b hb hab
      have ha : a ≠ 0 := fun h0 => hb
        (pow_eq_zero_iff (n:=2) two_ne_zero |>.mp (by rw [hab, h0]; ring))
      rw [inv_div, div_pow, div_pow]
      constructor
      · rw [hab]; field_simp
      · rw [show b^3 = b * b^2 from by ring, hab]; field_simp
    obtain ⟨hx1', hy1'⟩ := key hy1 hc1
    obtain ⟨hx2', hy2'⟩ := key hy2 hc2
    have hxx : x₁ = x₂ := by rw [← hx1', ← hx2', hPQ]
    have hyy : y₁ = y₂ := by rw [← hy1', ← hy2', hPQ]
    subst hxx; subst hyy; rfl

lemma psi_phi (P : (W₀ (L := L)).toAffine.Point) : psi (phi P) = P :=
  phi_injective (by rw [phi_psi])

theorem psi_add (s t : L) : psi (s + t) = psi s + psi t := by
  by_cases hs : s = 0
  · simp only [hs, psi_zero, zero_add]
  by_cases ht : t = 0
  · simp only [ht, psi_zero, add_zero]
  rw [psi_ne_zero hs, psi_ne_zero ht]
  have hsi : (s⁻¹ : L) ≠ 0 := inv_ne_zero hs
  have hti : (t⁻¹ : L) ≠ 0 := inv_ne_zero ht
  by_cases hst : s + t = 0
  ·
    rw [hst, psi_zero]
    have hts : t = -s := by linear_combination hst
    refine (add_of_Y_eq ?_ ?_).symm
    · show (s⁻¹ ^ 2 : L) = t⁻¹ ^ 2
      rw [hts, inv_neg]; ring
    · show (s⁻¹ ^ 3 : L) = -t⁻¹ ^ 3 - 0 * t⁻¹ ^ 2 - 0
      rw [hts, inv_neg]; ring

  rw [psi_ne_zero hst]
  have hsti : ((s + t)⁻¹ : L) ≠ 0 := inv_ne_zero hst
  by_cases heq : s = t
  ·
    subst heq
    have hyne : (s⁻¹ ^ 3 : L) ≠ (W₀ (L := L)).toAffine.negY (s⁻¹ ^ 2) (s⁻¹ ^ 3) := by
      simp only [negY, W₀_a₁, W₀_a₃, zero_mul, sub_zero]
      intro h
      have h2 : (2 : L) * s⁻¹ ^ 3 = 0 := by linear_combination h
      exact (pow_ne_zero 3 hsi) ((mul_eq_zero.mp h2).resolve_left two_ne_zero)
    rw [add_of_Y_ne hyne, some.injEq, slope_of_Y_ne rfl hyne]
    simp only [addX, addY, negAddY, negY, W₀_a₁, W₀_a₂, W₀_a₃, W₀_a₄,
      zero_mul, mul_zero, sub_zero, add_zero]
    have h2s : (2 : L) * s⁻¹ ^ 3 ≠ 0 := mul_ne_zero two_ne_zero (pow_ne_zero 3 hsi)
    constructor
    · field_simp
      ring
    · field_simp
      ring
  ·
    have hxne : (s⁻¹ ^ 2 : L) ≠ t⁻¹ ^ 2 := by
      intro h
      have hsq : t ^ 2 = s ^ 2 := by
        have h' := h; field_simp at h'; linear_combination h'
      rcases mul_eq_zero.mp
        (show (s - t) * (s + t) = 0 from by linear_combination -hsq) with h1 | h2
      · exact heq (by linear_combination h1)
      · exact hst h2
    have hdiff : (s⁻¹ - t⁻¹ : L) ≠ 0 := fun h => hxne (by
      have h' : (s⁻¹ : L) = t⁻¹ := sub_eq_zero.mp h; rw [h'])
    have hsum : (s⁻¹ + t⁻¹ : L) ≠ 0 := fun h => hxne (by
      have h' : (s⁻¹ : L) = -t⁻¹ := by linear_combination h
      rw [h']; ring)

    have hst2 : (s * t * 2 + s ^ 2 + t ^ 2 : L) ≠ 0 := fun h =>
      hst (pow_eq_zero_iff (n := 2) two_ne_zero |>.mp
        (by linear_combination h : ((s + t : L))^2 = 0))
    have hst3 : (s * t ^ 2 * 3 + s ^ 2 * t * 3 + s ^ 3 + t ^ 3 : L) ≠ 0 := fun h =>
      hst (pow_eq_zero_iff (n := 3) (by norm_num) |>.mp
        (by linear_combination h : ((s + t : L))^3 = 0))
    rw [add_of_X_ne hxne, some.injEq, slope_of_X_ne hxne,
      show (s⁻¹ ^ 3 - t⁻¹ ^ 3 : L) / (s⁻¹ ^ 2 - t⁻¹ ^ 2)
          = (s⁻¹ ^ 2 + s⁻¹ * t⁻¹ + t⁻¹ ^ 2) / (s⁻¹ + t⁻¹) from by
        rw [show (s⁻¹ ^ 3 - t⁻¹ ^ 3 : L)
              = (s⁻¹ - t⁻¹) * (s⁻¹ ^ 2 + s⁻¹ * t⁻¹ + t⁻¹ ^ 2) from by ring,
            show (s⁻¹ ^ 2 - t⁻¹ ^ 2 : L) = (s⁻¹ - t⁻¹) * (s⁻¹ + t⁻¹) from by ring,
            mul_div_mul_left _ _ hdiff]]
    simp only [addX, addY, negAddY, negY, W₀_a₁, W₀_a₂, W₀_a₃,
      zero_mul, mul_zero, sub_zero, add_zero]
    refine ⟨?_, ?_⟩
    all_goals
      have hrel : ((s + t)⁻¹ : L) * (s⁻¹ + t⁻¹) = s⁻¹ * t⁻¹ := by field_simp; ring
      set u := (s⁻¹ : L) with hu
      set v := (t⁻¹ : L) with hv
      set w := ((s + t)⁻¹ : L) with hw
      clear_value u v w
      clear hu hv hw hs ht hst hsi hti hsti heq hxne hdiff hst2 hst3

      have hw2 : w = u * v / (u + v) := by rw [eq_div_iff hsum]; exact hrel
      rw [hw2]
      field_simp
      ring

end CuspAddEquiv
p2m_reactivate "P2MW.S_WeierstrassCurve_nonempty_addEquiv_affine_point_zero_of_charZero.CuspAddEquiv"

theorem solution
    (L : Type*) [Field L] [CharZero L] [DecidableEq L] :
    Nonempty ((⟨0, 0, 0, 0, 0⟩ : WeierstrassCurve L).toAffine.Point ≃+ L) := by
  exact ⟨(AddEquiv.mk'
    ⟨CuspAddEquiv.psi, CuspAddEquiv.phi, CuspAddEquiv.phi_psi, CuspAddEquiv.psi_phi⟩
    CuspAddEquiv.psi_add).symm⟩

end S_WeierstrassCurve_nonempty_addEquiv_affine_point_zero_of_charZero
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_nonempty_addEquiv_affine_point_zero_of_charZero.lean
section
theorem WeierstrassCurve.nonempty_addEquiv_affine_point_zero_of_charZero
    (L : Type*) [Field L] [CharZero L] [DecidableEq L] :
    Nonempty ((⟨0, 0, 0, 0, 0⟩ : WeierstrassCurve L).toAffine.Point ≃+ L) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_nonempty_addEquiv_affine_point_zero_of_charZero.solution

end
