import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.InnerProductSpace.Affine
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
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

namespace P2MW.S_AddSubgroup_closure_range_divisible_of_prime_tower

set_option autoImplicit false

namespace RekeyTower

section Tower

variable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]

theorem tower_exists_smul_eq (p : ℕ) (f : ℕ → M) (htrans : ∀ n, p • f (n + 1) = f n)
    {z : M} (hz : z ∈ AddSubgroup.closure (Set.range f)) :
    ∃ z' ∈ AddSubgroup.closure (Set.range f), p • z' = z := by
  refine AddSubgroup.closure_induction (p := fun z _ =>
      ∃ z' ∈ AddSubgroup.closure (Set.range f), p • z' = z) ?_ ?_ ?_ ?_ hz
  · rintro _ ⟨n, rfl⟩
    exact ⟨f (n + 1), AddSubgroup.subset_closure ⟨n + 1, rfl⟩, htrans n⟩
  · exact ⟨0, AddSubgroup.zero_mem _, smul_zero _⟩
  · rintro x y - - ⟨x', hx', rfl⟩ ⟨y', hy', rfl⟩
    exact ⟨x' + y', AddSubgroup.add_mem _ hx' hy', smul_add _ _ _⟩
  · rintro x - ⟨x', hx', rfl⟩
    exact ⟨-x', AddSubgroup.neg_mem _ hx', smul_neg _ _⟩

