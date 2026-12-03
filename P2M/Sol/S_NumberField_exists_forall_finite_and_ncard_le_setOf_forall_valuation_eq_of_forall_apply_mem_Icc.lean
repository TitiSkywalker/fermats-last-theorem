import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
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

namespace P2MW.S_NumberField_exists_forall_finite_and_ncard_le_setOf_forall_valuation_eq_of_forall_apply_mem_Icc

set_option autoImplicit false

open NumberField IsDedekindDomain

theorem solution
    (K : Type*) [Field K] [NumberField K] (c₁ c₂ : ℝ) (hc₁ : 0 < c₁) :
    ∃ C : ℕ, ∀ e : HeightOneSpectrum (𝓞 K) → WithZero (Multiplicative ℤ),
      {x : K | (∀ v : HeightOneSpectrum (𝓞 K), v.valuation K x = e v) ∧
          ∀ w : InfinitePlace K, w x ∈ Set.Icc c₁ c₂}.Finite ∧
      {x : K | (∀ v : HeightOneSpectrum (𝓞 K), v.valuation K x = e v) ∧
          ∀ w : InfinitePlace K, w x ∈ Set.Icc c₁ c₂}.ncard ≤ C := by
  classical

  set F : Set K := {y : K | IsIntegral ℤ y ∧ ∀ φ : K →+* ℂ, ‖φ y‖ ≤ c₂ / c₁} with hF
  have hFfin : F.Finite := NumberField.Embeddings.finite_of_norm_le K ℂ (c₂ / c₁)
  refine ⟨F.ncard, fun e => ?_⟩
  set A : Set K := {x : K | (∀ v : HeightOneSpectrum (𝓞 K), v.valuation K x = e v) ∧
      ∀ w : InfinitePlace K, w x ∈ Set.Icc c₁ c₂} with hA
  by_cases hne : A = ∅
  · rw [hne]; simp
  obtain ⟨x₀, hx₀⟩ := Set.nonempty_iff_ne_empty.mpr hne

  have hx₀0 : x₀ ≠ 0 := by
    intro h
    obtain ⟨w⟩ := (inferInstance : Nonempty (InfinitePlace K))
    have := (hx₀.2 w).1
    rw [h, map_zero] at this
    linarith

  have hmaps : ∀ x ∈ A, x / x₀ ∈ F := by
    intro x hx
    refine ⟨?_, fun φ => ?_⟩
    ·
      have hle : ∀ v : HeightOneSpectrum (𝓞 K), v.valuation K (x / x₀) ≤ 1 := by
        intro v
        have h0 : v.valuation K x₀ ≠ 0 := by
          rw [Ne, Valuation.zero_iff]; exact hx₀0
        rw [map_div₀, hx.1 v, hx₀.1 v] at *
        rw [div_self h0]
      obtain ⟨y, hy⟩ := HeightOneSpectrum.mem_integers_of_valuation_le_one K (x / x₀) hle
      rw [← hy]
      exact RingOfIntegers.isIntegral_coe y
    ·
      have h1 := hx.2 (InfinitePlace.mk φ)
      have h2 := hx₀.2 (InfinitePlace.mk φ)
      rw [InfinitePlace.apply] at h1 h2
      rw [map_div₀, norm_div]
      have hpos : 0 < ‖φ x₀‖ := lt_of_lt_of_le hc₁ h2.1
      rw [div_le_div_iff₀ hpos hc₁]
      calc ‖φ x‖ * c₁ ≤ c₂ * c₁ := mul_le_mul_of_nonneg_right h1.2 hc₁.le
        _ ≤ c₂ * ‖φ x₀‖ :=
            mul_le_mul_of_nonneg_left h2.1 (le_trans hc₁.le (le_trans h2.1 h2.2))
  have hinj : Set.InjOn (fun x : K => x / x₀) A := by
    intro x _ y _ hxy
    simpa [div_left_inj' hx₀0] using hxy
  refine ⟨?_, Set.ncard_le_ncard_of_injOn (fun x => x / x₀) hmaps hinj hFfin⟩
  exact Set.Finite.of_finite_image
    (hFfin.subset (by rintro _ ⟨x, hx, rfl⟩; exact hmaps x hx)) hinj

end S_NumberField_exists_forall_finite_and_ncard_le_setOf_forall_valuation_eq_of_forall_apply_mem_Icc
end P2MW

-- merged from Theorems/Thm_NumberField_exists_forall_finite_and_ncard_le_setOf_forall_valuation_eq_of_forall_apply_mem_Icc.lean
section
set_option autoImplicit false

open NumberField IsDedekindDomain

theorem NumberField.exists_forall_finite_and_ncard_le_setOf_forall_valuation_eq_of_forall_apply_mem_Icc
    (K : Type*) [Field K] [NumberField K] (c₁ c₂ : ℝ) (hc₁ : 0 < c₁) :
    ∃ C : ℕ, ∀ e : HeightOneSpectrum (𝓞 K) → WithZero (Multiplicative ℤ),
      {x : K | (∀ v : HeightOneSpectrum (𝓞 K), v.valuation K x = e v) ∧
          ∀ w : InfinitePlace K, w x ∈ Set.Icc c₁ c₂}.Finite ∧
      {x : K | (∀ v : HeightOneSpectrum (𝓞 K), v.valuation K x = e v) ∧
          ∀ w : InfinitePlace K, w x ∈ Set.Icc c₁ c₂}.ncard ≤ C := by p2m_exact_reverting @_root_.P2MW.S_NumberField_exists_forall_finite_and_ncard_le_setOf_forall_valuation_eq_of_forall_apply_mem_Icc.solution

end
