import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Sub.Prod
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Integral.Layercake
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.NormLeOne
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.FundamentalCone
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.PolarCoord
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_mixedEmbedding_fundamentalCone_setLIntegral_inv_norm_eq_volume_normLeOne_mul_log

set_option autoImplicit false

p2m_open "MeasureTheory NumberField P2MW.S_NumberField_mixedEmbedding_fundamentalCone_setLIntegral_inv_norm_eq_volume_normLeOne_mul_log.NumberField NumberField.mixedEmbedding P2MW.S_NumberField_mixedEmbedding_fundamentalCone_setLIntegral_inv_norm_eq_volume_normLeOne_mul_log.NumberField.mixedEmbedding NumberField.mixedEmbedding.fundamentalCone P2MW.S_NumberField_mixedEmbedding_fundamentalCone_setLIntegral_inv_norm_eq_volume_normLeOne_mul_log.NumberField.mixedEmbedding.fundamentalCone"
open scoped ENNReal Pointwise Classical

noncomputable section

namespace NumberField
p2m_export "NumberField" "mixedEmbedding.fundamentalCone mixedEmbedding.fundamentalCone.normLeOne mixedEmbedding mixedEmbedding.continuous_norm mixedEmbedding.norm mixedEmbedding.norm_smul mixedEmbedding.finrank mixedEmbedding.norm_nonneg"
namespace mixedEmbedding
p2m_export "NumberField.mixedEmbedding" "fundamentalCone fundamentalCone.normLeOne mixedSpace measurableSet_fundamentalCone norm_smul"
namespace fundamentalCone
p2m_export "NumberField.mixedEmbedding.fundamentalCone" "mem_normLeOne normLeOne isBounded_normLeOne smul_mem_iff_mem norm_pos_of_mem"
namespace ConeSlab
p2m_open "NumberField.mixedEmbedding.fundamentalCone NumberField.mixedEmbedding NumberField"

variable (K : Type) [Field K] [NumberField K]

theorem volume_normLeOne_ne_top : volume (normLeOne K) ≠ ⊤ :=
  (isBounded_normLeOne K).measure_lt_top.ne

theorem finrank_pos' : 0 < Module.finrank ℚ K := Module.finrank_pos

theorem inter_norm_le_eq_smul {T : ℝ} (hT : 0 < T) :
    fundamentalCone K ∩ {x | mixedEmbedding.norm x ≤ T} =
      (T ^ ((Module.finrank ℚ K : ℝ)⁻¹)) • normLeOne K := by
  set r : ℝ := T ^ ((Module.finrank ℚ K : ℝ)⁻¹) with hr
  have hrpos : 0 < r := Real.rpow_pos_of_pos hT _
  have hrn : r ^ Module.finrank ℚ K = T := Real.rpow_inv_natCast_pow hT.le (finrank_pos' K).ne'
  ext x
  rw [Set.mem_smul_set_iff_inv_smul_mem₀ hrpos.ne', mem_normLeOne, smul_mem_iff_mem (inv_ne_zero hrpos.ne'),
    mixedEmbedding.norm_smul, abs_of_pos (inv_pos.2 hrpos), inv_pow, hrn, Set.mem_inter_iff, Set.mem_setOf_eq,
    inv_mul_le_iff₀ hT, mul_one]

