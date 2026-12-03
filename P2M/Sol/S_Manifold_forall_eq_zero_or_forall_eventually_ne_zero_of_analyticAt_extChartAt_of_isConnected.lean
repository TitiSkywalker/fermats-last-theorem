import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.IsManifold.ExtChartAt
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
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
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.Sheaves.Init
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.Module.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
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
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.IsManifold.Basic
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.MetricSpace.Bilipschitz
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Profinite
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Manifold_forall_eq_zero_or_forall_eventually_ne_zero_of_analyticAt_extChartAt_of_isConnected

set_option autoImplicit false

open scoped Manifold ContDiff Topology
open Filter Set

namespace IDRS

theorem nhdsNE_neBot {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] (z : M) : (𝓝[≠] z).NeBot := by
  set e := extChartAt 𝓘(ℂ, ℂ) z with he
  have hc : ContinuousAt e.symm (e z) := continuousAt_extChartAt_symm z
  have htgt : e.target ∈ 𝓝 (e z) := extChartAt_target_mem_nhds z
  have ht : Tendsto e.symm (𝓝[≠] (e z)) (𝓝[≠] z) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have h1 : Tendsto e.symm (𝓝 (e z)) (𝓝 (e.symm (e z))) := hc.tendsto
      rw [extChartAt_to_inv] at h1
      exact h1.mono_left nhdsWithin_le_nhds
    · refine eventually_nhdsWithin_iff.2 ?_
      filter_upwards [htgt] with y hyt hne
      intro heq
      apply hne
      calc y = e (e.symm y) := (e.right_inv hyt).symm
        _ = e z := by rw [show e.symm y = z from heq]
  exact ht.neBot

