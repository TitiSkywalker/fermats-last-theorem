import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.Nilpotent
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_mem_iff_mem_of_mem_adjoin_simple_of_forall_aeval_inv_mem

set_option autoImplicit false

open scoped Polynomial

namespace GaussLine_node13

theorem exists_eq_C_mul_of_ne_zero {L : Type} [Field L] (A : ValuationSubring L) (p : L[X]) (hp : p ≠ 0) :
    ∃ (c : L) (p₁ : L[X]) (n₀ : ℕ), c ≠ 0 ∧ p = Polynomial.C c * p₁ ∧ (∀ n, p₁.coeff n ∈ A) ∧ p₁.coeff n₀ = 1 := by
  have hne : p.support.Nonempty := Polynomial.support_nonempty.mpr hp
  obtain ⟨n₀, hn₀, hmax⟩ := Finset.exists_max_image p.support (fun n => A.valuation (p.coeff n)) hne
  have hc : p.coeff n₀ ≠ 0 := Polynomial.mem_support_iff.mp hn₀
  refine ⟨p.coeff n₀, Polynomial.C (p.coeff n₀)⁻¹ * p, n₀, hc, ?_, ?_, ?_⟩
  · rw [← mul_assoc, ← Polynomial.C_mul, mul_inv_cancel₀ hc, Polynomial.C_1, one_mul]
  · intro n
    rw [Polynomial.coeff_C_mul]
    by_cases hn : n ∈ p.support
    · rw [← A.valuation_le_one_iff, map_mul, map_inv₀]
      have h1 := hmax n hn
      have hc' : A.valuation (p.coeff n₀) ≠ 0 := by rwa [ne_eq, map_eq_zero]
      calc (A.valuation (p.coeff n₀))⁻¹ * A.valuation (p.coeff n)
          ≤ (A.valuation (p.coeff n₀))⁻¹ * A.valuation (p.coeff n₀) := mul_le_mul_right h1 _
        _ = 1 := inv_mul_cancel₀ hc'
    · rw [Polynomial.notMem_support_iff.mp hn, mul_zero]
      exact zero_mem A
  · rw [Polynomial.coeff_C_mul, inv_mul_cancel₀ hc]

section Gauss

variable {L F : Type} [Field L] [Field F] [Algebra L F] (A : ValuationSubring L)

