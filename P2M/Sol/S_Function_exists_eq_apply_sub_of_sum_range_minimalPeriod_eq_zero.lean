import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Function_exists_eq_apply_sub_of_sum_range_minimalPeriod_eq_zero

set_option autoImplicit false

namespace Function
p2m_export "Function" "minimalPeriod_apply_iterate minimalPeriod_pos_iff_mem_periodicPts iterate_succ_apply' iterate_add_apply iterate_zero_apply isPeriodicPt_minimalPeriod minimalPeriod IsPeriodicPt iterate_eq_iterate_iff_of_lt_minimalPeriod"
p2m_open "Function"
namespace OrbitPrimitive

variable {X : Type*} (f : X → X) (hf : ∀ x : X, 0 < minimalPeriod f x)

def rel (x y : X) : Prop := ∃ k : ℕ, f^[k] x = y

include hf in
theorem rel_symm {x y : X} (h : rel f x y) : rel f y x := by
  obtain ⟨k, rfl⟩ := h

  refine ⟨minimalPeriod f x * k - k, ?_⟩
  have hper : IsPeriodicPt f (minimalPeriod f x) x := isPeriodicPt_minimalPeriod f x
  have h1 : f^[minimalPeriod f x * k - k] (f^[k] x) = f^[minimalPeriod f x * k] x := by
    rw [← iterate_add_apply, Nat.sub_add_cancel (Nat.le_mul_of_pos_left k (hf x))]
  rw [h1]
  exact (hper.mul_const k).eq

theorem rel_refl (x : X) : rel f x x := ⟨0, rfl⟩

theorem rel_trans {x y z : X} (h₁ : rel f x y) (h₂ : rel f y z) : rel f x z := by
  obtain ⟨k, rfl⟩ := h₁
  obtain ⟨l, rfl⟩ := h₂
  exact ⟨l + k, by rw [iterate_add_apply]⟩

def orbitSetoid (hf : ∀ x : X, 0 < minimalPeriod f x) : Setoid X where
  r := rel f
  iseqv := ⟨rel_refl f, rel_symm f hf, rel_trans f⟩

noncomputable def base (x : X) : X := (Quotient.mk (orbitSetoid f hf) x).out

theorem rel_base (x : X) : rel f (base f hf x) x := by
  have h : Quotient.mk (orbitSetoid f hf) (base f hf x) = Quotient.mk (orbitSetoid f hf) x := Quotient.out_eq _
  exact Quotient.exact (s := orbitSetoid f hf) h

theorem base_apply (x : X) : base f hf (f x) = base f hf x := by
  unfold base
  congr 1
  apply Quotient.sound
  show rel f (f x) x
  exact rel_symm f hf ⟨1, rfl⟩

open Classical in

noncomputable def idx (x : X) : ℕ := Nat.find (rel_base f hf x)

open Classical in
theorem iterate_idx (x : X) : f^[idx f hf x] (base f hf x) = x := Nat.find_spec (rel_base f hf x)

open Classical in
theorem idx_lt (x : X) : idx f hf x < minimalPeriod f (base f hf x) := by
  by_contra h
  push_neg at h

  have hm := hf (base f hf x)
  have key : f^[idx f hf x - minimalPeriod f (base f hf x)] (base f hf x) = x := by
    have e : f^[idx f hf x - minimalPeriod f (base f hf x)] (f^[minimalPeriod f (base f hf x)] (base f hf x))
        = f^[idx f hf x] (base f hf x) := by
      rw [← iterate_add_apply, Nat.sub_add_cancel h]
    rw [show f^[minimalPeriod f (base f hf x)] (base f hf x) = base f hf x from
      (isPeriodicPt_minimalPeriod f _).eq, iterate_idx] at e
    exact e
  have := Nat.find_min (rel_base f hf x) (m := idx f hf x - minimalPeriod f (base f hf x)) (by unfold idx at *; omega)
  exact this key

open Classical in