theorem isOpen_setOf_eventually_nhdsNE {M : Type*} [TopologicalSpace M] [T1Space M] (g : M → ℂ) :
    IsOpen {x : M | ∀ᶠ y in 𝓝[≠] x, g y ≠ 0} := by
  rw [isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨t, ht, hto, hxt⟩ := eventually_nhds_iff.1 (eventually_nhdsWithin_iff.1 hx)
  refine Filter.mem_of_superset (hto.mem_nhds hxt) fun x' hx't => ?_
  show ∀ᶠ y in 𝓝[≠] x', g y ≠ 0
  by_cases hxx : x' = x
  · subst hxx; exact hx
  · refine eventually_nhdsWithin_iff.2 ?_
    filter_upwards [hto.mem_nhds hx't, isOpen_compl_singleton.mem_nhds hxx] with y hyt hyx _
    exact ht y hyt hyx

end IDRS

theorem solution
    {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ, ℂ) ω M] [T2Space M]
    {W : Set M} (hW : IsOpen W) (hWc : IsConnected W) (g : M → ℂ)
    (hg : ∀ x ∈ W, AnalyticAt ℂ (fun z : ℂ => g ((extChartAt 𝓘(ℂ, ℂ) x).symm z)) (extChartAt 𝓘(ℂ, ℂ) x x)) :
    (∀ x ∈ W, g x = 0) ∨ (∀ x ∈ W, ∀ᶠ y in 𝓝[≠] x, g y ≠ 0) := by
  classical

  have key : ∀ x ∈ W, (∀ᶠ y in 𝓝 x, g y = 0) ∨ (∀ᶠ y in 𝓝[≠] x, g y ≠ 0) := by
    intro x hx
    set e := extChartAt 𝓘(ℂ, ℂ) x with he
    have hsrc : e.source ∈ 𝓝 x := extChartAt_source_mem_nhds x
    have hcont : ContinuousAt e x := continuousAt_extChartAt x
    rcases (hg x hx).eventually_eq_zero_or_eventually_ne_zero with h0 | h1
    · left
      have h0' : ∀ᶠ y in 𝓝 x, g (e.symm (e y)) = 0 := hcont.eventually h0
      filter_upwards [h0', hsrc] with y hy hys
      rwa [e.left_inv hys] at hy
    · right
      have ht : Tendsto e (𝓝[≠] x) (𝓝[≠] (e x)) := by
        refine tendsto_nhdsWithin_iff.2 ⟨hcont.tendsto.mono_left nhdsWithin_le_nhds, ?_⟩
        refine eventually_nhdsWithin_iff.2 ?_
        filter_upwards [hsrc] with y hys hyx
        intro heq
        apply hyx
        calc y = e.symm (e y) := (e.left_inv hys).symm
          _ = e.symm (e x) := by rw [show e y = e x from heq]
          _ = x := e.left_inv (mem_extChartAt_source x)
      have h1' : ∀ᶠ y in 𝓝[≠] x, g (e.symm (e y)) ≠ 0 := ht.eventually h1
      filter_upwards [h1', mem_nhdsWithin_of_mem_nhds hsrc] with y hy hys
      rwa [e.left_inv hys] at hy

  set u : Set M := {x | ∀ᶠ y in 𝓝 x, g y = 0} with hu
  set B : Set M := {x | ∀ᶠ y in 𝓝[≠] x, g y ≠ 0} with hB
  have huo : IsOpen u := isOpen_setOf_eventually_nhds
  have hBo : IsOpen B := IDRS.isOpen_setOf_eventually_nhdsNE g
  have hcover : W ⊆ u ∪ B := fun x hx => key x hx
  by_cases hWu : (W ∩ u).Nonempty
  · by_cases hWB : (W ∩ B).Nonempty
    ·
      obtain ⟨z, hzW, hzu, hzB⟩ := hWc.isPreconnected u B huo hBo hcover hWu hWB
      haveI := IDRS.nhdsNE_neBot z
      have hzu0 : ∀ᶠ y in 𝓝 z, g y = 0 := hzu
      have hzB0 : ∀ᶠ y in 𝓝[≠] z, g y ≠ 0 := hzB
      have hzu' : ∀ᶠ y in 𝓝[≠] z, g y = 0 := mem_nhdsWithin_of_mem_nhds hzu0
      obtain ⟨y, hy1, hy2⟩ := (hzB0.and hzu').exists
      exact (hy1 hy2).elim
    · left
      intro x hx
      have hxu : x ∈ u := by
        rcases key x hx with h | h
        · exact h
        · exact (hWB ⟨x, hx, h⟩).elim
      have hxu0 : ∀ᶠ y in 𝓝 x, g y = 0 := hxu
      exact hxu0.self_of_nhds
  · right
    intro x hx
    rcases key x hx with h | h
    · exact (hWu ⟨x, hx, h⟩).elim
    · exact h

end S_Manifold_forall_eq_zero_or_forall_eventually_ne_zero_of_analyticAt_extChartAt_of_isConnected
end P2MW

-- merged from Theorems/Thm_Manifold_forall_eq_zero_or_forall_eventually_ne_zero_of_analyticAt_extChartAt_of_isConnected.lean
section
set_option autoImplicit false

open scoped Manifold ContDiff Topology

theorem Manifold.forall_eq_zero_or_forall_eventually_ne_zero_of_analyticAt_extChartAt_of_isConnected
    {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ, ℂ) ω M] [T2Space M]
    {W : Set M} (hW : IsOpen W) (hWc : IsConnected W) (g : M → ℂ)
    (hg : ∀ x ∈ W, AnalyticAt ℂ (fun z : ℂ => g ((extChartAt 𝓘(ℂ, ℂ) x).symm z)) (extChartAt 𝓘(ℂ, ℂ) x x)) :
    (∀ x ∈ W, g x = 0) ∨ (∀ x ∈ W, ∀ᶠ y in 𝓝[≠] x, g y ≠ 0) := by p2m_exact_reverting @_root_.P2MW.S_Manifold_forall_eq_zero_or_forall_eventually_ne_zero_of_analyticAt_extChartAt_of_isConnected.solution

end