theorem mem_iff_mem_of_mem_adjoin (S₁ S₂ : Subring F)
    (h₁A : ∀ a : L, algebraMap L F a ∈ S₁ ↔ a ∈ A) (h₂A : ∀ a : L, algebraMap L F a ∈ S₂ ↔ a ∈ A)
    (x : F)
    (hu₁ : ∀ p : L[X], (∀ n, p.coeff n ∈ A) → (∃ n₀, p.coeff n₀ = 1) →
      Polynomial.aeval x p ∈ S₁ ∧ (Polynomial.aeval x p)⁻¹ ∈ S₁)
    (hu₂ : ∀ p : L[X], (∀ n, p.coeff n ∈ A) → (∃ n₀, p.coeff n₀ = 1) →
      Polynomial.aeval x p ∈ S₂ ∧ (Polynomial.aeval x p)⁻¹ ∈ S₂)
    (e : F) (he : e ∈ IntermediateField.adjoin L ({x} : Set F)) :
    e ∈ S₁ ↔ e ∈ S₂ := by
  rw [IntermediateField.mem_adjoin_simple_iff] at he
  obtain ⟨r, s, rfl⟩ := he

  have key : ∀ (S : Subring F) (u y : F), u ≠ 0 → u ∈ S → u⁻¹ ∈ S → (y * u ∈ S ↔ y ∈ S) := by
    intro S u y hu0 hu hui
    constructor
    · intro h
      have : y = y * u * u⁻¹ := by rw [mul_assoc, mul_inv_cancel₀ hu0, mul_one]
      rw [this]
      exact Subring.mul_mem _ h hui
    · intro h
      exact Subring.mul_mem _ h hu
  by_cases hs : Polynomial.aeval x s = 0
  · rw [hs, div_zero]; exact ⟨fun _ => zero_mem _, fun _ => zero_mem _⟩
  by_cases hr : Polynomial.aeval x r = 0
  · rw [hr, zero_div]; exact ⟨fun _ => zero_mem _, fun _ => zero_mem _⟩
  have hs' : s ≠ 0 := by rintro rfl; exact hs (map_zero _)
  have hr' : r ≠ 0 := by rintro rfl; exact hr (map_zero _)
  obtain ⟨c, r₁, n₁, hc, hrr, hr₁A, hr₁⟩ := exists_eq_C_mul_of_ne_zero A r hr'
  obtain ⟨d, s₁, m₁, hd, hss, hs₁A, hs₁⟩ := exists_eq_C_mul_of_ne_zero A s hs'
  obtain ⟨hr₁S₁, hr₁S₁i⟩ := hu₁ r₁ hr₁A ⟨n₁, hr₁⟩
  obtain ⟨hs₁S₁, hs₁S₁i⟩ := hu₁ s₁ hs₁A ⟨m₁, hs₁⟩
  obtain ⟨hr₁S₂, hr₁S₂i⟩ := hu₂ r₁ hr₁A ⟨n₁, hr₁⟩
  obtain ⟨hs₁S₂, hs₁S₂i⟩ := hu₂ s₁ hs₁A ⟨m₁, hs₁⟩
  have hs₁0 : Polynomial.aeval x s₁ ≠ 0 := by
    intro h0
    apply hs
    rw [hss, map_mul, h0, mul_zero]
  have hr₁0 : Polynomial.aeval x r₁ ≠ 0 := by
    intro h0
    apply hr
    rw [hrr, map_mul, h0, mul_zero]
  have hexpr : Polynomial.aeval x r / Polynomial.aeval x s =
      algebraMap L F (c / d) * (Polynomial.aeval x r₁ * (Polynomial.aeval x s₁)⁻¹) := by
    rw [hrr, hss, map_mul, map_mul, Polynomial.aeval_C, Polynomial.aeval_C, map_div₀]
    field_simp
  rw [hexpr]
  have hu : ∀ (S : Subring F), Polynomial.aeval x r₁ ∈ S → (Polynomial.aeval x r₁)⁻¹ ∈ S →
      Polynomial.aeval x s₁ ∈ S → (Polynomial.aeval x s₁)⁻¹ ∈ S →
      (algebraMap L F (c / d) * (Polynomial.aeval x r₁ * (Polynomial.aeval x s₁)⁻¹) ∈ S ↔ algebraMap L F (c / d) ∈ S) := by
    intro S h1 h1i h2 h2i
    refine key S _ _ (mul_ne_zero hr₁0 (inv_ne_zero hs₁0)) (Subring.mul_mem _ h1 h2i) ?_
    rw [mul_inv, inv_inv]
    exact Subring.mul_mem _ h1i h2
  rw [hu S₁ hr₁S₁ hr₁S₁i hs₁S₁ hs₁S₁i, hu S₂ hr₁S₂ hr₁S₂i hs₁S₂ hs₁S₂i, h₁A, h₂A]

end Gauss

