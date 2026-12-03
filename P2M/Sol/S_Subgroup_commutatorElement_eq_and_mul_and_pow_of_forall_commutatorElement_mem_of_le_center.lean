import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Extension
import Mathlib.Algebra.Lie.Prod
import Mathlib.Algebra.MvPolynomial.Funext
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
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subgroup_commutatorElement_eq_and_mul_and_pow_of_forall_commutatorElement_mem_of_le_center

set_option autoImplicit false

open scoped commutatorElement

theorem solution
    {G : Type*} [Group G] (Z : Subgroup G) (hZ : Z ≤ Subgroup.center G)
    (hcomm : ∀ g h : G, ⁅g, h⁆ ∈ Z) :
    (∀ g g' h h' : G, g⁻¹ * g' ∈ Z → h⁻¹ * h' ∈ Z → ⁅g, h⁆ = ⁅g', h'⁆) ∧
    (∀ g g' h : G, ⁅g * g', h⁆ = ⁅g, h⁆ * ⁅g', h⁆) ∧
    (∀ g h h' : G, ⁅g, h * h'⁆ = ⁅g, h⁆ * ⁅g, h'⁆) ∧
    (∀ g h : G, ⁅g, h⁆ * ⁅h, g⁆ = 1) ∧
    (∀ g : G, ⁅g, g⁆ = 1) ∧
    (∀ (g h : G) (n : ℕ), ⁅g ^ n, h⁆ = ⁅g, h⁆ ^ n ∧ ⁅g, h ^ n⁆ = ⁅g, h⁆ ^ n) := by

  have hcen : ∀ z ∈ Z, ∀ a : G, a * z = z * a := fun z hz a => (Subgroup.mem_center_iff.1 (hZ hz) a)
  have hconj : ∀ z ∈ Z, ∀ a : G, a * z * a⁻¹ = z := fun z hz a => by
    rw [hcen z hz a, mul_inv_cancel_right]

  have hL : ∀ g g' h : G, ⁅g * g', h⁆ = ⁅g, h⁆ * ⁅g', h⁆ := fun g g' h => by
    rw [commutatorElement_mul_left_eq_conj_mul, hconj _ (hcomm g' h) g, ← hcen _ (hcomm g' h)]
  have hR : ∀ g h h' : G, ⁅g, h * h'⁆ = ⁅g, h⁆ * ⁅g, h'⁆ := fun g h h' => by
    rw [commutatorElement_mul_right_eq_mul_conj, mul_assoc, mul_assoc, ← mul_assoc h, hconj _ (hcomm g h') h]

  have hz1 : ∀ z ∈ Z, ∀ h : G, ⁅z, h⁆ = 1 := fun z hz h =>
    commutatorElement_eq_one_iff_mul_comm.2 (hcen z hz h).symm
  have hz2 : ∀ z ∈ Z, ∀ g : G, ⁅g, z⁆ = 1 := fun z hz g =>
    commutatorElement_eq_one_iff_mul_comm.2 (hcen z hz g)
  refine ⟨?_, hL, hR, ?_, fun g => commutatorElement_self g, ?_⟩
  · intro g g' h h' hg hh
    have eg : g' = g * (g⁻¹ * g') := by group
    have eh : h' = h * (h⁻¹ * h') := by group
    rw [eg, eh, hL, hz1 _ hg, mul_one, hR, hz2 _ hh, mul_one]
  · intro g h
    rw [← commutatorElement_inv h g, inv_mul_cancel]
  · intro g h n
    constructor
    · induction n with
      | zero => simp
      | succ n ih => rw [pow_succ, hL, ih, pow_succ]
    · induction n with
      | zero => simp
      | succ n ih => rw [pow_succ, hR, ih, pow_succ]

end S_Subgroup_commutatorElement_eq_and_mul_and_pow_of_forall_commutatorElement_mem_of_le_center
end P2MW

-- merged from Theorems/Thm_Subgroup_commutatorElement_eq_and_mul_and_pow_of_forall_commutatorElement_mem_of_le_center.lean
section
set_option autoImplicit false

open scoped commutatorElement

theorem Subgroup.commutatorElement_eq_and_mul_and_pow_of_forall_commutatorElement_mem_of_le_center
    {G : Type*} [Group G] (Z : Subgroup G) (hZ : Z ≤ Subgroup.center G)
    (hcomm : ∀ g h : G, ⁅g, h⁆ ∈ Z) :
    (∀ g g' h h' : G, g⁻¹ * g' ∈ Z → h⁻¹ * h' ∈ Z → ⁅g, h⁆ = ⁅g', h'⁆) ∧
    (∀ g g' h : G, ⁅g * g', h⁆ = ⁅g, h⁆ * ⁅g', h⁆) ∧
    (∀ g h h' : G, ⁅g, h * h'⁆ = ⁅g, h⁆ * ⁅g, h'⁆) ∧
    (∀ g h : G, ⁅g, h⁆ * ⁅h, g⁆ = 1) ∧
    (∀ g : G, ⁅g, g⁆ = 1) ∧
    (∀ (g h : G) (n : ℕ), ⁅g ^ n, h⁆ = ⁅g, h⁆ ^ n ∧ ⁅g, h ^ n⁆ = ⁅g, h⁆ ^ n) := by p2m_exact_reverting @_root_.P2MW.S_Subgroup_commutatorElement_eq_and_mul_and_pow_of_forall_commutatorElement_mem_of_le_center.solution

end
