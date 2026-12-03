import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_exists_commute_mul_eq_orderOf_coprime_pow_prime_pow_eq_one

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false

p2m_open "CategoryTheory CategoryTheory.MonoidalCategory Module"
open scoped Classical

namespace ArtIndPPart

lemma zpow_mul_zpow_eq_self {G : Type} [Group G] (g : G) (x y m q : ℤ)
    (hxy : x * m + y * q = 1) : g ^ (y * q) * g ^ (x * m) = g := by
  rw [← zpow_add, show y * q + x * m = 1 by linarith, zpow_one]

lemma zpow_mul_orderOf_mul (G : Type) [Group G] (g : G) (c : ℤ) :
    g ^ (c * (orderOf g : ℤ)) = 1 := by
  rw [mul_comm, zpow_mul, zpow_natCast, pow_orderOf_eq_one, one_zpow]

end ArtIndPPart

open ArtIndPPart in
theorem solution
    (p : ℕ) [Fact p.Prime] {G : Type} [Group G] [Finite G] (g : G) :
    ∃ g' u : G, g' * u = g ∧ Commute g' u ∧ (orderOf g').Coprime p ∧ (∃ a : ℕ, u ^ p ^ a = 1) ∧
      g' ∈ Subgroup.zpowers g ∧ u ∈ Subgroup.zpowers g := by
  have hp : p.Prime := Fact.out
  have hn0 : orderOf g ≠ 0 := (orderOf_pos g).ne'

  have hqm : p ^ (orderOf g).factorization p * (orderOf g / p ^ (orderOf g).factorization p)
      = orderOf g := Nat.ordProj_mul_ordCompl_eq_self (orderOf g) p
  have hcop : (orderOf g / p ^ (orderOf g).factorization p).Coprime p :=
    (Nat.coprime_ordCompl hp hn0).symm
  set a : ℕ := (orderOf g).factorization p with ha
  set q : ℕ := p ^ a with hq
  set m : ℕ := orderOf g / q with hm
  have hmq : m.Coprime q := hcop.pow_right a
  obtain ⟨x, y, hxy⟩ := Nat.isCoprime_iff_coprime.mpr hmq
  have hqmZ : (q : ℤ) * (m : ℤ) = (orderOf g : ℤ) := by exact_mod_cast hqm
  refine ⟨g ^ (y * q), g ^ (x * m), zpow_mul_zpow_eq_self g x y m q hxy,
    Commute.zpow_zpow_self g _ _, ?_, ⟨a, ?_⟩,
    Subgroup.mem_zpowers_iff.mpr ⟨_, rfl⟩, Subgroup.mem_zpowers_iff.mpr ⟨_, rfl⟩⟩
  ·
    have h1 : (g ^ ((y : ℤ) * q)) ^ m = 1 := by
      rw [← zpow_natCast, ← zpow_mul, mul_assoc, hqmZ]
      exact zpow_mul_orderOf_mul G g y
    exact Nat.Coprime.coprime_dvd_left (orderOf_dvd_of_pow_eq_one h1) hcop
  ·
    show (g ^ ((x : ℤ) * m)) ^ q = 1
    rw [← zpow_natCast, ← zpow_mul, mul_assoc, mul_comm (m : ℤ), hqmZ]
    exact zpow_mul_orderOf_mul G g x

end S_exists_commute_mul_eq_orderOf_coprime_pow_prime_pow_eq_one
end P2MW

-- merged from Theorems/Thm_exists_commute_mul_eq_orderOf_coprime_pow_prime_pow_eq_one.lean
section
set_option autoImplicit false

open CategoryTheory MonoidalCategory Module
open scoped Classical

theorem exists_commute_mul_eq_orderOf_coprime_pow_prime_pow_eq_one
    (p : ℕ) [Fact p.Prime] {G : Type} [Group G] [Finite G] (g : G) :
    ∃ g' u : G, g' * u = g ∧ Commute g' u ∧ (orderOf g').Coprime p ∧ (∃ a : ℕ, u ^ p ^ a = 1) ∧
      g' ∈ Subgroup.zpowers g ∧ u ∈ Subgroup.zpowers g := by p2m_exact_reverting @_root_.P2MW.S_exists_commute_mul_eq_orderOf_coprime_pow_prime_pow_eq_one.solution

end
