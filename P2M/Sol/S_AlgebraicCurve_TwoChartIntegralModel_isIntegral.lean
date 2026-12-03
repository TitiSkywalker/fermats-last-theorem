import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.RingTheory.Flat.TorsionFree
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.IdealSheaf.IrreducibleComponent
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
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
import P2M.Util
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isIntegral

set_option autoImplicit false

noncomputable section

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "TwoChartIntegralModel"
namespace TwoChartIntegralModel
p2m_export "AlgebraicCurve.TwoChartIntegralModel" "chartAlg XMid fFin fInf ιFin ιInf glue_condition mem_range_ιFin_or_mem_range_ιInf"
p2m_open "AlgebraicCurve.TwoChartIntegralModel AlgebraicCurve"

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

universe u

variable (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]

scoped instance isDomain_chartAlg' (S : Set F) : IsDomain (CommRingCat.of (chartAlg R F S)) :=
  inferInstanceAs (IsDomain (chartAlg R F S))

theorem range_ιFin_inter_range_ιInf_nonempty :
    (Set.range (ιFin R F j).base ∩ Set.range (ιInf R F j).base).Nonempty := by
  obtain ⟨z⟩ : Nonempty (XMid R F j) := inferInstance
  refine ⟨(fFin R F j ≫ ιFin R F j).base z, ⟨(fFin R F j).base z, ?_⟩, ⟨(fInf R F j).base z, ?_⟩⟩
  · rw [Scheme.Hom.comp_base, TopCat.comp_app]
  · rw [glue_condition, Scheme.Hom.comp_base, TopCat.comp_app]

theorem isPreirreducible_range_of_irreducibleSpace {Y : Scheme.{u}} [IrreducibleSpace Y]
    (f : Y ⟶ AlgebraicCurve.TwoChartIntegralModel R F j) : IsPreirreducible (Set.range f.base) := by
  rw [← Set.image_univ]
  exact ((IrreducibleSpace.isIrreducible_univ Y).image f.base
    f.continuous.continuousOn).isPreirreducible

theorem irreducibleSpace : IrreducibleSpace (AlgebraicCurve.TwoChartIntegralModel R F j) := by
  have hU₁o : IsOpen (Set.range (ιFin R F j).base) := (ιFin R F j).isOpenEmbedding.isOpen_range
  have hU₂o : IsOpen (Set.range (ιInf R F j).base) := (ιInf R F j).isOpenEmbedding.isOpen_range
  have hU₁i : IsPreirreducible (Set.range (ιFin R F j).base) :=
    isPreirreducible_range_of_irreducibleSpace R F j _
  have hU₂i : IsPreirreducible (Set.range (ιInf R F j).base) :=
    isPreirreducible_range_of_irreducibleSpace R F j _
  have hmeet := range_ιFin_inter_range_ιInf_nonempty R F j
  have h₁ : Set.range (ιFin R F j).base ⊆
      closure (Set.range (ιFin R F j).base ∩ Set.range (ιInf R F j).base) :=
    subset_closure_inter_of_isPreirreducible_of_isOpen hU₁i hU₂o hmeet
  have h₂ : Set.range (ιInf R F j).base ⊆
      closure (Set.range (ιFin R F j).base ∩ Set.range (ιInf R F j).base) := by
    rw [Set.inter_comm]
    exact subset_closure_inter_of_isPreirreducible_of_isOpen hU₂i hU₁o
      (by rwa [Set.inter_comm] at hmeet)
  have hcov : Set.range (ιFin R F j).base ∪ Set.range (ιInf R F j).base = Set.univ :=
    Set.eq_univ_of_forall (mem_range_ιFin_or_mem_range_ιInf R F j)
  have hdense : closure (Set.range (ιFin R F j).base ∩ Set.range (ιInf R F j).base) = Set.univ :=
    Set.eq_univ_of_univ_subset (hcov ▸ Set.union_subset h₁ h₂)
  have hpre : IsPreirreducible (Set.univ : Set (AlgebraicCurve.TwoChartIntegralModel R F j)) := by
    rw [← hdense]
    exact (hU₁i.open_subset (hU₁o.inter hU₂o) Set.inter_subset_left).closure
  obtain ⟨x, -⟩ := hmeet
  exact { isPreirreducible_univ := hpre, toNonempty := ⟨x⟩ }

theorem isReduced : IsReduced (AlgebraicCurve.TwoChartIntegralModel R F j) := by
  have (x : AlgebraicCurve.TwoChartIntegralModel R F j) :
      _root_.IsReduced ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk x) := by
    rcases mem_range_ιFin_or_mem_range_ιInf R F j x with ⟨y, rfl⟩ | ⟨y, rfl⟩
    · exact isReduced_of_injective _
        (asIso <| (ιFin R F j).stalkMap y).commRingCatIsoToRingEquiv.injective
    · exact isReduced_of_injective _
        (asIso <| (ιInf R F j).stalkMap y).commRingCatIsoToRingEquiv.injective
  exact isReduced_of_isReduced_stalk _

theorem isIntegral_impl : IsIntegral (AlgebraicCurve.TwoChartIntegralModel R F j) :=
  haveI := isReduced R F j
  haveI := irreducibleSpace R F j
  isIntegral_of_irreducibleSpace_of_isReduced _

end AlgebraicCurve.TwoChartIntegralModel
p2m_reactivate "P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isIntegral.AlgebraicCurve P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isIntegral.AlgebraicCurve.TwoChartIntegralModel"
p2m_reactivate "P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isIntegral.AlgebraicCurve"

end
p2m_reactivate "P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isIntegral.AlgebraicCurve P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isIntegral.AlgebraicCurve.TwoChartIntegralModel"

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry _root_.AlgebraicCurve.TwoChartIntegralModel _root_.P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isIntegral.AlgebraicCurve.TwoChartIntegralModel in
theorem solution.{u} (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)] :
    IsIntegral (AlgebraicCurve.TwoChartIntegralModel R F j) :=
  AlgebraicCurve.TwoChartIntegralModel.isIntegral_impl R F j
