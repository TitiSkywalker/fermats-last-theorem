import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Completion
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Profinite
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_exists_continuous_hasCompactSupport_forall_integral_subgroup_mul_eq_one_of_isInvInvariant

set_option autoImplicit false

open MeasureTheory TopologicalSpace Filter Set
open scoped ENNReal NNReal Topology Pointwise

namespace P2mBruhat

variable {T : Type*} [Group T] [TopologicalSpace T] [IsTopologicalGroup T] [LocallyCompactSpace T]
  [SecondCountableTopology T] [MeasurableSpace T] [BorelSpace T]
  (S : Subgroup T) (hS : IsClosed (S : Set T)) [MeasurableSpace S] [BorelSpace S]
  (τS : Measure S) [τS.IsHaarMeasure] [τS.IsInvInvariant]

theorem fibre_continuous (ψ : T → ℝ) (hψ : Continuous ψ) (t : T) : Continuous fun s : S => ψ ((s : T) * t) :=
  hψ.comp (continuous_subtype_val.mul continuous_const)

include hS in
theorem fibre_hasCompactSupport (ψ : T → ℝ) (hψ : Continuous ψ) (hψc : HasCompactSupport ψ) (t : T) :
    HasCompactSupport fun s : S => ψ ((s : T) * t) := by

  let K : Set T := (fun x => x * t⁻¹) '' tsupport ψ
  have hKc : IsCompact K := hψc.image (continuous_mul_right t⁻¹)
  have hKcl : IsClosed K := by
    have : K = (Homeomorph.mulRight t⁻¹) '' tsupport ψ := rfl
    rw [this]
    exact (Homeomorph.mulRight t⁻¹).isClosed_image.2 (isClosed_tsupport ψ)
  have hpre : IsCompact ((Subtype.val : S → T) ⁻¹' K) := hS.isClosedEmbedding_subtypeVal.isCompact_preimage hKc
  have hprecl : IsClosed ((Subtype.val : S → T) ⁻¹' K) := hKcl.preimage continuous_subtype_val
  refine IsCompact.of_isClosed_subset hpre isClosed_closure ?_
  refine closure_minimal (fun s hs => ?_) hprecl
  have hst : (s : T) * t ∈ tsupport ψ := subset_tsupport _ hs
  exact ⟨(s : T) * t, hst, by simp⟩

noncomputable def mass (ψ : T → ℝ) (t : T) : ℝ := ∫ s : S, ψ ((s : T) * t) ∂τS

include hS in
theorem mass_pos (ψ : T → ℝ) (hψ : Continuous ψ) (hψc : HasCompactSupport ψ) (hψ0 : ∀ x, 0 ≤ ψ x)
    (t : T) (s₀ : S) (h1 : ψ ((s₀ : T) * t) ≠ 0) : 0 < mass S τS ψ t :=
  (fibre_continuous S ψ hψ t).integral_pos_of_hasCompactSupport_nonneg_nonzero
    (fibre_hasCompactSupport S hS ψ hψ hψc t) (fun s => hψ0 _) h1

omit [LocallyCompactSpace T] [SecondCountableTopology T] [MeasurableSpace T] [BorelSpace T] in
theorem mass_mul_left (ψ : T → ℝ) (s' : S) (t : T) : mass S τS ψ ((s' : T) * t) = mass S τS ψ t := by
  unfold mass
  haveI : τS.IsMulRightInvariant := by
    have h := (inferInstance : (τS.inv).IsMulRightInvariant)
    rwa [Measure.inv_eq_self] at h
  have h := integral_mul_right_eq_self (μ := τS) (fun s : S => ψ ((s : T) * t)) s'
  simp only [Subgroup.coe_mul, mul_assoc] at h
  exact h

omit [τS.IsInvInvariant] in
include hS in

theorem mass_continuous (ψ : T → ℝ) (hψ : Continuous ψ) (hψc : HasCompactSupport ψ) (hψ1 : ∀ x, |ψ x| ≤ 1) :
    Continuous (mass S τS ψ) := by
  haveI : LocallyCompactSpace S := hS.isClosedEmbedding_subtypeVal.locallyCompactSpace
  refine continuous_iff_continuousAt.2 fun t₀ => ?_
  obtain ⟨N, hNc, hN⟩ := exists_compact_mem_nhds t₀

  let L : Set T := tsupport ψ * N⁻¹
  have hLc : IsCompact L := hψc.mul hNc.inv
  have hpre : IsCompact ((Subtype.val : S → T) ⁻¹' L) := hS.isClosedEmbedding_subtypeVal.isCompact_preimage hLc
  obtain ⟨V, hVo, hLV, hVc⟩ := exists_isOpen_superset_and_isCompact_closure hpre
  have hVfin : τS V < ∞ := (measure_mono subset_closure).trans_lt hVc.measure_lt_top
  refine continuousAt_of_dominated (bound := V.indicator fun _ => (1 : ℝ)) ?_ ?_ ?_ ?_
  · exact Eventually.of_forall fun t => (fibre_continuous S ψ hψ t).aestronglyMeasurable
  · filter_upwards [hN] with t ht
    refine Eventually.of_forall fun s => ?_
    by_cases hs : ψ ((s : T) * t) = 0
    · rw [hs, norm_zero]
      exact Set.indicator_nonneg (fun _ _ => zero_le_one) _
    · have hmem : s ∈ V := by
        apply hLV
        have hst : (s : T) * t ∈ tsupport ψ := subset_tsupport _ hs
        exact Set.mem_mul.2 ⟨(s : T) * t, hst, t⁻¹, Set.inv_mem_inv.2 ht, by simp⟩
      rw [Set.indicator_of_mem hmem, Real.norm_eq_abs]
      exact hψ1 _
  · exact (integrableOn_const hVfin.ne).integrable_indicator hVo.measurableSet
  · exact Eventually.of_forall fun s => (hψ.comp (continuous_const.mul continuous_id)).continuousAt

end P2mBruhat

theorem solution
    {T : Type*} [Group T] [TopologicalSpace T] [IsTopologicalGroup T] [LocallyCompactSpace T]
    [SecondCountableTopology T] [MeasurableSpace T] [BorelSpace T]
    (S : Subgroup T) (hS : IsClosed (S : Set T)) [MeasurableSpace S] [BorelSpace S]
    (τS : Measure S) [τS.IsHaarMeasure] [τS.IsInvInvariant]
    (C : Set T) (hC : IsCompact C) (hSC : ∀ t : T, ∃ s : S, ∃ c ∈ C, t = (s : T) * c) :
    ∃ β : T → ℝ, Continuous β ∧ HasCompactSupport β ∧ (∀ t, 0 ≤ β t) ∧
      ∀ t : T, ∫ s : S, β ((s : T) * t) ∂τS = 1 := by

  obtain ⟨ψ, hψC, -, hψc, hψ01⟩ := exists_continuous_one_zero_of_isCompact hC isClosed_empty (Set.disjoint_empty C)
  have hψ0 : ∀ x, 0 ≤ ψ x := fun x => (hψ01 x).1
  have hψ1 : ∀ x, |ψ x| ≤ 1 := fun x => by rw [abs_of_nonneg (hψ0 x)]; exact (hψ01 x).2
  set m := P2mBruhat.mass S τS ψ with hm
  have hmpos : ∀ t, 0 < m t := by
    intro t
    obtain ⟨s₀, c, hc, rfl⟩ := hSC t
    refine P2mBruhat.mass_pos S hS τS ψ ψ.continuous hψc hψ0 _ s₀⁻¹ ?_
    rw [Subgroup.coe_inv, inv_mul_cancel_left, hψC hc]
    exact one_ne_zero
  have hmcont : Continuous m := P2mBruhat.mass_continuous S hS τS ψ ψ.continuous hψc hψ1
  refine ⟨fun t => ψ t / m t, ψ.continuous.div hmcont (fun t => (hmpos t).ne'), ?_, fun t => div_nonneg (hψ0 t) (hmpos t).le, fun t => ?_⟩
  · exact hψc.mono (fun x hx => by
      rw [Function.mem_support] at hx ⊢
      exact fun h0 => hx (by rw [h0, zero_div]))
  ·
    have hinv : ∀ s : S, m ((s : T) * t) = m t := fun s => P2mBruhat.mass_mul_left S τS ψ s t
    simp_rw [hinv]
    rw [integral_div, div_eq_one_iff_eq (hmpos t).ne']
    rfl

end S_MeasureTheory_exists_continuous_hasCompactSupport_forall_integral_subgroup_mul_eq_one_of_isInvInvariant
end P2MW

-- merged from Theorems/Thm_MeasureTheory_exists_continuous_hasCompactSupport_forall_integral_subgroup_mul_eq_one_of_isInvInvariant.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.exists_continuous_hasCompactSupport_forall_integral_subgroup_mul_eq_one_of_isInvInvariant
    {T : Type*} [Group T] [TopologicalSpace T] [IsTopologicalGroup T] [LocallyCompactSpace T]
    [SecondCountableTopology T] [MeasurableSpace T] [BorelSpace T]
    (S : Subgroup T) (hS : IsClosed (S : Set T)) [MeasurableSpace S] [BorelSpace S]
    (τS : Measure S) [τS.IsHaarMeasure] [τS.IsInvInvariant]
    (C : Set T) (hC : IsCompact C) (hSC : ∀ t : T, ∃ s : S, ∃ c ∈ C, t = (s : T) * c) :
    ∃ β : T → ℝ, Continuous β ∧ HasCompactSupport β ∧ (∀ t, 0 ≤ β t) ∧
      ∀ t : T, ∫ s : S, β ((s : T) * t) ∂τS = 1 := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_exists_continuous_hasCompactSupport_forall_integral_subgroup_mul_eq_one_of_isInvInvariant.solution

end