theorem idx_apply (x : X) :
    (idx f hf (f x) = idx f hf x + 1 ∧ idx f hf x + 1 < minimalPeriod f (base f hf x)) ∨
    (idx f hf (f x) = 0 ∧ idx f hf x + 1 = minimalPeriod f (base f hf x)) := by
  have hb : base f hf (f x) = base f hf x := base_apply f hf x
  have hlt := idx_lt f hf x
  have hstep : f^[idx f hf x + 1] (base f hf x) = f x := by
    rw [iterate_succ_apply', iterate_idx]
  rcases Nat.lt_or_ge (idx f hf x + 1) (minimalPeriod f (base f hf x)) with h | h
  · left
    refine ⟨?_, h⟩

    have hle : idx f hf (f x) ≤ idx f hf x + 1 := by
      unfold idx
      exact Nat.find_min' _ (by rw [hb]; exact hstep)
    have hlt' : idx f hf (f x) < minimalPeriod f (base f hf x) := lt_of_le_of_lt hle h
    have heq : f^[idx f hf (f x)] (base f hf x) = f^[idx f hf x + 1] (base f hf x) := by
      rw [hstep, ← hb, iterate_idx]
    exact (iterate_eq_iterate_iff_of_lt_minimalPeriod hlt' h).mp heq
  · right
    have heq : idx f hf x + 1 = minimalPeriod f (base f hf x) := le_antisymm hlt (by exact h)
    refine ⟨?_, heq⟩
    have : f x = base f hf x := by
      rw [← hstep, heq]
      exact (isPeriodicPt_minimalPeriod f _).eq
    unfold idx
    rw [Nat.find_eq_zero]
    show f^[0] (base f hf (f x)) = f x
    rw [hb, iterate_zero_apply, this]

end OrbitPrimitive

open OrbitPrimitive in

theorem OrbitPrimitive.main {X : Type*} {A : Type*} [AddCommGroup A]
    (f : X → X) (hf : ∀ x : X, 0 < minimalPeriod f x) (v : X → A)
    (hv : ∀ x : X, ∑ k ∈ Finset.range (minimalPeriod f x), v (f^[k] x) = 0) :
    ∃ G : X → A, ∀ x : X, v x = G (f x) - G x := by
  classical
  refine ⟨fun x => ∑ k ∈ Finset.range (idx f hf x), v (f^[k] (base f hf x)), fun x => ?_⟩
  simp only
  rw [base_apply f hf x]
  rcases idx_apply f hf x with ⟨h1, -⟩ | ⟨h0, hm⟩
  · rw [h1, Finset.sum_range_succ, iterate_idx, add_sub_cancel_left]
  · rw [h0, Finset.sum_range_zero, zero_sub]
    have htot := hv (base f hf x)
    rw [← hm, Finset.sum_range_succ, iterate_idx] at htot

    exact (neg_eq_of_add_eq_zero_left htot).symm ▸ (neg_neg _).symm

end Function

theorem solution {X : Type*} {A : Type*} [AddCommGroup A]
    (f : X → X) (hf : ∀ x : X, 0 < Function.minimalPeriod f x) (v : X → A)
    (hv : ∀ x : X, ∑ k ∈ Finset.range (Function.minimalPeriod f x), v (f^[k] x) = 0) :
    ∃ G : X → A, ∀ x : X, v x = G (f x) - G x :=
  Function.OrbitPrimitive.main f hf v hv

end S_Function_exists_eq_apply_sub_of_sum_range_minimalPeriod_eq_zero
end P2MW

-- merged from Theorems/Thm_Function_exists_eq_apply_sub_of_sum_range_minimalPeriod_eq_zero.lean
section
set_option autoImplicit false

theorem Function.exists_eq_apply_sub_of_sum_range_minimalPeriod_eq_zero {X : Type*} {A : Type*} [AddCommGroup A]
    (f : X → X) (hf : ∀ x : X, 0 < Function.minimalPeriod f x) (v : X → A)
    (hv : ∀ x : X, ∑ k ∈ Finset.range (Function.minimalPeriod f x), v (f^[k] x) = 0) :
    ∃ G : X → A, ∀ x : X, v x = G (f x) - G x := by p2m_exact_reverting @_root_.P2MW.S_Function_exists_eq_apply_sub_of_sum_range_minimalPeriod_eq_zero.solution

end
