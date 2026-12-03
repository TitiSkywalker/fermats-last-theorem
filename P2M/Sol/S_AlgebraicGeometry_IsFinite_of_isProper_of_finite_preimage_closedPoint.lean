import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.ZariskisMainTheorem
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Morphisms.FlatDescent
import Mathlib.AlgebraicGeometry.Morphisms.QuasiFinite
import Mathlib.AlgebraicGeometry.Normalization
import Mathlib.AlgebraicTopology.SimplicialSet.Dimension
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplices
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Etale.QuasiFinite
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_IsFinite_of_isProper_of_finite_preimage_closedPoint

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {R : Type u} [CommRing R] [IsLocalRing R] {X : Scheme.{u}}
    (f : X ⟶ Spec (CommRingCat.of R)) [IsProper f]
    (hfin : (f.base ⁻¹' {(IsLocalRing.closedPoint R : PrimeSpectrum R)}).Finite) :
    IsFinite f := by
  classical

  have hqf : ∀ x : X, f.base x = IsLocalRing.closedPoint R → f.QuasiFiniteAt x := by
    intro x hx
    rw [Scheme.Hom.quasiFiniteAt_iff_isOpen_singleton_asFiber]
    haveI : Finite ↥(f.fiber (f.base x)) := by
      haveI : Finite ↥(f.base ⁻¹' {f.base x}) := by rw [hx]; exact hfin.to_subtype
      exact Finite.of_equiv _ (f.fiberHomeo (f.base x)).toEquiv.symm
    haveI : LocallyOfFiniteType (f.fiberToSpecResidueField (f.base x)) :=
      MorphismProperty.pullback_snd _ _ inferInstance
    haveI hg : LocallyQuasiFinite (f.fiberToSpecResidueField (f.base x)) :=
      LocallyQuasiFinite.of_finite_preimage_singleton _ fun z => Set.toFinite _
    have hd := (f.fiberToSpecResidueField (f.base x)).isDiscrete_preimage_singleton
      ((f.fiberToSpecResidueField (f.base x)).base (f.asFiber x))
    have huniv : (f.fiberToSpecResidueField (f.base x)).base ⁻¹'
        {(f.fiberToSpecResidueField (f.base x)).base (f.asFiber x)} = Set.univ :=
      Set.eq_univ_of_forall fun z => Subsingleton.elim _ _
    rw [huniv, isDiscrete_univ_iff] at hd
    exact isOpen_discrete _

  have htop : f.quasiFiniteLocus = ⊤ := by
    rw [eq_top_iff]
    intro x _
    by_contra hxU
    have hZ : IsClosed ((f.quasiFiniteLocus : Set X)ᶜ) := f.quasiFiniteLocus.2.isClosed_compl
    have hfZ : IsClosed (f.base '' (f.quasiFiniteLocus : Set X)ᶜ) := f.isClosedMap _ hZ
    have hmem : f.base x ∈ f.base '' (f.quasiFiniteLocus : Set X)ᶜ := ⟨x, hxU, rfl⟩
    have hcl : IsLocalRing.closedPoint R ∈ f.base '' (f.quasiFiniteLocus : Set X)ᶜ :=
      (IsLocalRing.specializes_closedPoint (f.base x)).mem_closed hfZ hmem
    obtain ⟨z, hz, hzc⟩ := hcl
    exact hz (hqf z hzc)
  haveI : LocallyQuasiFinite f := (Scheme.Hom.quasiFiniteLocus_eq_top_iff f).mp htop
  exact IsFinite.of_isProper_of_locallyQuasiFinite f

end S_AlgebraicGeometry_IsFinite_of_isProper_of_finite_preimage_closedPoint
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_IsFinite_of_isProper_of_finite_preimage_closedPoint.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
set_option synthInstance.maxHeartbeats 400000
set_option maxHeartbeats 800000

theorem AlgebraicGeometry.IsFinite.of_isProper_of_finite_preimage_closedPoint
    {R : Type u} [CommRing R] [IsLocalRing R] {X : Scheme.{u}}
    (f : X ⟶ Spec (CommRingCat.of R)) [IsProper f]
    (hfin : (f.base ⁻¹' {(IsLocalRing.closedPoint R : PrimeSpectrum R)}).Finite) :
    IsFinite f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_IsFinite_of_isProper_of_finite_preimage_closedPoint.solution

end
