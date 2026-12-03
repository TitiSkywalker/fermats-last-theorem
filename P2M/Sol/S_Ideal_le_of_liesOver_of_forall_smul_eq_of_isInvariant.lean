import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_le_of_liesOver_of_forall_smul_eq_of_isInvariant

set_option autoImplicit false

open scoped Pointwise

theorem solution
    {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [SMulCommClass G A B] [Algebra.IsInvariant A B G]
    (𝔭₀ 𝔭₁ : Ideal B) [𝔭₀.IsPrime] [𝔭₁.IsPrime]
    (h₀ : ∀ g : G, g • 𝔭₀ = 𝔭₀) (h₁ : ∀ g : G, g • 𝔭₁ = 𝔭₁)
    (y : Ideal A) [y.IsPrime] (hy₀ : 𝔭₀.under A ≤ y) (hy₁ : 𝔭₁.under A ≤ y)
    (Q : Ideal B) [Q.IsPrime] (hQ : Q.under A = y) :
    𝔭₀ ≤ Q ∧ 𝔭₁ ≤ Q := by
  haveI : Algebra.IsIntegral A B := Algebra.IsInvariant.isIntegral A B G

  have key : ∀ (𝔭 : Ideal B) [𝔭.IsPrime], (∀ g : G, g • 𝔭 = 𝔭) → 𝔭.under A ≤ y → 𝔭 ≤ Q := by
    intro 𝔭 _ hstab hle
    obtain ⟨Q', hQ'𝔭, hQ'prime, hQ'y⟩ := Ideal.exists_ideal_over_prime_of_isIntegral y 𝔭 hle
    haveI := hQ'prime

    obtain ⟨g, hg⟩ := Algebra.IsInvariant.exists_smul_of_under_eq A B G Q' Q (by rw [Ideal.under_def, Ideal.under_def, hQ'y, ← hQ, Ideal.under_def])
    rw [hg, ← hstab g]
    exact Ideal.pointwise_smul_le_pointwise_smul_iff.mpr hQ'𝔭
  exact ⟨key 𝔭₀ h₀ hy₀, key 𝔭₁ h₁ hy₁⟩

end S_Ideal_le_of_liesOver_of_forall_smul_eq_of_isInvariant
end P2MW

-- merged from Theorems/Thm_Ideal_le_of_liesOver_of_forall_smul_eq_of_isInvariant.lean
section
set_option autoImplicit false

open scoped Pointwise

theorem Ideal.le_of_liesOver_of_forall_smul_eq_of_isInvariant
    {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [SMulCommClass G A B] [Algebra.IsInvariant A B G]
    (𝔭₀ 𝔭₁ : Ideal B) [𝔭₀.IsPrime] [𝔭₁.IsPrime]
    (h₀ : ∀ g : G, g • 𝔭₀ = 𝔭₀) (h₁ : ∀ g : G, g • 𝔭₁ = 𝔭₁)
    (y : Ideal A) [y.IsPrime] (hy₀ : 𝔭₀.under A ≤ y) (hy₁ : 𝔭₁.under A ≤ y)
    (Q : Ideal B) [Q.IsPrime] (hQ : Q.under A = y) :
    𝔭₀ ≤ Q ∧ 𝔭₁ ≤ Q := by p2m_exact_reverting @_root_.P2MW.S_Ideal_le_of_liesOver_of_forall_smul_eq_of_isInvariant.solution

end
