import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.ClassGroup.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WeierstrassCurve_exists_xCoord_rep_comp

open Polynomial

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "Affine map Affine.Point.some toAffine Affine.Point"
namespace XRepComp
p2m_open "WeierstrassCurve"

variable {k : Type*} [Field k]

noncomputable def hom (m : ℕ) (u v p : k[X]) : k[X] :=
  ∑ i ∈ Finset.range (m + 1), C (p.coeff i) * u ^ i * v ^ (m - i)

theorem eval_hom {m : ℕ} {u v p : k[X]} (hp : p.natDegree ≤ m) {x x' : k}
    (hx : x' * v.eval x = u.eval x) :
    (hom m u v p).eval x = (v.eval x) ^ m * p.eval x' := by
  simp only [hom, eval_finsetSum, eval_mul, eval_pow, eval_C]
  rw [eval_eq_sum_range' (Nat.lt_succ_of_le hp), Finset.mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [Finset.mem_range] at hi
  rw [← hx, mul_pow, show (v.eval x) ^ m = (v.eval x) ^ i * (v.eval x) ^ (m - i) by
    rw [← pow_add, Nat.add_sub_cancel' (Nat.lt_succ_iff.mp hi)]]
  ring

theorem eval_hom_of_root {m : ℕ} {u v : k[X]} (p : k[X]) {x : k} (hx : v.eval x = 0) :
    (hom m u v p).eval x = p.coeff m * (u.eval x) ^ m := by
  simp only [hom, eval_finsetSum, eval_mul, eval_pow, eval_C, hx]
  rw [Finset.sum_eq_single m]
  · simp
  · intro i hi him
    rw [Finset.mem_range] at hi
    rw [zero_pow (Nat.sub_ne_zero_of_lt (lt_of_le_of_ne (Nat.lt_succ_iff.mp hi) him)), mul_zero]
  · intro h; exact absurd (Finset.self_mem_range_succ m) h

theorem natDegree_term_lt {m : ℕ} {u v : k[X]} (hvu : v.natDegree < u.natDegree) (c : k) {i : ℕ}
    (hi : i < m) : (C c * u ^ i * v ^ (m - i)).natDegree < m * u.natDegree := by
  calc (C c * u ^ i * v ^ (m - i)).natDegree
      ≤ (C c * u ^ i).natDegree + (v ^ (m - i)).natDegree := natDegree_mul_le
    _ ≤ i * u.natDegree + (m - i) * v.natDegree :=
        add_le_add ((natDegree_C_mul_le _ _).trans natDegree_pow_le) natDegree_pow_le
    _ < i * u.natDegree + (m - i) * u.natDegree :=
        Nat.add_lt_add_left (Nat.mul_lt_mul_of_pos_left hvu (Nat.sub_pos_of_lt hi)) _
    _ = m * u.natDegree := by rw [← add_mul, Nat.add_sub_cancel' hi.le]

theorem natDegree_hom_eq {m : ℕ} {u v s : k[X]} (hvu : v.natDegree < u.natDegree)
    (hs : s.natDegree = m) (hs0 : s ≠ 0) (hm : 0 < m) :
    (hom m u v s).natDegree = m * u.natDegree := by
  have hu0 : u ≠ 0 := by rintro rfl; simp at hvu
  have hmain : (C (s.coeff m) * u ^ m * v ^ (m - m)).natDegree = m * u.natDegree := by
    rw [Nat.sub_self, pow_zero, mul_one, natDegree_C_mul, natDegree_pow]
    rw [← hs, coeff_natDegree]; exact leadingCoeff_ne_zero.mpr hs0
  have hrest : (∑ i ∈ Finset.range m, C (s.coeff i) * u ^ i * v ^ (m - i)).natDegree
      < m * u.natDegree := by
    have hpos : 0 < m * u.natDegree := Nat.mul_pos hm (lt_of_le_of_lt (Nat.zero_le _) hvu)
    refine lt_of_le_of_lt (natDegree_sum_le_of_forall_le _ _ (n := m * u.natDegree - 1)
      fun i hi => ?_) (Nat.sub_one_lt hpos.ne')
    exact Nat.le_sub_one_of_lt (natDegree_term_lt hvu _ (Finset.mem_range.mp hi))
  rw [hom, Finset.sum_range_succ, natDegree_add_eq_right_of_natDegree_lt (hmain ▸ hrest), hmain]

theorem natDegree_hom_lt {m : ℕ} {u v t : k[X]} (hvu : v.natDegree < u.natDegree)
    (ht : t.natDegree < m) : (hom m u v t).natDegree < m * u.natDegree := by
  have hpos : 0 < m * u.natDegree :=
    Nat.mul_pos (lt_of_le_of_lt (Nat.zero_le _) ht) (lt_of_le_of_lt (Nat.zero_le _) hvu)
  refine lt_of_le_of_lt (natDegree_sum_le_of_forall_le _ _ (n := m * u.natDegree - 1)
    fun i hi => ?_) (Nat.sub_one_lt hpos.ne')
  rcases (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)).lt_or_eq with hi | rfl
  · exact Nat.le_sub_one_of_lt (natDegree_term_lt hvu _ hi)
  · rw [coeff_eq_zero_of_natDegree_lt ht, C_0, zero_mul, zero_mul, natDegree_zero]
    exact Nat.zero_le _

theorem isCoprime_hom [IsAlgClosed k] {m : ℕ} {u v s t : k[X]} (huv : IsCoprime u v)
    (hst : IsCoprime s t) (hs : s.natDegree = m) (hs0 : s ≠ 0) (ht : t.natDegree < m) :
    IsCoprime (hom m u v s) (hom m u v t) := by
  rw [Polynomial.isCoprime_iff_aeval_ne_zero_of_isAlgClosed (k := k) (K := k)]
  intro x
  simp only [coe_aeval_eq_eval]
  by_cases hv : v.eval x = 0
  · left
    rw [eval_hom_of_root s hv, ← hs, coeff_natDegree]
    refine mul_ne_zero (leadingCoeff_ne_zero.mpr hs0) (pow_ne_zero _ fun hu => ?_)
    have := (Polynomial.isCoprime_iff_aeval_ne_zero_of_isAlgClosed (k := k) (K := k) u v).mp huv x
    simp only [coe_aeval_eq_eval] at this
    exact this.elim (fun h => h hu) (fun h => h hv)
  · have hx : u.eval x / v.eval x * v.eval x = u.eval x := div_mul_cancel₀ _ hv
    rw [eval_hom hs.le hx, eval_hom (ht.le.trans le_rfl) hx]
    have := (Polynomial.isCoprime_iff_aeval_ne_zero_of_isAlgClosed (k := k) (K := k) s t).mp hst
      (u.eval x / v.eval x)
    simp only [coe_aeval_eq_eval] at this
    exact this.imp (fun h => mul_ne_zero (pow_ne_zero _ hv) h)
      (fun h => mul_ne_zero (pow_ne_zero _ hv) h)

end WeierstrassCurve.XRepComp

open WeierstrassCurve.XRepComp in
theorem solution {k : Type*} [Field k] [IsAlgClosed k] (W₁ W₂ W₃ : WeierstrassCurve k) (α : W₁.toAffine.Point → W₂.toAffine.Point) (β : W₂.toAffine.Point → W₃.toAffine.Point) {u v s t : Polynomial k} {B B' : Set k} (huv : IsCoprime u v) (hvu : v.natDegree < u.natDegree) (hB : B.Finite) (hα : ∀ (x y : k) (h : W₁.toAffine.Nonsingular x y), x ∉ B → ∃ (x' y' : k) (h' : W₂.toAffine.Nonsingular x' y'), α (WeierstrassCurve.Affine.Point.some x y h) = WeierstrassCurve.Affine.Point.some x' y' h' ∧ x' * v.eval x = u.eval x) (hst : IsCoprime s t) (hts : t.natDegree < s.natDegree) (hB' : B'.Finite) (hβ : ∀ (x y : k) (h : W₂.toAffine.Nonsingular x y), x ∉ B' → ∃ (x' y' : k) (h' : W₃.toAffine.Nonsingular x' y'), β (WeierstrassCurve.Affine.Point.some x y h) = WeierstrassCurve.Affine.Point.some x' y' h' ∧ x' * t.eval x = s.eval x) : ∃ (U V : Polynomial k) (B'' : Set k), IsCoprime U V ∧ V.natDegree < U.natDegree ∧ U.natDegree = u.natDegree * s.natDegree ∧ B''.Finite ∧ ∀ (x y : k) (h : W₁.toAffine.Nonsingular x y), x ∉ B'' → ∃ (x' y' : k) (h' : W₃.toAffine.Nonsingular x' y'), β (α (WeierstrassCurve.Affine.Point.some x y h)) = WeierstrassCurve.Affine.Point.some x' y' h' ∧ x' * V.eval x = U.eval x := by
  have hs0 : s ≠ 0 := by rintro rfl; simp at hts
  set m := s.natDegree with hm
  have hv0 : v ≠ 0 := by
    rintro rfl
    have := natDegree_eq_zero_of_isUnit (isCoprime_zero_right.mp huv)
    omega
  have hmpos : 0 < m := lt_of_le_of_lt (Nat.zero_le _) hts
  have hdegU : (hom m u v s).natDegree = m * u.natDegree := natDegree_hom_eq hvu rfl hs0 hmpos

  have hux : ∀ x' : k, u - C x' * v ≠ 0 := by
    intro x' h0
    have h1 : u = C x' * v := sub_eq_zero.mp h0
    have := (natDegree_C_mul_le x' v).trans_lt hvu
    rw [← h1] at this
    exact lt_irrefl _ this
  refine ⟨hom m u v s, hom m u v t,
    B ∪ {x | v.IsRoot x} ∪ ⋃ x' ∈ B', {x | (u - C x' * v).IsRoot x},
    isCoprime_hom huv hst rfl hs0 hts, ?_, ?_, ?_, ?_⟩
  · rw [hdegU]; exact natDegree_hom_lt hvu hts
  · rw [hdegU, mul_comm]
  · exact (hB.union (finite_setOf_isRoot hv0)).union
      (hB'.biUnion fun x' _ => finite_setOf_isRoot (hux x'))
  · intro x y h hx
    simp only [Set.mem_union, Set.mem_setOf_eq, Set.mem_iUnion, IsRoot.def, not_or,
      not_exists, eval_sub, eval_mul, eval_C] at hx
    obtain ⟨⟨hxB, hvx⟩, hxB'⟩ := hx
    obtain ⟨x', y', h', hαP, hx'⟩ := hα x y h hxB
    have hx'B' : x' ∉ B' := fun hmem => hxB' x' hmem (by rw [← hx']; ring)
    obtain ⟨x'', y'', h'', hβP, hx''⟩ := hβ x' y' h' hx'B'
    refine ⟨x'', y'', h'', by rw [hαP, hβP], ?_⟩
    rw [eval_hom hts.le hx', eval_hom le_rfl hx', mul_left_comm, hx'']

end S_WeierstrassCurve_exists_xCoord_rep_comp
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_exists_xCoord_rep_comp.lean
section
theorem WeierstrassCurve.exists_xCoord_rep_comp {k : Type*} [Field k] [IsAlgClosed k] (W₁ W₂ W₃ : WeierstrassCurve k) (α : W₁.toAffine.Point → W₂.toAffine.Point) (β : W₂.toAffine.Point → W₃.toAffine.Point) {u v s t : Polynomial k} {B B' : Set k} (huv : IsCoprime u v) (hvu : v.natDegree < u.natDegree) (hB : B.Finite) (hα : ∀ (x y : k) (h : W₁.toAffine.Nonsingular x y), x ∉ B → ∃ (x' y' : k) (h' : W₂.toAffine.Nonsingular x' y'), α (WeierstrassCurve.Affine.Point.some x y h) = WeierstrassCurve.Affine.Point.some x' y' h' ∧ x' * v.eval x = u.eval x) (hst : IsCoprime s t) (hts : t.natDegree < s.natDegree) (hB' : B'.Finite) (hβ : ∀ (x y : k) (h : W₂.toAffine.Nonsingular x y), x ∉ B' → ∃ (x' y' : k) (h' : W₃.toAffine.Nonsingular x' y'), β (WeierstrassCurve.Affine.Point.some x y h) = WeierstrassCurve.Affine.Point.some x' y' h' ∧ x' * t.eval x = s.eval x) : ∃ (U V : Polynomial k) (B'' : Set k), IsCoprime U V ∧ V.natDegree < U.natDegree ∧ U.natDegree = u.natDegree * s.natDegree ∧ B''.Finite ∧ ∀ (x y : k) (h : W₁.toAffine.Nonsingular x y), x ∉ B'' → ∃ (x' y' : k) (h' : W₃.toAffine.Nonsingular x' y'), β (α (WeierstrassCurve.Affine.Point.some x y h)) = WeierstrassCurve.Affine.Point.some x' y' h' ∧ x' * V.eval x = U.eval x := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_xCoord_rep_comp.solution

end
