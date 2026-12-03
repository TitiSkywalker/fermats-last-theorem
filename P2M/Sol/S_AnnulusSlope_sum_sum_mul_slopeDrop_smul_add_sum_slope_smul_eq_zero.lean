import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Pi.Interval
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_AnnulusSlope_sum_sum_mul_slopeDrop_smul_add_sum_slope_smul_eq_zero

set_option autoImplicit false

universe u v

set_option autoImplicit false

open Finset BigOperators

namespace AnnulusSlope

def slope (g : ℕ → ℤ) (d : ℕ) : ℤ := g d - g (d - 1)

def drop (g : ℕ → ℤ) (d : ℕ) : ℤ := slope g d - slope g (d + 1)

theorem sum_mul_drop_eq (g : ℕ → ℤ) (e : ℕ) (he : 1 ≤ e) :
    ∑ d ∈ Ico 1 e, (d : ℤ) * drop g d = (g e - g 0) - (e : ℤ) * slope g e := by
  induction e, he using Nat.le_induction with
  | base => simp [slope]
  | succ n hn ih =>
      rw [Finset.sum_Ico_succ_top hn, ih]
      simp only [drop, slope, Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one]
      ring

theorem lattice_identity {S : Type*} [Fintype S] {M : Type*} [AddCommGroup M]
    (coord : S → M) (v : M) (e : S → ℕ) (he : ∀ s, 1 ≤ e s)
    (hv : ∀ s, (e s : ℤ) • coord s = v) (hsum : ∑ s, coord s = 0)
    (g : S → ℕ → ℤ) (δ : ℤ) (hδ : ∀ s, g s (e s) - g s 0 = δ) :
    ∑ s, (∑ d ∈ Ico 1 (e s), (d : ℤ) * drop (g s) d) • coord s + (∑ s, slope (g s) (e s)) • v = 0 := by
  have h1 : ∀ s, (∑ d ∈ Ico 1 (e s), (d : ℤ) * drop (g s) d) • coord s =
      δ • coord s - slope (g s) (e s) • v := by
    intro s
    rw [sum_mul_drop_eq (g s) (e s) (he s), hδ, sub_smul, mul_comm, ← smul_smul, hv]
  simp_rw [h1]
  rw [Finset.sum_sub_distrib, ← Finset.smul_sum, hsum, smul_zero, zero_sub, Finset.sum_smul, neg_add_cancel]

end AnnulusSlope

open Finset BigOperators in
theorem solution
    {S : Type u} [Fintype S] {M : Type v} [AddCommGroup M]
    (coord : S → M) (v : M) (e : S → ℕ) (he : ∀ s, 1 ≤ e s)
    (hv : ∀ s, (e s : ℤ) • coord s = v) (hsum : ∑ s, coord s = 0)
    (g : S → ℕ → ℤ) (δ : ℤ) (hδ : ∀ s, g s (e s) - g s 0 = δ) :
    ∑ s, (∑ d ∈ Finset.Ico 1 (e s),
        (d : ℤ) * ((g s d - g s (d - 1)) - (g s (d + 1) - g s d))) • coord s +
      (∑ s, (g s (e s) - g s (e s - 1))) • v = 0 :=
  AnnulusSlope.lattice_identity coord v e he hv hsum g δ hδ

end S_AnnulusSlope_sum_sum_mul_slopeDrop_smul_add_sum_slope_smul_eq_zero
end P2MW

-- merged from Theorems/Thm_AnnulusSlope_sum_sum_mul_slopeDrop_smul_add_sum_slope_smul_eq_zero.lean
section
set_option autoImplicit false

universe u v

open Finset BigOperators

theorem AnnulusSlope.sum_sum_mul_slopeDrop_smul_add_sum_slope_smul_eq_zero
    {S : Type u} [Fintype S] {M : Type v} [AddCommGroup M]
    (coord : S → M) (v : M) (e : S → ℕ) (he : ∀ s, 1 ≤ e s)
    (hv : ∀ s, (e s : ℤ) • coord s = v) (hsum : ∑ s, coord s = 0)
    (g : S → ℕ → ℤ) (δ : ℤ) (hδ : ∀ s, g s (e s) - g s 0 = δ) :
    ∑ s, (∑ d ∈ Finset.Ico 1 (e s),
        (d : ℤ) * ((g s d - g s (d - 1)) - (g s (d + 1) - g s d))) • coord s +
      (∑ s, (g s (e s) - g s (e s - 1))) • v = 0 := by p2m_exact_reverting @_root_.P2MW.S_AnnulusSlope_sum_sum_mul_slopeDrop_smul_add_sum_slope_smul_eq_zero.solution

end
