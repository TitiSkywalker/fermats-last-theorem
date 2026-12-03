import Mathlib.Algebra.Category.BoolRing
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.SetTheory.ZFC.PSet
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Geometrically.Irreducible
import Mathlib.AlgebraicGeometry.Geometrically.Reduced
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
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
import Mathlib.Order.Category.BoolAlg
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_surjective_of_closedPoints_subset_range

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_surjective_of_closedPoints_subset_range.AlgebraicGeometry Topology"

universe u

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Surjective Scheme.Hom Scheme.Hom.isLocallyConstructible_image QuasiCompact Scheme LocallyOfFinitePresentation"
namespace SurjClosedPoints
p2m_open "AlgebraicGeometry"

section TopLemmas

variable {X : Type*} [TopologicalSpace X]

def FinLC (s : Set X) : Prop :=
  ∃ S : Set (Set X), S.Finite ∧ (∀ z ∈ S, IsLocallyClosed z) ∧ s = ⋃₀ S

theorem FinLC.of_isLocallyClosed {s : Set X} (hs : IsLocallyClosed s) : FinLC s :=
  ⟨{s}, Set.finite_singleton s, by simpa using hs, by simp⟩

theorem FinLC.union {s t : Set X} (hs : FinLC s) (ht : FinLC t) : FinLC (s ∪ t) := by
  obtain ⟨S, hSf, hSl, rfl⟩ := hs
  obtain ⟨T, hTf, hTl, rfl⟩ := ht
  refine ⟨S ∪ T, hSf.union hTf, ?_, (Set.sUnion_union S T).symm⟩
  rintro z (hz | hz)
  exacts [hSl z hz, hTl z hz]

theorem FinLC.inter {s t : Set X} (hs : FinLC s) (ht : FinLC t) : FinLC (s ∩ t) := by
  obtain ⟨S, hSf, hSl, rfl⟩ := hs
  obtain ⟨T, hTf, hTl, rfl⟩ := ht
  refine ⟨Set.image2 (· ∩ ·) S T, hSf.image2 _ hTf, ?_, ?_⟩
  · rintro z ⟨a, ha, b, hb, rfl⟩
    exact (hSl a ha).inter (hTl b hb)
  · ext x
    simp only [Set.mem_inter_iff, Set.mem_sUnion, Set.mem_image2, exists_exists_and_exists_and_eq_and]
    constructor
    · rintro ⟨⟨a, ha, hxa⟩, ⟨b, hb, hxb⟩⟩
      exact ⟨a, ha, b, hb, hxa, hxb⟩
    · rintro ⟨a, ha, b, hb, hxa, hxb⟩
      exact ⟨⟨a, ha, hxa⟩, ⟨b, hb, hxb⟩⟩

theorem finLC_and_compl_of_isConstructible {s : Set X} (hs : IsConstructible s) :
    FinLC s ∧ FinLC sᶜ := by
  induction hs using IsConstructible.empty_union_induction with
  | open_retrocompact U hU _ =>
    exact ⟨.of_isLocallyClosed hU.isLocallyClosed, .of_isLocallyClosed hU.isClosed_compl.isLocallyClosed⟩
  | union s _ t _ hs ht =>
    refine ⟨hs.1.union ht.1, ?_⟩
    rw [Set.compl_union]
    exact hs.2.inter ht.2
  | compl s _ hs =>
    rw [compl_compl]
    exact ⟨hs.2, hs.1⟩

theorem nonempty_inter_closedPoints_of_isConstructible [JacobsonSpace X] {s : Set X}
    (hs : IsConstructible s) (hne : s.Nonempty) : (s ∩ closedPoints X).Nonempty := by
  obtain ⟨S, -, hSl, rfl⟩ := (finLC_and_compl_of_isConstructible hs).1
  obtain ⟨x, z, hz, hxz⟩ := hne
  obtain ⟨y, hyz, hyc⟩ := nonempty_inter_closedPoints ⟨x, hxz⟩ (hSl z hz)
  exact ⟨y, ⟨z, hz, hyz⟩, hyc⟩

theorem nonempty_inter_closedPoints_of_isLocallyConstructible [JacobsonSpace X] {s : Set X}
    (hs : IsLocallyConstructible s) (hne : s.Nonempty) : (s ∩ closedPoints X).Nonempty := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨U, hUx, hUo, hUc⟩ := hs x
  haveI : JacobsonSpace U := .of_isOpenEmbedding hUo.isOpenEmbedding_subtypeVal
  have hxU : x ∈ U := mem_of_mem_nhds hUx
  obtain ⟨y, hys, hyc⟩ :=
    nonempty_inter_closedPoints_of_isConstructible hUc ⟨⟨x, hxU⟩, show (⟨x, hxU⟩ : U).1 ∈ s from hx⟩
  refine ⟨y.1, hys, ?_⟩
  have := hUo.isOpenEmbedding_subtypeVal.preimage_closedPoints (X := U) (Y := X)
  rw [← this] at hyc
  exact hyc

end TopLemmas

theorem isLocallyConstructible_compl {X : Type*} [TopologicalSpace X] {s : Set X}
    (hs : IsLocallyConstructible s) : IsLocallyConstructible sᶜ := by
  intro x
  obtain ⟨U, hUx, hUo, hUc⟩ := hs x
  refine ⟨U, hUx, hUo, ?_⟩
  have e : (Subtype.val ⁻¹' sᶜ : Set U) = (Subtype.val ⁻¹' s : Set U)ᶜ := by
    ext y; simp
  rw [e]
  exact hUc.compl

theorem surjective_of_closedPoints_subset_range {X Y : Scheme.{u}} (f : X ⟶ Y)
    [LocallyOfFinitePresentation f] [QuasiCompact f] [JacobsonSpace Y]
    (h : closedPoints Y ⊆ Set.range f.base) : Surjective f := by
  refine ⟨fun y => ?_⟩
  by_contra hy
  have hlc : IsLocallyConstructible (Set.range f.base) := by
    simpa [Set.image_univ] using f.isLocallyConstructible_image (s := Set.univ) (by simp)
  have hne : ((Set.range f.base)ᶜ).Nonempty := ⟨y, hy⟩
  obtain ⟨z, hz, hzc⟩ :=
    nonempty_inter_closedPoints_of_isLocallyConstructible (isLocallyConstructible_compl hlc) hne
  exact hz (h hzc)

end AlgebraicGeometry.SurjClosedPoints

open AlgebraicGeometry.SurjClosedPoints in
theorem solution {X Y : Scheme.{u}} (f : X ⟶ Y)
    [LocallyOfFinitePresentation f] [QuasiCompact f] [JacobsonSpace Y]
    (h : closedPoints Y ⊆ Set.range f.base) : Surjective f :=
  surjective_of_closedPoints_subset_range f h

end S_AlgebraicGeometry_surjective_of_closedPoints_subset_range
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_surjective_of_closedPoints_subset_range.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry Topology

universe u

theorem AlgebraicGeometry.surjective_of_closedPoints_subset_range {X Y : Scheme.{u}} (f : X ⟶ Y)
    [LocallyOfFinitePresentation f] [QuasiCompact f] [JacobsonSpace Y]
    (h : closedPoints Y ⊆ Set.range f.base) : Surjective f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_surjective_of_closedPoints_subset_range.solution

end