theorem tower_exists_pow_smul_eq (p : ℕ) (f : ℕ → M) (htrans : ∀ n, p • f (n + 1) = f n)
    (a : ℕ) {z : M} (hz : z ∈ AddSubgroup.closure (Set.range f)) :
    ∃ z' ∈ AddSubgroup.closure (Set.range f), p ^ a • z' = z := by
  induction a generalizing z with
  | zero => exact ⟨z, hz, by rw [pow_zero, one_smul]⟩
  | succ a ih =>
      obtain ⟨w, hw, rfl⟩ := tower_exists_smul_eq p f htrans hz
      obtain ⟨w', hw', rfl⟩ := ih hw
      exact ⟨w', hw', by rw [pow_succ', mul_smul]⟩

theorem tower_exists_pow_smul_eq_zero (p : ℕ) (f : ℕ → M) (htors : ∀ n, p ^ n • f n = 0)
    {z : M} (hz : z ∈ AddSubgroup.closure (Set.range f)) : ∃ K : ℕ, p ^ K • z = 0 := by
  refine AddSubgroup.closure_induction (p := fun z _ => ∃ K : ℕ, p ^ K • z = 0) ?_ ?_ ?_ ?_ hz
  · rintro _ ⟨n, rfl⟩
    exact ⟨n, htors n⟩
  · exact ⟨0, smul_zero _⟩
  · rintro x y - - ⟨K, hK⟩ ⟨K', hK'⟩
    refine ⟨K + K', ?_⟩
    have hx : p ^ (K + K') • x = 0 := by rw [pow_add, mul_comm, mul_smul, hK, smul_zero]
    have hy : p ^ (K + K') • y = 0 := by rw [pow_add, mul_smul, hK', smul_zero]
    rw [smul_add, hx, hy, add_zero]
  · rintro x - ⟨K, hK⟩
    exact ⟨K, by rw [smul_neg, hK, neg_zero]⟩

theorem tower_smul_eq_zero (f : ℕ → M) (I : Set R) (hkill : ∀ t ∈ I, ∀ n, t • f n = 0)
    {t : R} (ht : t ∈ I) {z : M} (hz : z ∈ AddSubgroup.closure (Set.range f)) : t • z = 0 := by
  refine AddSubgroup.closure_induction (p := fun z _ => t • z = 0) ?_ ?_ ?_ ?_ hz
  · rintro _ ⟨n, rfl⟩
    exact hkill t ht n
  · exact smul_zero t
  · rintro x y - - hx hy
    rw [smul_add, hx, hy, add_zero]
  · rintro x - hx
    rw [smul_neg, hx, neg_zero]

theorem tower_divisible (p : ℕ) (hp : p.Prime) (f : ℕ → M)
    (htrans : ∀ n, p • f (n + 1) = f n) (htors : ∀ n, p ^ n • f n = 0)
    {z : M} (hz : z ∈ AddSubgroup.closure (Set.range f)) (k : ℕ) (hk : 0 < k) :
    ∃ z' ∈ AddSubgroup.closure (Set.range f), k • z' = z := by

  obtain ⟨a, u, hpu, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd hk.ne' p hp.one_lt.ne'

  obtain ⟨w, hw, rfl⟩ := tower_exists_pow_smul_eq p f htrans a hz

  obtain ⟨K, hK⟩ := tower_exists_pow_smul_eq_zero p f htors hw
  have hcop : Nat.Coprime u (p ^ K) := (hp.coprime_iff_not_dvd.mpr hpu).symm.pow_right K
  by_cases hK0 : p ^ K = 1
  ·
    have hw0 : w = 0 := by rw [← one_smul ℕ w, ← hK0]; exact hK
    refine ⟨0, AddSubgroup.zero_mem _, ?_⟩
    rw [hw0, smul_zero, smul_zero]
  · have h1K : 1 < p ^ K :=
      lt_of_le_of_ne (Nat.one_le_iff_ne_zero.mpr (pow_ne_zero K hp.ne_zero)) (Ne.symm hK0)
    obtain ⟨v, -, hv⟩ := Nat.exists_mul_mod_eq_one_of_coprime hcop h1K
    refine ⟨v • w, AddSubgroup.nsmul_mem _ hw v, ?_⟩

    have huv : (u * v) • w = w := by
      conv_rhs => rw [← one_smul ℕ w]
      rw [← Nat.div_add_mod' (u * v) (p ^ K), hv, add_smul, mul_smul, hK, smul_zero, zero_add]
    rw [mul_smul, ← mul_smul u v w, huv]

theorem tower_closure_spec (p : ℕ) (hp : p.Prime) (f : ℕ → M)
    (htrans : ∀ n, p • f (n + 1) = f n) (htors : ∀ n, p ^ n • f n = 0)
    (I : Set R) (hkill : ∀ t ∈ I, ∀ n, t • f n = 0) (hne : ∃ n, f n ≠ 0) :
    AddSubgroup.closure (Set.range f) ≠ ⊥ ∧
      (∀ z ∈ AddSubgroup.closure (Set.range f), ∀ k : ℕ, 0 < k →
        ∃ z' ∈ AddSubgroup.closure (Set.range f), k • z' = z) ∧
      (∀ t ∈ I, ∀ z ∈ AddSubgroup.closure (Set.range f), t • z = 0) := by
  refine ⟨?_, fun z hz k hk => tower_divisible p hp f htrans htors hz k hk,
    fun t ht z hz => tower_smul_eq_zero f I hkill ht hz⟩
  obtain ⟨n, hn⟩ := hne
  intro h
  apply hn
  have : f n ∈ AddSubgroup.closure (Set.range f) := AddSubgroup.subset_closure ⟨n, rfl⟩
  rw [h] at this
  exact (AddSubgroup.mem_bot).mp this

end Tower

end RekeyTower

theorem solution
    {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (p : ℕ) (hp : p.Prime) (f : ℕ → M)
    (htrans : ∀ n, p • f (n + 1) = f n) (htors : ∀ n, p ^ n • f n = 0)
    (I : Set R) (hkill : ∀ t ∈ I, ∀ n, t • f n = 0) (hne : ∃ n, f n ≠ 0) :
    AddSubgroup.closure (Set.range f) ≠ ⊥ ∧
      (∀ z ∈ AddSubgroup.closure (Set.range f), ∀ k : ℕ, 0 < k →
        ∃ z' ∈ AddSubgroup.closure (Set.range f), k • z' = z) ∧
      (∀ t ∈ I, ∀ z ∈ AddSubgroup.closure (Set.range f), t • z = 0) :=
  RekeyTower.tower_closure_spec p hp f htrans htors I hkill hne

end S_AddSubgroup_closure_range_divisible_of_prime_tower
end P2MW

-- merged from Theorems/Thm_AddSubgroup_closure_range_divisible_of_prime_tower.lean
section
set_option autoImplicit false

theorem AddSubgroup.closure_range_divisible_of_prime_tower
    {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (p : ℕ) (hp : p.Prime) (f : ℕ → M)
    (htrans : ∀ n, p • f (n + 1) = f n) (htors : ∀ n, p ^ n • f n = 0)
    (I : Set R) (hkill : ∀ t ∈ I, ∀ n, t • f n = 0) (hne : ∃ n, f n ≠ 0) :
    AddSubgroup.closure (Set.range f) ≠ ⊥ ∧
      (∀ z ∈ AddSubgroup.closure (Set.range f), ∀ k : ℕ, 0 < k →
        ∃ z' ∈ AddSubgroup.closure (Set.range f), k • z' = z) ∧
      (∀ t ∈ I, ∀ z ∈ AddSubgroup.closure (Set.range f), t • z = 0) := by p2m_exact_reverting @_root_.P2MW.S_AddSubgroup_closure_range_divisible_of_prime_tower.solution

end
