import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_IsFundamentalDomain_setLIntegral_iUnion_inv_smul_eq_and_setIntegral_eq_of_leftCosetRepresentatives

set_option autoImplicit false

open MeasureTheory Function
open scoped Pointwise ENNReal

namespace RS11C1B

variable {G X : Type*} [Group G] [MulAction G X] [MeasurableSpace X] [MeasurableSpace G] [MeasurableSMul G X]
  (μ : Measure X) [SMulInvariantMeasure G X μ]

theorem subgroup_smul_set (Γ : Subgroup G) (γ : Γ) (s : Set X) : γ • s = (γ : G) • s := rfl

theorem setLIntegral_smul_set (g : G) (s : Set X) (f : X → ℝ≥0∞) :
    ∫⁻ x in g • s, f x ∂μ = ∫⁻ x in s, f (g • x) ∂μ := by
  have he : MeasurePreserving (MeasurableEquiv.smul g : X ≃ᵐ X) μ μ := measurePreserving_smul g μ
  rw [← he.setLIntegral_comp_preimage_emb (MeasurableEquiv.smul g).measurableEmbedding]
  congr 1
  show μ.restrict ((fun x => g • x) ⁻¹' (g • s)) = μ.restrict s
  rw [Set.preimage_smul, inv_smul_smul]

theorem setIntegral_smul_set {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (g : G) (s : Set X) (f : X → E) :
    ∫ x in g • s, f x ∂μ = ∫ x in s, f (g • x) ∂μ := by
  have he : MeasurePreserving (MeasurableEquiv.smul g : X ≃ᵐ X) μ μ := measurePreserving_smul g μ
  rw [← he.setIntegral_preimage_emb (MeasurableEquiv.smul g).measurableEmbedding]
  congr 1
  show μ.restrict ((fun x => g • x) ⁻¹' (g • s)) = μ.restrict s
  rw [Set.preimage_smul, inv_smul_smul]

end RS11C1B

theorem solution
    {G X ι : Type*} [Group G] [MulAction G X] [MeasurableSpace X] [Countable ι]
    (μ : Measure X) (Γ₁ Γ₂ : Subgroup G) (hle : Γ₂ ≤ Γ₁) [Countable Γ₁]
    [MeasurableSpace G] [MeasurableSMul G X] [SMulInvariantMeasure G X μ]
    (𝓕 : Set X) (h𝓕 : IsFundamentalDomain Γ₁ 𝓕 μ)
    (R : ι → Γ₁) (hR : ∀ γ : Γ₁, ∃! i, ((R i)⁻¹ * γ : G) ∈ Γ₂) :
    (∀ f : X → ℝ≥0∞, Measurable f →
      ∫⁻ x in ⋃ i, ((R i : G)⁻¹) • 𝓕, f x ∂μ = ∫⁻ x in 𝓕, ∑' i, f ((R i : G)⁻¹ • x) ∂μ) ∧
    ∀ {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] (h : X → E),
      AEStronglyMeasurable h μ →
      ∫⁻ x in 𝓕, ∑' i, ‖h ((R i : G)⁻¹ • x)‖ₑ ∂μ < ∞ →
      IntegrableOn h (⋃ i, ((R i : G)⁻¹) • 𝓕) μ ∧
      (∀ᵐ x ∂μ.restrict 𝓕, Summable fun i => ‖h ((R i : G)⁻¹ • x)‖) ∧
      ∫ x in ⋃ i, ((R i : G)⁻¹) • 𝓕, h x ∂μ = ∫ x in 𝓕, ∑' i, h ((R i : G)⁻¹ • x) ∂μ := by
  classical

  have hnull : ∀ i, NullMeasurableSet (((R i : G)⁻¹) • 𝓕) μ := by
    intro i
    have h := h𝓕.nullMeasurableSet_smul (R i)⁻¹
    rwa [RS11C1B.subgroup_smul_set, Subgroup.coe_inv] at h
  have hdist : ∀ i j, i ≠ j → ((R i)⁻¹ : Γ₁) ≠ (R j)⁻¹ := by
    intro i j hij heq
    apply hij
    have hRi : R i = R j := inv_injective heq
    obtain ⟨k, -, hk⟩ := hR (R i)
    have hii : ((R i)⁻¹ * R i : G) ∈ Γ₂ := by rw [Subgroup.coe_inv, inv_mul_cancel]; exact one_mem _
    have hji : ((R j)⁻¹ * R i : G) ∈ Γ₂ := by rw [← hRi, Subgroup.coe_inv, inv_mul_cancel]; exact one_mem _
    exact (hk i hii).trans (hk j hji).symm
  have hdisj : Pairwise (AEDisjoint μ on fun i => ((R i : G)⁻¹) • 𝓕) := by
    intro i j hij
    have h := h𝓕.aedisjoint (hdist i j hij)
    simpa only [Function.onFun, RS11C1B.subgroup_smul_set, Subgroup.coe_inv] using h
  have hmp : ∀ i, MeasurePreserving (fun x : X => (R i : G)⁻¹ • x) μ μ := fun i => measurePreserving_smul _ μ
  refine ⟨fun f hf => ?_, ?_⟩
  ·
    have hfm : ∀ i, AEMeasurable (fun x => f ((R i : G)⁻¹ • x)) (μ.restrict 𝓕) := fun i =>
      ((hf.comp (measurable_const_smul ((R i : G)⁻¹)) : Measurable fun x => f ((R i : G)⁻¹ • x))).aemeasurable
    rw [lintegral_iUnion₀ hnull hdisj, lintegral_tsum hfm]
    exact tsum_congr fun i => RS11C1B.setLIntegral_smul_set μ _ _ _
  · intro E _ _ _ h hh hfin
    have hae : ∀ i, AEStronglyMeasurable (fun x => h ((R i : G)⁻¹ • x)) (μ.restrict 𝓕) := fun i =>
      (hh.comp_measurePreserving (hmp i)).restrict

    have hnorm : ∫⁻ x in ⋃ i, ((R i : G)⁻¹) • 𝓕, ‖h x‖ₑ ∂μ = ∫⁻ x in 𝓕, ∑' i, ‖h ((R i : G)⁻¹ • x)‖ₑ ∂μ := by
      rw [lintegral_iUnion₀ hnull hdisj, lintegral_tsum fun i => (hae i).enorm]
      exact tsum_congr fun i => RS11C1B.setLIntegral_smul_set μ _ _ _
    have hint : IntegrableOn h (⋃ i, ((R i : G)⁻¹) • 𝓕) μ :=
      ⟨hh.restrict, by rw [HasFiniteIntegral, hnorm]; exact hfin⟩
    refine ⟨hint, ?_, ?_⟩
    ·
      have hlt : ∀ᵐ x ∂μ.restrict 𝓕, ∑' i, ‖h ((R i : G)⁻¹ • x)‖ₑ < ∞ :=
        ae_lt_top' (AEMeasurable.ennreal_tsum fun i => (hae i).enorm) hfin.ne
      filter_upwards [hlt] with x hx
      have hx' : ∑' i, (‖h ((R i : G)⁻¹ • x)‖₊ : ℝ≥0∞) ≠ ∞ := by
        simpa only [enorm_eq_nnnorm] using hx.ne
      have hs := ENNReal.tsum_coe_ne_top_iff_summable.mp hx'
      exact (NNReal.summable_coe.mpr hs)
    ·
      rw [integral_iUnion_ae hnull hdisj hint]
      have hfin' : ∑' i, ∫⁻ x, ‖h ((R i : G)⁻¹ • x)‖ₑ ∂μ.restrict 𝓕 ≠ ∞ := by
        rw [← lintegral_tsum fun i => (hae i).enorm]
        exact hfin.ne
      rw [integral_tsum hae hfin']
      exact tsum_congr fun i => RS11C1B.setIntegral_smul_set μ _ _ _

end S_MeasureTheory_IsFundamentalDomain_setLIntegral_iUnion_inv_smul_eq_and_setIntegral_eq_of_leftCosetRepresentatives
end P2MW

-- merged from Theorems/Thm_MeasureTheory_IsFundamentalDomain_setLIntegral_iUnion_inv_smul_eq_and_setIntegral_eq_of_leftCosetRepresentatives.lean
section
set_option autoImplicit false

open MeasureTheory
open scoped Pointwise ENNReal

theorem MeasureTheory.IsFundamentalDomain.setLIntegral_iUnion_inv_smul_eq_and_setIntegral_eq_of_leftCosetRepresentatives
    {G X ι : Type*} [Group G] [MulAction G X] [MeasurableSpace X] [Countable ι]
    (μ : Measure X) (Γ₁ Γ₂ : Subgroup G) (hle : Γ₂ ≤ Γ₁) [Countable Γ₁]
    [MeasurableSpace G] [MeasurableSMul G X] [SMulInvariantMeasure G X μ]
    (𝓕 : Set X) (h𝓕 : IsFundamentalDomain Γ₁ 𝓕 μ)
    (R : ι → Γ₁) (hR : ∀ γ : Γ₁, ∃! i, ((R i)⁻¹ * γ : G) ∈ Γ₂) :
    (∀ f : X → ℝ≥0∞, Measurable f →
      ∫⁻ x in ⋃ i, ((R i : G)⁻¹) • 𝓕, f x ∂μ = ∫⁻ x in 𝓕, ∑' i, f ((R i : G)⁻¹ • x) ∂μ) ∧
    ∀ {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] (h : X → E),
      AEStronglyMeasurable h μ →
      ∫⁻ x in 𝓕, ∑' i, ‖h ((R i : G)⁻¹ • x)‖ₑ ∂μ < ∞ →
      IntegrableOn h (⋃ i, ((R i : G)⁻¹) • 𝓕) μ ∧
      (∀ᵐ x ∂μ.restrict 𝓕, Summable fun i => ‖h ((R i : G)⁻¹ • x)‖) ∧
      ∫ x in ⋃ i, ((R i : G)⁻¹) • 𝓕, h x ∂μ = ∫ x in 𝓕, ∑' i, h ((R i : G)⁻¹ • x) ∂μ := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_IsFundamentalDomain_setLIntegral_iUnion_inv_smul_eq_and_setIntegral_eq_of_leftCosetRepresentatives.solution

end