theorem algebraMap_mem_iff {L F : Type} [Field L] [Field F] [Algebra L F] (A₀ : ValuationSubring L)
    [Algebra ↥A₀ F] [IsScalarTower ↥A₀ L F]
    (ϖ : ↥A₀) (hϖ : IsLocalRing.maximalIdeal ↥A₀ = Ideal.span {ϖ})
    (V : ValuationSubring F)
    (hV : ∀ r : ↥A₀, algebraMap ↥A₀ F r ∈ V) (hϖV : algebraMap ↥A₀ F ϖ ∈ V.nonunits) :
    ∀ a : L, algebraMap L F a ∈ V ↔ a ∈ A₀ := by
  have halg : ∀ r : ↥A₀, algebraMap ↥A₀ F r = algebraMap L F (r : L) := fun r =>
    IsScalarTower.algebraMap_apply ↥A₀ L F r
  intro a
  constructor
  · intro haV
    by_contra haA
    have ha0 : a ≠ 0 := by rintro rfl; exact haA A₀.zero_mem

    have hinvA : a⁻¹ ∈ A₀ := by
      rcases A₀.mem_or_inv_mem a with h | h
      · exact absurd h haA
      · exact h
    have hgt : 1 < A₀.valuation a := by
      rw [← not_le, A₀.valuation_le_one_iff]; exact haA
    have hinv𝔪 : (⟨a⁻¹, hinvA⟩ : ↥A₀) ∈ IsLocalRing.maximalIdeal ↥A₀ :=
      (A₀.valuation_lt_one_iff _).mpr ((A₀.valuation.one_lt_val_iff ha0).mp hgt)
    rw [hϖ] at hinv𝔪
    obtain ⟨b, hb⟩ := Ideal.mem_span_singleton'.mp hinv𝔪

    have hlt : V.valuation (algebraMap L F a⁻¹) < 1 := by
      have : algebraMap L F a⁻¹ = algebraMap ↥A₀ F b * algebraMap ↥A₀ F ϖ := by
        rw [← map_mul, hb, halg]
      rw [this, map_mul]
      calc V.valuation (algebraMap ↥A₀ F b) * V.valuation (algebraMap ↥A₀ F ϖ)
          ≤ 1 * V.valuation (algebraMap ↥A₀ F ϖ) :=
            mul_le_mul_left ((V.valuation_le_one_iff _).mpr (hV b)) _
        _ < 1 := by rw [one_mul]; exact (V.mem_nonunits_iff).mp hϖV
    have hle : V.valuation (algebraMap L F a) ≤ 1 := (V.valuation_le_one_iff _).mpr haV
    have h1 : V.valuation (algebraMap L F a * algebraMap L F a⁻¹) < 1 := by
      rw [map_mul]
      calc V.valuation (algebraMap L F a) * V.valuation (algebraMap L F a⁻¹)
          ≤ 1 * V.valuation (algebraMap L F a⁻¹) := mul_le_mul_left hle _
        _ < 1 := by rw [one_mul]; exact hlt
    rw [← map_mul, mul_inv_cancel₀ ha0, map_one, map_one] at h1
    exact lt_irrefl _ h1
  · intro haA
    rw [← show algebraMap ↥A₀ F ⟨a, haA⟩ = algebraMap L F a from halg ⟨a, haA⟩]
    exact hV ⟨a, haA⟩

theorem aeval_mem_and_inv_mem {L F : Type} [Field L] [Field F] [Algebra L F] (A₀ : ValuationSubring L)
    [Algebra ↥A₀ F] [IsScalarTower ↥A₀ L F]
    (ϖ : ↥A₀) (hϖ : IsLocalRing.maximalIdeal ↥A₀ = Ideal.span {ϖ})
    (x : F) (V : ValuationSubring F)
    (hxV : ∀ P : Polynomial ↥A₀, ¬ (Polynomial.C ϖ ∣ P) →
      Polynomial.aeval x P ∈ V ∧ (Polynomial.aeval x P)⁻¹ ∈ V) :
    ∀ p : L[X], (∀ n, p.coeff n ∈ A₀) → (∃ n₀, p.coeff n₀ = 1) →
      Polynomial.aeval x p ∈ V.toSubring ∧ (Polynomial.aeval x p)⁻¹ ∈ V.toSubring := by
  intro p hp hn
  obtain ⟨n₀, hn₀⟩ := hn

  have hlift : p ∈ Polynomial.lifts (algebraMap ↥A₀ L) := by
    rw [Polynomial.lifts_iff_coeff_lifts]
    intro n
    exact ⟨⟨p.coeff n, hp n⟩, rfl⟩
  obtain ⟨P, hP⟩ := (Polynomial.mem_lifts _).mp hlift
  have hPx : Polynomial.aeval x P = Polynomial.aeval x p := by
    rw [← hP, Polynomial.aeval_map_algebraMap]
  have hndvd : ¬ (Polynomial.C ϖ ∣ P) := by
    intro hdvd
    have h1 : ϖ ∣ P.coeff n₀ := (Polynomial.C_dvd_iff_dvd_coeff _ _).mp hdvd n₀
    have h2 : P.coeff n₀ = 1 := by
      have hinj : Function.Injective (algebraMap ↥A₀ L) := fun a b h => Subtype.ext h
      apply hinj
      rw [map_one, ← Polynomial.coeff_map, hP, hn₀]
    rw [h2] at h1
    have hunit : IsUnit ϖ := isUnit_of_dvd_one h1
    have hmem : ϖ ∈ IsLocalRing.maximalIdeal ↥A₀ := by rw [hϖ]; exact Ideal.mem_span_singleton_self _
    exact (IsLocalRing.mem_maximalIdeal _).mp hmem hunit
  obtain ⟨h1, h2⟩ := hxV P hndvd
  rw [hPx] at h1 h2
  exact ⟨h1, h2⟩

