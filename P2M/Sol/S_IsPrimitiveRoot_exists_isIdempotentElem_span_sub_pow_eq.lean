import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.RingTheory.Radical.Basic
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

namespace P2MW.S_IsPrimitiveRoot_exists_isIdempotentElem_span_sub_pow_eq

set_option autoImplicit false
universe u

open Finset in
theorem solution
    {R : Type u} [CommRing R] {ℓ : ℕ} (hℓ : 1 < ℓ) (ω : R) (hω : IsPrimitiveRoot ω ℓ)
    (hunit : IsUnit ((ℓ : ℕ) : R)) (hdiff : ∀ i j : ℕ, i < ℓ → j < ℓ → i ≠ j → IsUnit (ω ^ i - ω ^ j))
    (b : R) (hb : b ^ ℓ = 1) (k : ℕ) :
    ∃ e : R, IsIdempotentElem e ∧ Ideal.span {b - ω ^ k} = Ideal.span {e} := by
  classical
  have hℓ0 : ℓ ≠ 0 := by omega
  obtain ⟨u, hu⟩ := hunit

  have hω1 : ω ^ ℓ = 1 := hω.pow_eq_one
  have hωu : IsUnit ω := IsUnit.of_pow_eq_one hω1 hℓ0
  set w : Rˣ := hωu.unit ^ k with hw
  have hwval : (w : R) = ω ^ k := by rw [hw, Units.val_pow_eq_pow_val, IsUnit.unit_spec]
  set c : R := b * ((w⁻¹ : Rˣ) : R) with hc
  have hbc : b - ω ^ k = (w : R) * (c - 1) := by
    rw [hc, mul_sub, mul_one, ← mul_assoc, mul_comm (w : R) b, mul_assoc, Units.mul_inv, mul_one, hwval]
  have hcℓ : c ^ ℓ = 1 := by
    have hwℓ : w ^ ℓ = 1 := by
      apply Units.ext
      rw [Units.val_pow_eq_pow_val, hwval, ← pow_mul, mul_comm, pow_mul, hω1, one_pow, Units.val_one]
    rw [hc, mul_pow, hb, one_mul, ← Units.val_pow_eq_pow_val, inv_pow, hwℓ, inv_one, Units.val_one]
  have hspan : Ideal.span {b - ω ^ k} = Ideal.span {c - 1} := by
    rw [hbc]; exact Ideal.span_singleton_mul_left_unit w.isUnit (c - 1)
  rw [hspan]

  set g : R := ∑ i ∈ range ℓ, c ^ i with hg
  have hcg : c * g = g := by
    have := mul_geom_sum c ℓ
    rw [hcℓ, sub_self, sub_mul, one_mul, sub_eq_zero] at this
    rw [hg]; exact this
  have hcig : ∀ i : ℕ, c ^ i * g = g := by
    intro i; induction i with
    | zero => rw [pow_zero, one_mul]
    | succ n ih => rw [pow_succ, mul_assoc, hcg, ih]
  have hgg : g * g = (ℓ : R) * g := by
    conv_lhs => rw [hg, Finset.sum_mul]
    rw [Finset.sum_congr rfl fun i _ => hcig i, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  set s : R := ((u⁻¹ : Rˣ) : R) * g with hs
  have huinv : ((u⁻¹ : Rˣ) : R) * (ℓ : R) = 1 := by rw [← hu, Units.inv_mul]
  have hsidem : IsIdempotentElem s := by
    show s * s = s
    rw [hs, mul_mul_mul_comm, hgg]
    calc ((u⁻¹ : Rˣ) : R) * ((u⁻¹ : Rˣ) : R) * ((ℓ : R) * g)
        = ((u⁻¹ : Rˣ) : R) * ((((u⁻¹ : Rˣ) : R) * (ℓ : R)) * g) := by ring
      _ = ((u⁻¹ : Rˣ) : R) * g := by rw [huinv, one_mul]
  have hcs : (c - 1) * s = 0 := by
    rw [hs, sub_mul, one_mul, mul_left_comm, hcg, sub_self]

  refine ⟨1 - s, hsidem.one_sub, ?_⟩
  apply le_antisymm
  ·
    rw [Ideal.span_singleton_le_span_singleton]
    exact ⟨c - 1, by rw [mul_comm, mul_sub, mul_one, hcs, sub_zero]⟩
  ·
    rw [Ideal.span_singleton_le_span_singleton]
    have h1s : 1 - s = ((u⁻¹ : Rˣ) : R) * ∑ i ∈ range ℓ, (1 - c ^ i) := by
      rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one, mul_sub, huinv, ← hg, ← hs]
    rw [h1s]
    apply Dvd.dvd.mul_left
    apply Finset.dvd_sum
    intro i _
    have : 1 - c ^ i = (c - 1) * (-(∑ j ∈ range i, c ^ j)) := by
      rw [mul_neg, mul_geom_sum, neg_sub]
    exact ⟨_, this⟩

end S_IsPrimitiveRoot_exists_isIdempotentElem_span_sub_pow_eq
end P2MW

-- merged from Theorems/Thm_IsPrimitiveRoot_exists_isIdempotentElem_span_sub_pow_eq.lean
section
set_option autoImplicit false
universe u

theorem IsPrimitiveRoot.exists_isIdempotentElem_span_sub_pow_eq
    {R : Type u} [CommRing R] {ℓ : ℕ} (hℓ : 1 < ℓ) (ω : R) (hω : IsPrimitiveRoot ω ℓ)
    (hunit : IsUnit ((ℓ : ℕ) : R)) (hdiff : ∀ i j : ℕ, i < ℓ → j < ℓ → i ≠ j → IsUnit (ω ^ i - ω ^ j))
    (b : R) (hb : b ^ ℓ = 1) (k : ℕ) :
    ∃ e : R, IsIdempotentElem e ∧ Ideal.span {b - ω ^ k} = Ideal.span {e} := by p2m_exact_reverting @_root_.P2MW.S_IsPrimitiveRoot_exists_isIdempotentElem_span_sub_pow_eq.solution

end
