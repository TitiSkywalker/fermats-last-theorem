import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.UniqueFactorizationDomain.Kaplansky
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
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LaurentPolynomial_uniqueFactorizationMonoid
set_option autoImplicit false
set_option maxHeartbeats 3200000
universe u v

open scoped Polynomial
open LaurentPolynomial

namespace LaurentUFD

theorem uniqueFactorizationMonoid_of_isLocalization
    {R : Type u} [CommRing R] [IsDomain R] [UniqueFactorizationMonoid R]
    (M : Submonoid R) (hM : M ≤ nonZeroDivisors R)
    (S : Type v) [CommRing S] [Algebra R S] [IsLocalization M S] : UniqueFactorizationMonoid S := by
  haveI : IsDomain S := IsLocalization.isDomain_of_le_nonZeroDivisors S hM
  refine UniqueFactorizationMonoid.iff_exists_prime_mem_of_isPrime.mpr fun J hJ hJp => ?_
  haveI := hJp

  set I : Ideal R := J.under R with hI
  haveI hIp : I.IsPrime := Ideal.IsPrime.under R J
  have hI0 : I ≠ ⊥ := by
    intro h0
    apply hJ
    rw [eq_bot_iff]
    intro s hs
    obtain ⟨⟨r, m⟩, rfl⟩ := IsLocalization.mk'_surjective M s
    have hr : algebraMap R S r ∈ J := by
      have := J.mul_mem_left (algebraMap R S m) hs
      rwa [IsLocalization.mul_mk'_eq_mk'_of_mul, IsLocalization.mk'_mul_cancel_left] at this
    have hrI : r ∈ I := Ideal.mem_comap.mpr hr
    rw [h0, Ideal.mem_bot] at hrI
    rw [Submodule.mem_bot, hrI]
    exact IsLocalization.mk'_zero _

  obtain ⟨p, hpI, hp⟩ := (UniqueFactorizationMonoid.iff_exists_prime_mem_of_isPrime.mp ‹_› I hI0 hIp)
  refine ⟨algebraMap R S p, Ideal.mem_comap.mp hpI, ?_⟩

  have hdisj : Disjoint (M : Set R) (Ideal.span {p} : Set R) := by
    rw [Set.disjoint_left]
    intro m hm hmp
    obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp hmp
    have hu : IsUnit (algebraMap R S (c * p)) := IsLocalization.map_units S ⟨c * p, hm⟩
    rw [map_mul] at hu
    exact hJp.ne_top (J.eq_top_of_isUnit_mem (Ideal.mem_comap.mp hpI) (isUnit_of_mul_isUnit_right hu))
  have hprime : (Ideal.map (algebraMap R S) (Ideal.span {p})).IsPrime :=
    IsLocalization.isPrime_of_isPrime_disjoint M S _ ((Ideal.span_singleton_prime hp.ne_zero).mpr hp) hdisj
  rw [Ideal.map_span, Set.image_singleton] at hprime
  have hp0 : algebraMap R S p ≠ 0 := fun h =>
    hp.ne_zero ((IsLocalization.injective S hM) (by rw [h, map_zero]))
  exact (Ideal.span_singleton_prime hp0).mp hprime

theorem laurentPolynomial (R : Type u) [CommRing R] [IsDomain R] [UniqueFactorizationMonoid R] :
    UniqueFactorizationMonoid R[T;T⁻¹] :=
  uniqueFactorizationMonoid_of_isLocalization (Submonoid.powers (Polynomial.X : R[X]))
    (powers_le_nonZeroDivisors_of_noZeroDivisors Polynomial.X_ne_zero) R[T;T⁻¹]

end LaurentUFD

theorem solution (R : Type u) [CommRing R] [IsDomain R] [UniqueFactorizationMonoid R] :
    UniqueFactorizationMonoid R[T;T⁻¹] :=
  LaurentUFD.laurentPolynomial R

end S_LaurentPolynomial_uniqueFactorizationMonoid
end P2MW

-- merged from Theorems/Thm_LaurentPolynomial_uniqueFactorizationMonoid.lean
section
set_option autoImplicit false

open LaurentPolynomial

universe u

theorem LaurentPolynomial.uniqueFactorizationMonoid
    (R : Type u) [CommRing R] [IsDomain R] [UniqueFactorizationMonoid R] :
    UniqueFactorizationMonoid R[T;T⁻¹] := by p2m_exact_reverting @_root_.P2MW.S_LaurentPolynomial_uniqueFactorizationMonoid.solution

end
