import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Order.WithTop
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.Order.Completion
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.MetricSpace.Bilipschitz
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_differentiableOn_integral_mul_of_memLp_two_of_tendsto_eLpNorm_of_forall_differentiableOn

set_option autoImplicit false

noncomputable section

open MeasureTheory Filter Topology Set Complex
open scoped ENNReal Interval

namespace WeakHolo

variable {Y : Type*} [MeasurableSpace Y] {μ : Measure Y}

theorem integrable_mul_of_memLp_two {f g : Y → ℂ} (hf : MemLp f 2 μ) (hg : MemLp g 2 μ) :
    Integrable (fun y => f y * g y) μ :=
  memLp_one_iff_integrable.mp (hg.mul' hf)

theorem integral_norm_mul_le {f g : Y → ℂ} (hf : MemLp f 2 μ) (hg : MemLp g 2 μ) :
    ∫ y, ‖f y * g y‖ ∂μ ≤ (eLpNorm f 2 μ).toReal * (eLpNorm g 2 μ).toReal := by
  have hint : Integrable (fun y => f y * g y) μ := integrable_mul_of_memLp_two hf hg
  have h1 : eLpNorm (fun y => f y * g y) 1 μ ≤ eLpNorm f 2 μ * eLpNorm g 2 μ := by
    have := eLpNorm_le_eLpNorm_mul_eLpNorm_of_nnnorm (p := 2) (q := 2) (r := 1) hf.1 hg.1 (· * ·) 1
      (.of_forall fun _ => by simpa using nnnorm_mul_le _ _)
    simpa using this
  calc ∫ y, ‖f y * g y‖ ∂μ = (∫⁻ y, ‖f y * g y‖ₑ ∂μ).toReal :=
        integral_norm_eq_lintegral_enorm hint.aestronglyMeasurable
    _ = (eLpNorm (fun y => f y * g y) 1 μ).toReal := by rw [eLpNorm_one_eq_lintegral_enorm]
    _ ≤ (eLpNorm f 2 μ * eLpNorm g 2 μ).toReal :=
        ENNReal.toReal_mono (ENNReal.mul_ne_top hf.eLpNorm_ne_top hg.eLpNorm_ne_top) h1
    _ = _ := ENNReal.toReal_mul

theorem norm_integral_mul_le {f g : Y → ℂ} (hf : MemLp f 2 μ) (hg : MemLp g 2 μ) :
    ‖∫ y, f y * g y ∂μ‖ ≤ (eLpNorm f 2 μ).toReal * (eLpNorm g 2 μ).toReal :=
  (norm_integral_le_integral_norm _).trans (integral_norm_mul_le hf hg)

theorem continuousWithinAt_eLpNorm_toReal {U : Set ℂ} {v : ℂ → Y → ℂ}
    (hv : ∀ z ∈ U, MemLp (v z) 2 μ)
    (hvc : ∀ z₀ ∈ U, Tendsto (fun z => eLpNorm (v z - v z₀) 2 μ) (𝓝[U] z₀) (𝓝 0))
    {z₀ : ℂ} (hz₀ : z₀ ∈ U) :
    ContinuousWithinAt (fun z => (eLpNorm (v z) 2 μ).toReal) U z₀ := by
  rw [ContinuousWithinAt, tendsto_iff_norm_sub_tendsto_zero]
  have hlim : Tendsto (fun z => (eLpNorm (v z - v z₀) 2 μ).toReal) (𝓝[U] z₀) (𝓝 0) := by
    have := (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp (hvc z₀ hz₀)
    simp at this
    exact this
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hlim
  filter_upwards [self_mem_nhdsWithin] with z hz
  rw [Real.norm_eq_abs, abs_sub_le_iff]
  have h0 : eLpNorm (v z₀) 2 μ ≠ ⊤ := (hv z₀ hz₀).eLpNorm_ne_top
  have h1 : eLpNorm (v z) 2 μ ≠ ⊤ := (hv z hz).eLpNorm_ne_top
  have hd : eLpNorm (v z - v z₀) 2 μ ≠ ⊤ := ((hv z hz).sub (hv z₀ hz₀)).eLpNorm_ne_top
  constructor
  ·
    have h : eLpNorm (v z) 2 μ ≤ eLpNorm (v z - v z₀) 2 μ + eLpNorm (v z₀) 2 μ := by
      have := eLpNorm_add_le ((hv z hz).sub (hv z₀ hz₀)).1 (hv z₀ hz₀).1 (p := 2) (by norm_num)
      simpa using this
    have := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨hd, h0⟩) h
    rw [ENNReal.toReal_add hd h0] at this
    linarith
  · have h : eLpNorm (v z₀) 2 μ ≤ eLpNorm (v z₀ - v z) 2 μ + eLpNorm (v z) 2 μ := by
      have := eLpNorm_add_le ((hv z₀ hz₀).sub (hv z hz)).1 (hv z hz).1 (p := 2) (by norm_num)
      simpa using this
    have hd' : eLpNorm (v z₀ - v z) 2 μ = eLpNorm (v z - v z₀) 2 μ := by
      rw [← eLpNorm_neg, neg_sub]
    rw [hd'] at h
    have := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨hd, h1⟩) h
    rw [ENNReal.toReal_add hd h1] at this
    linarith

section Side

variable [SFinite μ] {U : Set ℂ} {v : ℂ → Y → ℂ} {w : Y → ℂ}

theorem side (hw : MemLp w 2 μ)
    (hvm : ∀ z ∈ U, Measurable (v z))
    (hv : ∀ z ∈ U, MemLp (v z) 2 μ)
    (hvc : ∀ z₀ ∈ U, Tendsto (fun z => eLpNorm (v z - v z₀) 2 μ) (𝓝[U] z₀) (𝓝 0))
    (hhol : ∀ y : Y, DifferentiableOn ℂ (fun z => v z y) U)
    (a b : ℝ) (γ : ℝ → ℂ) (hγc : Continuous γ) (hγU : ∀ x ∈ uIcc a b, γ x ∈ U) :
    Integrable (fun y => (∫ x in a..b, v (γ x) y) * w y) μ ∧
    ∫ x in a..b, (∫ y, v (γ x) y * w y ∂μ) = ∫ y, (∫ x in a..b, v (γ x) y) * w y ∂μ := by

  set lo : ℝ := min a b with hlo
  set hi : ℝ := max a b with hhi
  have hlh : lo ≤ hi := min_le_max
  have huIcc : uIcc a b = Icc lo hi := rfl
  set γ' : ℝ → ℂ := fun x => γ (projIcc lo hi hlh x : ℝ) with hγ'
  have hγ'c : Continuous γ' := hγc.comp (continuous_subtype_val.comp continuous_projIcc)
  have hγ'U : ∀ x, γ' x ∈ U := fun x => hγU _ (by rw [huIcc]; exact (projIcc lo hi hlh x).2)
  have hγ'eq : ∀ x ∈ Ι a b, γ' x = γ x := by
    intro x hx
    have hx' : x ∈ Icc lo hi := huIcc ▸ uIoc_subset_uIcc hx
    simp only [hγ', projIcc_of_mem hlh hx']

  set N : ℂ → ℝ := fun z => (eLpNorm (v z) 2 μ).toReal with hN
  have hNc : ContinuousOn N U := fun z hz => continuousWithinAt_eLpNorm_toReal hv hvc hz
  obtain ⟨M, hM⟩ : ∃ M : ℝ, ∀ x, N (γ' x) ≤ M := by
    have hK : IsCompact (Icc lo hi) := isCompact_Icc
    have hcont : ContinuousOn (fun x : ℝ => N (γ x)) (Icc lo hi) :=
      hNc.comp hγc.continuousOn fun x hx => hγU x (huIcc ▸ hx)
    obtain ⟨M, hM⟩ := hK.bddAbove_image hcont
    refine ⟨M, fun x => hM ⟨(projIcc lo hi hlh x : ℝ), (projIcc lo hi hlh x).2, rfl⟩⟩

  set Fk : ℝ × Y → ℂ := fun p => v (γ' p.1) p.2 * w p.2 with hFk
  have hmeasv : Measurable (fun p : ℝ × Y => v (γ' p.1) p.2) := by
    refine measurable_uncurry_of_continuous_of_measurable (u := fun x y => v (γ' x) y) ?_ ?_
    · intro y
      exact (hhol y).continuousOn.comp_continuous hγ'c hγ'U
    · intro x
      exact hvm _ (hγ'U x)
  have hFk_meas : AEStronglyMeasurable Fk ((volume.restrict (Ι a b)).prod μ) :=
    hmeasv.aestronglyMeasurable.mul hw.1.comp_snd
  have hFk_int : Integrable Fk ((volume.restrict (Ι a b)).prod μ) := by
    rw [integrable_prod_iff hFk_meas]
    refine ⟨Eventually.of_forall fun x => integrable_mul_of_memLp_two (hv _ (hγ'U x)) hw, ?_⟩
    haveI : IsFiniteMeasure (volume.restrict (Ι a b)) := isFiniteMeasure_restrict.mpr
      ((measure_mono uIoc_subset_uIcc).trans_lt isCompact_uIcc.measure_lt_top).ne
    refine Integrable.of_bound hFk_meas.norm.integral_prod_right' (M * (eLpNorm w 2 μ).toReal) ?_
    · refine Eventually.of_forall fun x => ?_
      rw [Real.norm_of_nonneg (integral_nonneg fun _ => norm_nonneg _)]
      exact (integral_norm_mul_le (hv _ (hγ'U x)) hw).trans
        (mul_le_mul_of_nonneg_right (hM x) ENNReal.toReal_nonneg)

  have hswap := integral_integral_swap (μ := volume.restrict (Ι a b)) (ν := μ)
    (f := fun x y => v (γ' x) y * w y) hFk_int
  have hleft : Integrable (fun y => (∫ x in Ι a b, v (γ x) y) * w y) μ := by
    have h := hFk_int.integral_prod_right
    refine h.congr (Eventually.of_forall fun y => ?_)
    simp only [hFk]
    rw [integral_mul_const]
    congr 1
    exact setIntegral_congr_fun measurableSet_uIoc fun x hx => by rw [hγ'eq x hx]
  set sgn : ℝ := if a ≤ b then 1 else -1 with hsgn
  have hint_ab : ∀ (f : ℝ → ℂ), ∫ x in a..b, f x = sgn • ∫ x in Ι a b, f x := fun f =>
    intervalIntegral.intervalIntegral_eq_integral_uIoc f a b volume
  refine ⟨?_, ?_⟩
  · have := hleft.smul sgn
    refine this.congr (Eventually.of_forall fun y => ?_)
    simp only [Pi.smul_apply, hint_ab, smul_mul_assoc]
  · rw [hint_ab]
    have h1 : ∫ x in Ι a b, (∫ y, v (γ x) y * w y ∂μ) = ∫ x in Ι a b, (∫ y, v (γ' x) y * w y ∂μ) :=
      setIntegral_congr_fun measurableSet_uIoc fun x hx => by simp only [hγ'eq x hx]
    rw [h1, hswap]
    have h2 : ∫ y, (∫ x in Ι a b, v (γ' x) y * w y) ∂μ = ∫ y, (∫ x in Ι a b, v (γ x) y) * w y ∂μ := by
      refine integral_congr_ae (Eventually.of_forall fun y => ?_)
      simp only
      rw [integral_mul_const]
      congr 1
      exact setIntegral_congr_fun measurableSet_uIoc fun x hx => by rw [hγ'eq x hx]
    rw [h2, ← integral_smul]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    simp only
    rw [hint_ab, smul_mul_assoc]

end Side

end WeakHolo

end

open MeasureTheory Filter Topology Set Complex WeakHolo
open scoped ENNReal Interval

theorem solution
    {Y : Type*} [MeasurableSpace Y] (μ : MeasureTheory.Measure Y) [MeasureTheory.SFinite μ]
    {U : Set ℂ} (hU : IsOpen U)
    (v : ℂ → Y → ℂ) (w : Y → ℂ)
    (hw : MeasureTheory.MemLp w 2 μ)
    (hvm : ∀ z ∈ U, Measurable (v z))
    (hv : ∀ z ∈ U, MeasureTheory.MemLp (v z) 2 μ)
    (hvc : ∀ z₀ ∈ U, Filter.Tendsto (fun z => MeasureTheory.eLpNorm (v z - v z₀) 2 μ)
      (nhdsWithin z₀ U) (nhds 0))
    (hhol : ∀ y : Y, DifferentiableOn ℂ (fun z => v z y) U) :
    DifferentiableOn ℂ (fun z => ∫ y, v z y * w y ∂μ) U := by
  set Φ : ℂ → ℂ := fun z => ∫ y, v z y * w y ∂μ with hΦ

  have hcont : ContinuousOn Φ U := by
    intro z₀ hz₀
    rw [ContinuousWithinAt, tendsto_iff_norm_sub_tendsto_zero]
    have hlim : Tendsto (fun z => (eLpNorm (v z - v z₀) 2 μ).toReal * (eLpNorm w 2 μ).toReal)
        (𝓝[U] z₀) (𝓝 0) := by
      have h := (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp (hvc z₀ hz₀)
      simpa using h.mul_const ((eLpNorm w 2 μ).toReal)
    refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hlim
    filter_upwards [self_mem_nhdsWithin] with z hz
    have hsub : Φ z - Φ z₀ = ∫ y, (v z - v z₀) y * w y ∂μ := by
      simp only [hΦ]
      rw [← integral_sub (integrable_mul_of_memLp_two (hv z hz) hw)
        (integrable_mul_of_memLp_two (hv z₀ hz₀) hw)]
      refine integral_congr_ae (Eventually.of_forall fun y => ?_)
      simp only [Pi.sub_apply]
      ring
    rw [hsub]
    exact norm_integral_mul_le ((hv z hz).sub (hv z₀ hz₀)) hw

  have hcons : IsConservativeOn Φ U := by
    intro z w' hrect
    rw [eq_neg_iff_add_eq_zero, wedgeIntegral_add_wedgeIntegral_eq]

    have hbot : ∀ x ∈ uIcc z.re w'.re, ((x : ℂ) + z.im * I) ∈ U := fun x hx =>
      hrect ⟨by simpa using hx, by simp⟩
    have htop : ∀ x ∈ uIcc z.re w'.re, ((x : ℂ) + w'.im * I) ∈ U := fun x hx =>
      hrect ⟨by simpa using hx, by simp⟩
    have hrgt : ∀ y ∈ uIcc z.im w'.im, ((w'.re : ℂ) + y * I) ∈ U := fun y hy =>
      hrect ⟨by simp, by simpa using hy⟩
    have hlft : ∀ y ∈ uIcc z.im w'.im, ((z.re : ℂ) + y * I) ∈ U := fun y hy =>
      hrect ⟨by simp, by simpa using hy⟩
    obtain ⟨i1, e1⟩ := side hw hvm hv hvc hhol z.re w'.re (fun x : ℝ => (x : ℂ) + z.im * I)
      (by fun_prop) hbot
    obtain ⟨i2, e2⟩ := side hw hvm hv hvc hhol z.re w'.re (fun x : ℝ => (x : ℂ) + w'.im * I)
      (by fun_prop) htop
    obtain ⟨i3, e3⟩ := side hw hvm hv hvc hhol z.im w'.im (fun y : ℝ => (w'.re : ℂ) + y * I)
      (by fun_prop) hrgt
    obtain ⟨i4, e4⟩ := side hw hvm hv hvc hhol z.im w'.im (fun y : ℝ => (z.re : ℂ) + y * I)
      (by fun_prop) hlft
    simp only [hΦ] at e1 e2 e3 e4 ⊢
    rw [e1, e2, e3, e4]
    set f1 : Y → ℂ := fun y => (∫ x in z.re..w'.re, v ((x : ℂ) + z.im * I) y) * w y with hf1
    set f2 : Y → ℂ := fun y => (∫ x in z.re..w'.re, v ((x : ℂ) + w'.im * I) y) * w y with hf2
    set f3 : Y → ℂ := fun y => (∫ t in z.im..w'.im, v ((w'.re : ℂ) + t * I) y) * w y with hf3
    set f4 : Y → ℂ := fun y => (∫ t in z.im..w'.im, v ((z.re : ℂ) + t * I) y) * w y with hf4
    have hsum : ∫ y, (f1 y - f2 y + I * f3 y - I * f4 y) ∂μ
        = (∫ y, f1 y ∂μ) - (∫ y, f2 y ∂μ) + I • (∫ y, f3 y ∂μ) - I • (∫ y, f4 y ∂μ) := by
      have h12 : Integrable (fun y => f1 y - f2 y) μ := i1.sub i2
      have h3 : Integrable (fun y => I * f3 y) μ := i3.const_mul I
      have h4 : Integrable (fun y => I * f4 y) μ := i4.const_mul I
      have h123 : Integrable (fun y => f1 y - f2 y + I * f3 y) μ := h12.add h3
      rw [integral_sub h123 h4, integral_add h12 h3, integral_sub i1 i2, integral_const_mul,
        integral_const_mul, smul_eq_mul, smul_eq_mul]
    have hzero : ∀ y, f1 y - f2 y + I * f3 y - I * f4 y = 0 := by
      intro y
      have hCG := Complex.integral_boundary_rect_eq_zero_of_differentiableOn (fun s => v s y) z w'
        ((hhol y).mono hrect)
      simp only [smul_eq_mul] at hCG
      simp only [hf1, hf2, hf3, hf4]
      have : ((∫ x in z.re..w'.re, v ((x : ℂ) + z.im * I) y) - (∫ x in z.re..w'.re, v ((x : ℂ) + w'.im * I) y) +
          I * (∫ t in z.im..w'.im, v ((w'.re : ℂ) + t * I) y) - I * (∫ t in z.im..w'.im, v ((z.re : ℂ) + t * I) y)) * w y
          = 0 := by
        rw [hCG, zero_mul]
      rw [← this]
      ring
    change (∫ y, f1 y ∂μ) - (∫ y, f2 y ∂μ) + I • (∫ y, f3 y ∂μ) - I • (∫ y, f4 y ∂μ) = 0
    rw [← hsum]
    simp only [hzero, integral_zero]
  exact ((Complex.isConservativeOn_and_continuousOn_iff_isDifferentiableOn hU).mp ⟨hcons, hcont⟩)

end S_Complex_differentiableOn_integral_mul_of_memLp_two_of_tendsto_eLpNorm_of_forall_differentiableOn
end P2MW

-- merged from Theorems/Thm_Complex_differentiableOn_integral_mul_of_memLp_two_of_tendsto_eLpNorm_of_forall_differentiableOn.lean
section
set_option autoImplicit false

theorem Complex.differentiableOn_integral_mul_of_memLp_two_of_tendsto_eLpNorm_of_forall_differentiableOn
    {Y : Type*} [MeasurableSpace Y] (μ : MeasureTheory.Measure Y) [MeasureTheory.SFinite μ]
    {U : Set ℂ} (hU : IsOpen U)
    (v : ℂ → Y → ℂ) (w : Y → ℂ)
    (hw : MeasureTheory.MemLp w 2 μ)
    (hvm : ∀ z ∈ U, Measurable (v z))
    (hv : ∀ z ∈ U, MeasureTheory.MemLp (v z) 2 μ)
    (hvc : ∀ z₀ ∈ U, Filter.Tendsto (fun z => MeasureTheory.eLpNorm (v z - v z₀) 2 μ)
      (nhdsWithin z₀ U) (nhds 0))
    (hhol : ∀ y : Y, DifferentiableOn ℂ (fun z => v z y) U) :
    DifferentiableOn ℂ (fun z => ∫ y, v z y * w y ∂μ) U := by p2m_exact_reverting @_root_.P2MW.S_Complex_differentiableOn_integral_mul_of_memLp_two_of_tendsto_eLpNorm_of_forall_differentiableOn.solution

end
