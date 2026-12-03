import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_RingHom_surjective_of_isAdicComplete_of_le_map_sup_sq

set_option autoImplicit false

universe u

open IsLocalRing

theorem solution
    {P R : Type u} [CommRing P] [CommRing R] (J : Ideal P) [IsAdicComplete J P] (I : Ideal R) [IsHausdorff I R]
    (φ : P →+* R) (hJ : Ideal.map φ J ≤ I)
    (h0 : ∀ r : R, ∃ p : P, r - φ p ∈ I)
    (h1 : I ≤ Ideal.map φ J ⊔ I ^ 2) :
    Function.Surjective φ := by
  classical

  have hJn : ∀ n : ℕ, Ideal.map φ (J ^ n) ≤ I ^ n := fun n => by
    rw [Ideal.map_pow]; exact Ideal.pow_right_mono hJ n

  have hA : ∀ (n : ℕ) (y : R), y ∈ Ideal.map φ (J ^ n) → ∃ j ∈ J ^ n, y - φ j ∈ I ^ (n + 1) := by
    intro n y hy
    replace hy : y ∈ Submodule.span R (⇑φ '' ↑(J ^ n)) := hy
    induction hy using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨j, hj, rfl⟩ := hx
      exact ⟨j, hj, by simp⟩
    | zero => exact ⟨0, Submodule.zero_mem _, by simp⟩
    | add x y _ _ hx hy =>
      obtain ⟨j₁, hj₁, h₁⟩ := hx
      obtain ⟨j₂, hj₂, h₂⟩ := hy
      refine ⟨j₁ + j₂, add_mem hj₁ hj₂, ?_⟩
      have : x + y - φ (j₁ + j₂) = (x - φ j₁) + (y - φ j₂) := by rw [map_add]; ring
      rw [this]; exact add_mem h₁ h₂
    | smul a x _ hx =>
      obtain ⟨j, hj, h⟩ := hx
      obtain ⟨p, hp⟩ := h0 a
      refine ⟨p * j, Ideal.mul_mem_left _ _ hj, ?_⟩
      have : a • x - φ (p * j) = a * (x - φ j) + (a - φ p) * φ j := by
        rw [smul_eq_mul, map_mul]; ring
      rw [this]
      refine add_mem (Ideal.mul_mem_left _ _ h) ?_
      rw [pow_succ']
      exact Ideal.mul_mem_mul hp (hJn n (Ideal.mem_map_of_mem φ hj))

  have hA1 : ∀ a ∈ I, ∃ j ∈ J, a - φ j ∈ I ^ 2 := by
    intro a ha
    obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.mp (h1 ha)
    obtain ⟨j, hj, h⟩ := hA 1 y (by simpa using hy)
    refine ⟨j, by simpa using hj, ?_⟩
    have : y + z - φ j = (y - φ j) + z := by ring
    rw [this]; exact add_mem (by simpa using h) hz

  have hB : ∀ (n : ℕ) (x : R), x ∈ I ^ n → ∃ j ∈ J ^ n, x - φ j ∈ I ^ (n + 1) := by
    intro n
    induction n with
    | zero =>
      intro x _
      obtain ⟨p, hp⟩ := h0 x
      exact ⟨p, by simp, by simpa using hp⟩
    | succ n ih =>
      intro x hx
      rw [pow_succ'] at hx
      induction hx using Submodule.mul_induction_on' with
      | mem_mul_mem a ha x hx =>
        obtain ⟨j₁, hj₁, h₁⟩ := hA1 a ha
        obtain ⟨j, hj, h⟩ := ih x hx
        refine ⟨j₁ * j, ?_, ?_⟩
        · rw [pow_succ']; exact Ideal.mul_mem_mul hj₁ hj
        have : a * x - φ (j₁ * j) = a * (x - φ j) + (a - φ j₁) * φ j := by rw [map_mul]; ring
        rw [this]
        refine add_mem ?_ ?_
        · rw [pow_succ']; exact Ideal.mul_mem_mul ha h
        · rw [show n + 1 + 1 = 2 + n by ring, pow_add]
          exact Ideal.mul_mem_mul h₁ (hJn n (Ideal.mem_map_of_mem φ hj))
      | add x _ y _ hx hy =>
        obtain ⟨j₁, hj₁, h₁⟩ := hx
        obtain ⟨j₂, hj₂, h₂⟩ := hy
        refine ⟨j₁ + j₂, add_mem hj₁ hj₂, ?_⟩
        have : x + y - φ (j₁ + j₂) = (x - φ j₁) + (y - φ j₂) := by rw [map_add]; ring
        rw [this]; exact add_mem h₁ h₂

  have eP : ∀ n : ℕ, (J ^ n • ⊤ : Submodule P P) = J ^ n := fun n => by
    rw [smul_eq_mul, Ideal.mul_top]
  have eR : ∀ n : ℕ, (I ^ n • ⊤ : Submodule R R) = I ^ n := fun n => by
    rw [smul_eq_mul, Ideal.mul_top]

  intro r
  have hnext : ∀ (n : ℕ) (p : P), r - φ p ∈ I ^ (n + 1) →
      ∃ p' : P, p' - p ∈ J ^ (n + 1) ∧ r - φ p' ∈ I ^ (n + 1 + 1) := by
    intro n p hp
    obtain ⟨j, hj, h⟩ := hB (n + 1) _ hp
    refine ⟨p + j, by simpa using hj, ?_⟩
    have : r - φ (p + j) = r - φ p - φ j := by rw [map_add]; ring
    rwa [this]
  choose nxt hnxt using hnext
  obtain ⟨p₀, hp₀⟩ := h0 r
  let q : (n : ℕ) → {p : P // r - φ p ∈ I ^ (n + 1)} := fun n =>
    Nat.rec (motive := fun n => {p : P // r - φ p ∈ I ^ (n + 1)}) ⟨p₀, by simpa using hp₀⟩
      (fun n qn => ⟨nxt n qn.1 qn.2, (hnxt n qn.1 qn.2).2⟩) n
  have hq_succ : ∀ n, (q (n + 1)).1 - (q n).1 ∈ J ^ (n + 1) := fun n => (hnxt n (q n).1 (q n).2).1
  let f : ℕ → P := fun n => (q n).1
  have hf_succ : ∀ n, f n ≡ f (n + 1) [SMOD (J ^ (n + 1) • ⊤ : Submodule P P)] := fun n => by
    rw [SModEq.sub_mem, eP, ← neg_mem_iff, neg_sub]; exact hq_succ n
  have hf : ∀ {m n : ℕ}, m ≤ n → f m ≡ f n [SMOD (J ^ m • ⊤ : Submodule P P)] := by
    intro m n hmn
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hmn
    induction k with
    | zero => exact SModEq.rfl
    | succ k ih =>
      refine (ih (Nat.le_add_right m k)).trans ?_
      rw [← add_assoc]
      exact (hf_succ (m + k)).mono
        (Submodule.smul_mono_left (Ideal.pow_le_pow_right (by omega)))
  obtain ⟨L, hL⟩ := (IsAdicComplete.toIsPrecomplete (I := J) (M := P)).prec hf
  refine ⟨L, ?_⟩
  rw [← sub_eq_zero]
  refine (‹IsHausdorff I R›).haus _ fun n => ?_
  rw [SModEq.zero, eR]
  have h₁ : f n - L ∈ J ^ n := by rw [← eP, ← SModEq.sub_mem]; exact hL n
  have h₂ : r - φ (f n) ∈ I ^ n := Ideal.pow_le_pow_right (Nat.le_succ n) (q n).2
  have : φ L - r = -(φ (f n - L) + (r - φ (f n))) := by rw [map_sub]; ring
  rw [this]
  exact neg_mem (add_mem (hJn n (Ideal.mem_map_of_mem φ h₁)) h₂)

end S_RingHom_surjective_of_isAdicComplete_of_le_map_sup_sq
end P2MW

-- merged from Theorems/Thm_RingHom_surjective_of_isAdicComplete_of_le_map_sup_sq.lean
section
set_option autoImplicit false

universe u

open IsLocalRing

theorem RingHom.surjective_of_isAdicComplete_of_le_map_sup_sq
    {P R : Type u} [CommRing P] [CommRing R] (J : Ideal P) [IsAdicComplete J P] (I : Ideal R) [IsHausdorff I R]
    (φ : P →+* R) (hJ : Ideal.map φ J ≤ I)
    (h0 : ∀ r : R, ∃ p : P, r - φ p ∈ I)
    (h1 : I ≤ Ideal.map φ J ⊔ I ^ 2) :
    Function.Surjective φ := by p2m_exact_reverting @_root_.P2MW.S_RingHom_surjective_of_isAdicComplete_of_le_map_sup_sq.solution

end