end GaussLine_node13

open GaussLine_node13 in

theorem solution
    (L : Type) [Field L] (A₀ : ValuationSubring L)
    (ϖ : ↥A₀) (hϖ : IsLocalRing.maximalIdeal ↥A₀ = Ideal.span {ϖ})
    (F : Type) [Field F] [Algebra L F] [Algebra ↥A₀ F] [IsScalarTower ↥A₀ L F]
    (x : F) (V V' : ValuationSubring F)
    (hV : ∀ r : ↥A₀, algebraMap ↥A₀ F r ∈ V) (hϖV : algebraMap ↥A₀ F ϖ ∈ V.nonunits)
    (hxV : ∀ P : Polynomial ↥A₀, ¬ (Polynomial.C ϖ ∣ P) →
      Polynomial.aeval x P ∈ V ∧ (Polynomial.aeval x P)⁻¹ ∈ V)
    (hV' : ∀ r : ↥A₀, algebraMap ↥A₀ F r ∈ V') (hϖV' : algebraMap ↥A₀ F ϖ ∈ V'.nonunits)
    (hxV' : ∀ P : Polynomial ↥A₀, ¬ (Polynomial.C ϖ ∣ P) →
      Polynomial.aeval x P ∈ V' ∧ (Polynomial.aeval x P)⁻¹ ∈ V') :
    ∀ e : F, e ∈ IntermediateField.adjoin L ({x} : Set F) → (e ∈ V ↔ e ∈ V')  := by
  intro e he
  exact mem_iff_mem_of_mem_adjoin A₀ V.toSubring V'.toSubring
    (algebraMap_mem_iff A₀ ϖ hϖ V hV hϖV) (algebraMap_mem_iff A₀ ϖ hϖ V' hV' hϖV') x
    (aeval_mem_and_inv_mem A₀ ϖ hϖ x V hxV) (aeval_mem_and_inv_mem A₀ ϖ hϖ x V' hxV') e he

end S_ValuationSubring_mem_iff_mem_of_mem_adjoin_simple_of_forall_aeval_inv_mem
end P2MW

-- merged from Theorems/Thm_ValuationSubring_mem_iff_mem_of_mem_adjoin_simple_of_forall_aeval_inv_mem.lean
section
set_option autoImplicit false

theorem ValuationSubring.mem_iff_mem_of_mem_adjoin_simple_of_forall_aeval_inv_mem
    (L : Type) [Field L] (A₀ : ValuationSubring L)
    (ϖ : ↥A₀) (hϖ : IsLocalRing.maximalIdeal ↥A₀ = Ideal.span {ϖ})
    (F : Type) [Field F] [Algebra L F] [Algebra ↥A₀ F] [IsScalarTower ↥A₀ L F]
    (x : F) (V V' : ValuationSubring F)
    (hV : ∀ r : ↥A₀, algebraMap ↥A₀ F r ∈ V) (hϖV : algebraMap ↥A₀ F ϖ ∈ V.nonunits)
    (hxV : ∀ P : Polynomial ↥A₀, ¬ (Polynomial.C ϖ ∣ P) →
      Polynomial.aeval x P ∈ V ∧ (Polynomial.aeval x P)⁻¹ ∈ V)
    (hV' : ∀ r : ↥A₀, algebraMap ↥A₀ F r ∈ V') (hϖV' : algebraMap ↥A₀ F ϖ ∈ V'.nonunits)
    (hxV' : ∀ P : Polynomial ↥A₀, ¬ (Polynomial.C ϖ ∣ P) →
      Polynomial.aeval x P ∈ V' ∧ (Polynomial.aeval x P)⁻¹ ∈ V') :
    ∀ e : F, e ∈ IntermediateField.adjoin L ({x} : Set F) → (e ∈ V ↔ e ∈ V') := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_mem_iff_mem_of_mem_adjoin_simple_of_forall_aeval_inv_mem.solution

end
