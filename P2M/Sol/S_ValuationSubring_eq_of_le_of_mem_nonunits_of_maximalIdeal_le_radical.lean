import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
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
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_eq_of_le_of_mem_nonunits_of_maximalIdeal_le_radical

set_option autoImplicit false

theorem solution
    {K : Type*} [Field K] (V W : ValuationSubring K) (hVW : V ≤ W)
    (x : ↥V) (hxW : (x : K) ∈ W.nonunits)
    (hrad : IsLocalRing.maximalIdeal ↥V ≤ (Ideal.span {x}).radical) :
    V = W := by
  have hxP : x ∈ V.idealOfLE W hVW := by
    have h1 : ((V.inclusion W hVW x : ↥W) : K) ∈ W.nonunits := hxW
    exact Ideal.mem_comap.mpr (ValuationSubring.coe_mem_nonunits_iff.mp h1)
  have hle : IsLocalRing.maximalIdeal ↥V ≤ V.idealOfLE W hVW := by
    refine le_trans hrad ?_
    refine (Ideal.IsPrime.radical_le_iff inferInstance).mpr ?_
    exact (Ideal.span_singleton_le_iff_mem _).mpr hxP
  have heq : V.idealOfLE W hVW = IsLocalRing.maximalIdeal ↥V :=
    le_antisymm (IsLocalRing.le_maximalIdeal (Ideal.IsPrime.ne_top inferInstance)) hle
  have key : ∀ (P : Ideal ↥V) (hP : P.IsPrime), P = IsLocalRing.maximalIdeal ↥V →
      @ValuationSubring.ofPrime K _ V P hP = V := by
    rintro P hP rfl
    exact ValuationSubring.ofPrime_top V
  have h2 : V.ofPrime (V.idealOfLE W hVW) = W := ValuationSubring.ofPrime_idealOfLE V W hVW
  rw [key _ _ heq] at h2
  exact h2

end S_ValuationSubring_eq_of_le_of_mem_nonunits_of_maximalIdeal_le_radical
end P2MW

-- merged from Theorems/Thm_ValuationSubring_eq_of_le_of_mem_nonunits_of_maximalIdeal_le_radical.lean
section
set_option autoImplicit false

theorem ValuationSubring.eq_of_le_of_mem_nonunits_of_maximalIdeal_le_radical
    {K : Type*} [Field K] (V W : ValuationSubring K) (hVW : V ≤ W)
    (x : ↥V) (hxW : (x : K) ∈ W.nonunits)
    (hrad : IsLocalRing.maximalIdeal ↥V ≤ (Ideal.span {x}).radical) :
    V = W := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_eq_of_le_of_mem_nonunits_of_maximalIdeal_le_radical.solution

end
