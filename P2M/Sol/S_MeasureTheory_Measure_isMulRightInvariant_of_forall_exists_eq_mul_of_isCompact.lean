import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Group.ModularCharacter
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Hom
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_Measure_isMulRightInvariant_of_forall_exists_eq_mul_of_isCompact

set_option autoImplicit false

open MeasureTheory
open scoped ENNReal NNReal

theorem solution
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G] [T2Space G]
    (Z C : Set G) (hZ : ∀ z ∈ Z, ∀ g : G, g * z = z * g)
    (hC : IsCompact C) (hcov : ∀ g : G, ∃ z ∈ Z, ∃ k ∈ C, g = z * k)
    (μ : Measure G) [μ.IsHaarMeasure] : μ.IsMulRightInvariant := by

  set Δ : G →* ℝ≥0 := Measure.modularCharacter with hΔ_def
  have hΔ : ∀ g : G, Δ g = Measure.haarScalarFactor (Measure.map (· * g) μ) μ := fun g =>
    Measure.modularCharacterFun_eq_haarScalarFactor μ g
  have hmap : ∀ g : G, Measure.map (· * g) μ = Δ g • μ := fun g => by
    rw [hΔ]
    exact Measure.isMulLeftInvariant_eq_smul _ _

  obtain ⟨K₀⟩ : Nonempty (TopologicalSpace.PositiveCompacts G) := inferInstance
  have hm0 : 0 < μ (K₀ : Set G) :=
    (isOpen_interior.measure_pos μ K₀.interior_nonempty).trans_le (measure_mono interior_subset)
  have hmtop : μ (K₀ : Set G) < ⊤ := K₀.isCompact.measure_lt_top

  have hZ1 : ∀ z ∈ Z, Δ z = 1 := by
    intro z hz
    have h : Measure.map (· * z) μ = μ := by
      have hfun : (fun x : G => x * z) = fun x => z * x := funext fun x => hZ z hz x
      rw [hfun]
      exact map_mul_left_eq_self μ z
    have h2 := hmap z
    rw [h] at h2
    have h3 := congrArg (fun ν : Measure G => ν (K₀ : Set G)) h2
    simp only [Measure.smul_apply, ENNReal.smul_def, smul_eq_mul] at h3
    rw [← one_mul (μ (K₀ : Set G))] at h3
    conv_rhs at h3 => rw [one_mul]
    have h4 : (1 : ℝ≥0∞) = (Δ z : ℝ≥0∞) := (ENNReal.mul_left_inj hm0.ne' hmtop.ne).1 h3
    exact (ENNReal.coe_eq_one.1 h4.symm)
  set B : ℝ≥0∞ := μ ((fun p : G × G => p.1 * p.2⁻¹) '' ((K₀ : Set G) ×ˢ C)) with hB_def
  have hBtop : B < ⊤ :=
    ((K₀.isCompact.prod hC).image (by fun_prop)).measure_lt_top
  have hbound : ∀ g : G, (Δ g : ℝ≥0∞) * μ (K₀ : Set G) ≤ B := by
    intro g
    obtain ⟨z, hz, k, hk, rfl⟩ := hcov g
    rw [map_mul, hZ1 z hz, one_mul]
    have h1 : Measure.map (· * k) μ (K₀ : Set G) = (Δ k : ℝ≥0∞) * μ (K₀ : Set G) := by
      rw [hmap k, Measure.smul_apply, ENNReal.smul_def, smul_eq_mul]
    rw [← h1, Measure.map_apply (measurable_mul_const k) K₀.isCompact.measurableSet]
    refine measure_mono fun x hx => ?_
    exact ⟨(x * k, k), ⟨hx, hk⟩, by simp⟩
  have hle : ∀ g : G, Δ g ≤ (B / μ (K₀ : Set G)).toNNReal := by
    intro g
    have h : (Δ g : ℝ≥0∞) ≤ B / μ (K₀ : Set G) := by
      rw [ENNReal.le_div_iff_mul_le (Or.inl hm0.ne') (Or.inl hmtop.ne)]
      exact hbound g
    rwa [← ENNReal.coe_toNNReal (ENNReal.div_lt_top hBtop.ne hm0.ne').ne, ENNReal.coe_le_coe] at h

  have hone : ∀ g : G, Δ g = 1 := by
    by_contra hne
    obtain ⟨g, hg⟩ := not_forall.1 hne
    obtain ⟨h, hh⟩ : ∃ h : G, 1 < Δ h := by
      rcases lt_or_gt_of_ne hg with hlt | hgt
      · refine ⟨g⁻¹, ?_⟩
        have hinv : Δ g⁻¹ = (Δ g)⁻¹ := eq_inv_of_mul_eq_one_left (by rw [← map_mul, inv_mul_cancel, map_one])
        have hpos : 0 < Δ g := Measure.modularCharacterFun_pos g
        rw [hinv]
        exact (one_lt_inv₀ hpos).2 hlt
      · exact ⟨g, hgt⟩
    obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt ((B / μ (K₀ : Set G)).toNNReal) hh
    have := hle (h ^ n)
    rw [map_pow] at this
    exact absurd (lt_of_lt_of_le hn this) (lt_irrefl _)
  exact ⟨fun g => by rw [hmap g, hone g, one_smul]⟩

end S_MeasureTheory_Measure_isMulRightInvariant_of_forall_exists_eq_mul_of_isCompact
end P2MW

-- merged from Theorems/Thm_MeasureTheory_Measure_isMulRightInvariant_of_forall_exists_eq_mul_of_isCompact.lean
section
set_option autoImplicit false

open MeasureTheory
open scoped ENNReal NNReal

theorem MeasureTheory.Measure.isMulRightInvariant_of_forall_exists_eq_mul_of_isCompact
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G] [T2Space G]
    (Z C : Set G) (hZ : ∀ z ∈ Z, ∀ g : G, g * z = z * g)
    (hC : IsCompact C) (hcov : ∀ g : G, ∃ z ∈ Z, ∃ k ∈ C, g = z * k)
    (μ : Measure G) [μ.IsHaarMeasure] : μ.IsMulRightInvariant := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_Measure_isMulRightInvariant_of_forall_exists_eq_mul_of_isCompact.solution

end