theorem volume_inter_norm_le {T : ℝ} (hT : 0 < T) :
    volume (fundamentalCone K ∩ {x | mixedEmbedding.norm x ≤ T}) = ENNReal.ofReal T * volume (normLeOne K) := by
  rw [inter_norm_le_eq_smul K hT, Measure.addHaar_smul, mixedEmbedding.finrank,
    abs_of_nonneg (pow_nonneg (Real.rpow_nonneg hT.le _) _),
    Real.rpow_inv_natCast_pow hT.le (finrank_pos' K).ne']

theorem volume_inter_norm_lt {T : ℝ} (hT : 0 < T) :
    volume (fundamentalCone K ∩ {x | mixedEmbedding.norm x < T}) = ENNReal.ofReal T * volume (normLeOne K) := by

  set s : ℕ → Set (mixedSpace K) := fun k =>
    fundamentalCone K ∩ {x | mixedEmbedding.norm x ≤ T * (1 - 1 / ((k : ℝ) + 2))} with hs
  have hc : ∀ k : ℕ, 0 < 1 - 1 / ((k : ℝ) + 2) := fun k => by
    have : (1 : ℝ) / ((k : ℝ) + 2) < 1 := by
      rw [div_lt_one (by positivity)]; linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
    linarith
  have hmono : Monotone s := by
    intro k l hkl x hx
    have h1 : (1 : ℝ) / ((l : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hkl 2)
    refine ⟨hx.1, ?_⟩
    have hx2 : mixedEmbedding.norm x ≤ T * (1 - 1 / ((k : ℝ) + 2)) := hx.2
    show mixedEmbedding.norm x ≤ T * (1 - 1 / ((l : ℝ) + 2))
    nlinarith
  have hunion : (⋃ k, s k) = fundamentalCone K ∩ {x | mixedEmbedding.norm x < T} := by
    ext x
    simp only [Set.mem_iUnion, Set.mem_inter_iff, Set.mem_setOf_eq, hs]
    constructor
    · rintro ⟨k, hx, hle⟩
      refine ⟨hx, lt_of_le_of_lt hle ?_⟩
      have : T * (1 - 1 / ((k : ℝ) + 2)) < T * 1 :=
        mul_lt_mul_of_pos_left (by linarith [one_div_pos.2 (by positivity : (0 : ℝ) < (k : ℝ) + 2)]) hT
      simpa using this
    · rintro ⟨hx, hlt⟩

      have hq : 0 < 1 - mixedEmbedding.norm x / T := by
        rw [sub_pos, div_lt_one hT]; exact hlt
      obtain ⟨k, hk⟩ := exists_nat_gt (1 / (1 - mixedEmbedding.norm x / T))
      refine ⟨k, hx, ?_⟩
      have hk2 : 1 / (1 - mixedEmbedding.norm x / T) < (k : ℝ) + 2 := by linarith
      have h3 : 1 / ((k : ℝ) + 2) < 1 - mixedEmbedding.norm x / T := by
        rw [one_div_lt (by positivity) hq]; exact hk2
      have h4 : mixedEmbedding.norm x / T < 1 - 1 / ((k : ℝ) + 2) := by linarith
      rw [div_lt_iff₀ hT] at h4
      linarith
  have h1 : Filter.Tendsto (volume ∘ s) Filter.atTop (nhds (volume (⋃ k, s k))) :=
    tendsto_measure_iUnion_atTop hmono
  have h2 : Filter.Tendsto (volume ∘ s) Filter.atTop (nhds (ENNReal.ofReal T * volume (normLeOne K))) := by
    have heq : (volume ∘ s) = fun k : ℕ =>
        ENNReal.ofReal (T * (1 - 1 / ((k : ℝ) + 2))) * volume (normLeOne K) := by
      funext k
      exact volume_inter_norm_le K (mul_pos hT (hc k))
    rw [heq]
    refine ENNReal.Tendsto.mul_const (ENNReal.tendsto_ofReal ?_) (Or.inr (volume_normLeOne_ne_top K))
    have : Filter.Tendsto (fun k : ℕ => T * (1 - 1 / ((k : ℝ) + 2))) Filter.atTop (nhds (T * (1 - 0))) := by
      refine tendsto_const_nhds.mul (tendsto_const_nhds.sub ?_)
      have h := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
      have h' : Filter.Tendsto (fun k : ℕ => (1 : ℝ) / (((k + 1 : ℕ) : ℝ) + 1)) Filter.atTop (nhds 0) :=
        h.comp (Filter.tendsto_add_atTop_nat 1)
      refine h'.congr fun k => ?_
      push_cast; ring_nf
    simpa using this
  rw [← hunion]
  exact tendsto_nhds_unique h1 h2

theorem volume_slab_inter_norm_lt {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) {t : ℝ} (ht : 0 < t) :
    volume (fundamentalCone K ∩ {x | mixedEmbedding.norm x ∈ Set.Icc a b} ∩
        {x | mixedEmbedding.norm x < t⁻¹}) =
      ENNReal.ofReal (min b t⁻¹ - a) * volume (normLeOne K) := by
  have hV := volume_normLeOne_ne_top K
  rcases le_or_gt t⁻¹ a with h1 | h1
  ·
    have hset : fundamentalCone K ∩ {x | mixedEmbedding.norm x ∈ Set.Icc a b} ∩
        {x | mixedEmbedding.norm x < t⁻¹} = ∅ := by
      ext x
      simp only [Set.mem_inter_iff, Set.mem_setOf_eq, Set.mem_Icc, Set.mem_empty_iff_false, iff_false]
      rintro ⟨⟨-, hax, -⟩, hlt⟩
      linarith
    have hle : min b t⁻¹ - a ≤ 0 := by
      have := min_le_right b t⁻¹; linarith
    rw [hset, measure_empty, ENNReal.ofReal_of_nonpos hle, zero_mul]
  ·
    have hsub : fundamentalCone K ∩ {x | mixedEmbedding.norm x < a} ⊆
        fundamentalCone K ∩ {x | mixedEmbedding.norm x ≤ b} ∩ {x | mixedEmbedding.norm x < t⁻¹} := by
      rintro x ⟨hx, hlt⟩
      exact ⟨⟨hx, le_trans (le_of_lt hlt) hab⟩, lt_trans hlt h1⟩
    have hset : fundamentalCone K ∩ {x | mixedEmbedding.norm x ∈ Set.Icc a b} ∩
        {x | mixedEmbedding.norm x < t⁻¹} =
        (fundamentalCone K ∩ {x | mixedEmbedding.norm x ≤ b} ∩ {x | mixedEmbedding.norm x < t⁻¹}) \
          (fundamentalCone K ∩ {x | mixedEmbedding.norm x < a}) := by
      ext x
      simp only [Set.mem_inter_iff, Set.mem_setOf_eq, Set.mem_Icc, Set.mem_diff, not_and, not_lt]
      constructor
      · rintro ⟨⟨hx, hax, hxb⟩, hlt⟩
        exact ⟨⟨⟨hx, hxb⟩, hlt⟩, fun _ => hax⟩
      · rintro ⟨⟨⟨hx, hxb⟩, hlt⟩, h⟩
        exact ⟨⟨hx, h hx, hxb⟩, hlt⟩
    have hmeasN : Measurable (mixedEmbedding.norm : mixedSpace K → ℝ) := (mixedEmbedding.continuous_norm K).measurable
    have hmeas_a : MeasurableSet (fundamentalCone K ∩ {x | mixedEmbedding.norm x < a}) :=
      (measurableSet_fundamentalCone K).inter (measurableSet_lt hmeasN measurable_const)
    have hfin_a : volume (fundamentalCone K ∩ {x | mixedEmbedding.norm x < a}) ≠ ⊤ := by
      rw [volume_inter_norm_lt K ha]
      exact ENNReal.mul_ne_top ENNReal.ofReal_ne_top hV
    rw [hset, measure_diff hsub hmeas_a.nullMeasurableSet hfin_a, volume_inter_norm_lt K ha]

    have hbig : volume (fundamentalCone K ∩ {x | mixedEmbedding.norm x ≤ b} ∩ {x | mixedEmbedding.norm x < t⁻¹}) =
        ENNReal.ofReal (min b t⁻¹) * volume (normLeOne K) := by
      rcases le_or_gt t⁻¹ b with h2 | h2
      · have : fundamentalCone K ∩ {x | mixedEmbedding.norm x ≤ b} ∩ {x | mixedEmbedding.norm x < t⁻¹} =
            fundamentalCone K ∩ {x | mixedEmbedding.norm x < t⁻¹} := by
          ext x
          simp only [Set.mem_inter_iff, Set.mem_setOf_eq]
          exact ⟨fun h => ⟨h.1.1, h.2⟩, fun h => ⟨⟨h.1, le_trans h.2.le h2⟩, h.2⟩⟩
        rw [this, volume_inter_norm_lt K (inv_pos.2 ht), min_eq_right h2]
      · have : fundamentalCone K ∩ {x | mixedEmbedding.norm x ≤ b} ∩ {x | mixedEmbedding.norm x < t⁻¹} =
            fundamentalCone K ∩ {x | mixedEmbedding.norm x ≤ b} := by
          ext x
          simp only [Set.mem_inter_iff, Set.mem_setOf_eq]
          exact ⟨fun h => h.1, fun h => ⟨h, lt_of_le_of_lt h.2 h2⟩⟩
        rw [this, volume_inter_norm_le K (lt_of_lt_of_le ha hab), min_eq_left h2.le]
    rw [hbig]
    have hmin : a ≤ min b t⁻¹ := le_min hab h1.le
    rw [ENNReal.ofReal_sub _ ha.le]
    rcases eq_or_lt_of_le hmin with heq | hlt
    · rw [← heq, tsub_self, tsub_self, zero_mul]
    · rw [ENNReal.sub_mul fun _ _ => hV]

theorem lintegral_ofReal_min_sub {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) :
    ∫⁻ t in Set.Ioi (0 : ℝ), ENNReal.ofReal (min b t⁻¹ - a) = ENNReal.ofReal (Real.log (b / a)) := by
  have hb : 0 < b := lt_of_lt_of_le ha hab
  have hba : b⁻¹ ≤ a⁻¹ := inv_anti₀ ha hab

  have hsplit : Set.Ioi (0 : ℝ) = (Set.Ioc 0 b⁻¹ ∪ Set.Ioc b⁻¹ a⁻¹) ∪ Set.Ioi a⁻¹ := by
    rw [Set.Ioc_union_Ioc_eq_Ioc (inv_pos.2 hb).le hba, Set.Ioc_union_Ioi_eq_Ioi (inv_pos.2 ha).le]
  rw [hsplit, lintegral_union measurableSet_Ioi, lintegral_union measurableSet_Ioc]
  rotate_left
  · exact Set.Ioc_disjoint_Ioc_of_le le_rfl
  · rw [Set.disjoint_left]
    rintro t (⟨-, ht⟩ | ⟨-, ht⟩) ht'
    · exact absurd (lt_of_le_of_lt (le_trans ht hba) ht') (lt_irrefl _)
    · exact absurd (lt_of_le_of_lt ht ht') (lt_irrefl _)

  have h1 : ∫⁻ t in Set.Ioc (0 : ℝ) b⁻¹, ENNReal.ofReal (min b t⁻¹ - a) =
      ENNReal.ofReal ((b - a) * b⁻¹) := by
    rw [setLIntegral_congr_fun measurableSet_Ioc
      (fun t ht => by rw [min_eq_left ((le_inv_comm₀ ht.1 hb).1 ht.2)] :
        ∀ t ∈ Set.Ioc (0 : ℝ) b⁻¹, ENNReal.ofReal (min b t⁻¹ - a) = ENNReal.ofReal (b - a)),
      setLIntegral_const, Real.volume_Ioc, sub_zero, ← ENNReal.ofReal_mul (by linarith), mul_comm]

  have h2 : ∫⁻ t in Set.Ioc b⁻¹ a⁻¹, ENNReal.ofReal (min b t⁻¹ - a) =
      ENNReal.ofReal (Real.log (a⁻¹ / b⁻¹) - a * (a⁻¹ - b⁻¹)) := by
    have hcongr : ∀ t ∈ Set.Ioc b⁻¹ a⁻¹, ENNReal.ofReal (min b t⁻¹ - a) = ENNReal.ofReal (t⁻¹ - a) := by
      intro t ht
      have htpos : 0 < t := lt_trans (inv_pos.2 hb) ht.1
      rw [min_eq_right ((inv_lt_comm₀ hb htpos).1 ht.1).le]
    rw [setLIntegral_congr_fun measurableSet_Ioc hcongr]
    have hint : IntegrableOn (fun t : ℝ => t⁻¹ - a) (Set.Ioc b⁻¹ a⁻¹) volume := by
      refine (ContinuousOn.integrableOn_Icc ?_).mono_set Set.Ioc_subset_Icc_self
      exact (continuousOn_inv₀.mono fun t ht => (lt_of_lt_of_le (inv_pos.2 hb) ht.1).ne').sub
        continuousOn_const
    have hnn : 0 ≤ᵐ[volume.restrict (Set.Ioc b⁻¹ a⁻¹)] fun t : ℝ => t⁻¹ - a := by
      rw [Filter.EventuallyLE, ae_restrict_iff' measurableSet_Ioc]
      refine Filter.Eventually.of_forall fun t ht => ?_
      have htpos : 0 < t := lt_trans (inv_pos.2 hb) ht.1
      have : a ≤ t⁻¹ := (le_inv_comm₀ htpos ha).1 ht.2
      simpa using this
    rw [← ofReal_integral_eq_lintegral_ofReal hint hnn]
    congr 1
    have hii : IntervalIntegrable (fun x : ℝ => x⁻¹) volume b⁻¹ a⁻¹ := by
      refine intervalIntegral.intervalIntegrable_inv (f := fun x : ℝ => x) (fun t ht => ?_) continuousOn_id
      rw [Set.uIcc_of_le hba] at ht
      exact (lt_of_lt_of_le (inv_pos.2 hb) ht.1).ne'
    have hI : ∫ x : ℝ in b⁻¹..a⁻¹, (x⁻¹ - a) = Real.log (a⁻¹ / b⁻¹) - a * (a⁻¹ - b⁻¹) := by
      rw [intervalIntegral.integral_sub hii intervalIntegrable_const, integral_inv_of_pos (inv_pos.2 hb) (inv_pos.2 ha),
        intervalIntegral.integral_const, smul_eq_mul]
      ring
    rw [← intervalIntegral.integral_of_le hba, hI]

  have h3 : ∫⁻ t in Set.Ioi a⁻¹, ENNReal.ofReal (min b t⁻¹ - a) = 0 := by
    rw [setLIntegral_congr_fun measurableSet_Ioi
      (fun t ht => by
        have htpos : 0 < t := lt_trans (inv_pos.2 ha) ht
        have : t⁻¹ < a := (inv_lt_comm₀ htpos ha).2 ht
        exact ENNReal.ofReal_of_nonpos (by have := min_le_right b t⁻¹; linarith) :
        ∀ t ∈ Set.Ioi a⁻¹, ENNReal.ofReal (min b t⁻¹ - a) = 0),
      lintegral_zero]
  rw [h1, h2, h3, add_zero, ← ENNReal.ofReal_add (by
      exact mul_nonneg (by linarith) (inv_pos.2 hb).le) (by
      have := Real.one_sub_inv_le_log_of_pos (div_pos hb ha)
      rw [inv_div] at this
      have e1 : Real.log (a⁻¹ / b⁻¹) = Real.log (b / a) := by rw [inv_div_inv]
      have e2 : a * (a⁻¹ - b⁻¹) = 1 - a / b := by field_simp
      rw [e1, e2]; linarith)]
  congr 1
  have e1 : Real.log (a⁻¹ / b⁻¹) = Real.log (b / a) := by rw [inv_div_inv]
  rw [e1]
  field_simp
  ring

theorem main {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) :
    ∫⁻ x in fundamentalCone K ∩ {x | mixedEmbedding.norm x ∈ Set.Icc a b},
        ENNReal.ofReal (mixedEmbedding.norm x)⁻¹ =
      volume (normLeOne K) * ENNReal.ofReal (Real.log (b / a)) := by
  set S : Set (mixedSpace K) := fundamentalCone K ∩ {x | mixedEmbedding.norm x ∈ Set.Icc a b} with hS
  have hmeasN : Measurable (mixedEmbedding.norm : mixedSpace K → ℝ) := (mixedEmbedding.continuous_norm K).measurable
  have hf : AEMeasurable (fun x : mixedSpace K => (mixedEmbedding.norm x)⁻¹) (volume.restrict S) :=
    hmeasN.inv.aemeasurable
  have hnn : 0 ≤ᵐ[volume.restrict S] fun x : mixedSpace K => (mixedEmbedding.norm x)⁻¹ :=
    Filter.Eventually.of_forall fun x => inv_nonneg.2 (mixedEmbedding.norm_nonneg x)
  rw [lintegral_eq_lintegral_meas_lt _ hnn hf]
  have hpiece : ∀ t ∈ Set.Ioi (0 : ℝ),
      (volume.restrict S) {x : mixedSpace K | t < (mixedEmbedding.norm x)⁻¹} =
        ENNReal.ofReal (min b t⁻¹ - a) * volume (normLeOne K) := by
    intro t ht
    rw [Measure.restrict_apply (show MeasurableSet {x : mixedSpace K | t < (mixedEmbedding.norm x)⁻¹} from
      measurableSet_lt measurable_const hmeasN.inv)]
    have hset : {x : mixedSpace K | t < (mixedEmbedding.norm x)⁻¹} ∩ S =
        fundamentalCone K ∩ {x | mixedEmbedding.norm x ∈ Set.Icc a b} ∩ {x | mixedEmbedding.norm x < t⁻¹} := by
      ext x
      simp only [Set.mem_inter_iff, Set.mem_setOf_eq, hS]
      constructor
      · rintro ⟨hlt, hx, hab'⟩
        refine ⟨⟨hx, hab'⟩, ?_⟩
        rwa [lt_inv_comm₀ ht (norm_pos_of_mem hx)] at hlt
      · rintro ⟨⟨hx, hab'⟩, hlt⟩
        refine ⟨?_, hx, hab'⟩
        rwa [lt_inv_comm₀ ht (norm_pos_of_mem hx)]
    rw [hset, volume_slab_inter_norm_lt K ha hab ht]
  rw [setLIntegral_congr_fun measurableSet_Ioi hpiece, lintegral_mul_const _ (by
      exact (Measurable.ennreal_ofReal ((measurable_const.min measurable_inv).sub measurable_const))),
    lintegral_ofReal_min_sub ha hab, mul_comm]

end NumberField.mixedEmbedding.fundamentalCone.ConeSlab

end

theorem solution
    (K : Type) [Field K] [NumberField K] (a b : ℝ) (ha : 0 < a) (hab : a ≤ b) :
    ∫⁻ x in NumberField.mixedEmbedding.fundamentalCone K ∩
        {x | NumberField.mixedEmbedding.norm x ∈ Set.Icc a b},
        ENNReal.ofReal (NumberField.mixedEmbedding.norm x)⁻¹ =
      MeasureTheory.volume (NumberField.mixedEmbedding.fundamentalCone.normLeOne K) *
        ENNReal.ofReal (Real.log (b / a)) :=
  NumberField.mixedEmbedding.fundamentalCone.ConeSlab.main K ha hab

end S_NumberField_mixedEmbedding_fundamentalCone_setLIntegral_inv_norm_eq_volume_normLeOne_mul_log
end P2MW

-- merged from Theorems/Thm_NumberField_mixedEmbedding_fundamentalCone_setLIntegral_inv_norm_eq_volume_normLeOne_mul_log.lean
section
set_option autoImplicit false

open MeasureTheory NumberField NumberField.mixedEmbedding
open scoped Classical

theorem NumberField.mixedEmbedding.fundamentalCone.setLIntegral_inv_norm_eq_volume_normLeOne_mul_log
    (K : Type) [Field K] [NumberField K] (a b : ℝ) (ha : 0 < a) (hab : a ≤ b) :
    ∫⁻ x in NumberField.mixedEmbedding.fundamentalCone K ∩
        {x | NumberField.mixedEmbedding.norm x ∈ Set.Icc a b},
        ENNReal.ofReal (NumberField.mixedEmbedding.norm x)⁻¹ =
      volume (NumberField.mixedEmbedding.fundamentalCone.normLeOne K) * ENNReal.ofReal (Real.log (b / a)) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_mixedEmbedding_fundamentalCone_setLIntegral_inv_norm_eq_volume_normLeOne_mul_log.solution

end
