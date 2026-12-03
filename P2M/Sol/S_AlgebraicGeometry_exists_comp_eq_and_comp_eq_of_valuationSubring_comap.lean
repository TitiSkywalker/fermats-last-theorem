import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Stalk
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.CategoryTheory.Monoidal.Closed.Cartesian
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Morphisms.Preimmersion
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.GrpLimits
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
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
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_comp_eq_and_comp_eq_of_valuationSubring_comap

open CategoryTheory AlgebraicGeometry

universe u

theorem solution
    {Ω K' : Type u} [Field Ω] [Field K'] (φ : K' →+* Ω) (A : ValuationSubring Ω)
    {X : Scheme.{u}} (x : Spec (CommRingCat.of K') ⟶ X) (y : Spec (CommRingCat.of ↥A) ⟶ X)
    (hxy : Spec.map (CommRingCat.ofHom A.subtype) ≫ y = Spec.map (CommRingCat.ofHom φ) ≫ x) :
    ∃ z : Spec (CommRingCat.of ↥(A.comap φ)) ⟶ X,
      Spec.map (CommRingCat.ofHom (A.comap φ).subtype) ≫ z = x ∧
      Spec.map (CommRingCat.ofHom ((φ.comp (A.comap φ).subtype).codRestrict A.toSubring (fun r => r.2))) ≫ z = y := by
  classical

  set ιA : CommRingCat.of ↥A ⟶ CommRingCat.of Ω := CommRingCat.ofHom A.subtype with hιA
  set φ' : CommRingCat.of K' ⟶ CommRingCat.of Ω := CommRingCat.ofHom φ with hφ'

  have hpt : (Spec.map φ') (IsLocalRing.closedPoint (CommRingCat.of Ω)) =
      IsLocalRing.closedPoint (CommRingCat.of K') := Subsingleton.elim _ _
  have hη : x (IsLocalRing.closedPoint (CommRingCat.of K')) =
      y ((Spec.map ιA) (IsLocalRing.closedPoint (CommRingCat.of Ω))) := by
    rw [← hpt, ← Scheme.Hom.comp_apply, ← hxy, Scheme.Hom.comp_apply]

  have h : x (IsLocalRing.closedPoint (CommRingCat.of K')) ⤳ y (IsLocalRing.closedPoint (CommRingCat.of ↥A)) := by
    rw [hη]
    exact (IsLocalRing.specializes_closedPoint _).map y.continuous

  set f := Scheme.stalkClosedPointTo y with hf
  set g₀ := X.presheaf.stalkSpecializes h ≫ Scheme.stalkClosedPointTo x with hg₀

  have key : g₀ ≫ φ' = f ≫ ιA := by
    apply Spec.map_injective
    rw [← cancel_mono (X.fromSpecStalk _)]
    simp only [hg₀, hf, Spec.map_comp, Category.assoc, Scheme.SpecMap_stalkSpecializes_fromSpecStalk]
    rw [Scheme.Spec_stalkClosedPointTo_fromSpecStalk, ← hxy]
    congr 1
    exact (Scheme.Spec_stalkClosedPointTo_fromSpecStalk y).symm
  have key' : ∀ s, φ (g₀.hom s) = ((f.hom s : ↥A) : Ω) := fun s => by
    have := congrArg (fun k => k.hom s) key
    simpa [hφ', hιA] using this

  let f' : ↑(X.presheaf.stalk (y (IsLocalRing.closedPoint (CommRingCat.of ↥A)))) →+* ↥(A.comap φ) :=
    g₀.hom.codRestrict (A.comap φ) (fun s => ValuationSubring.mem_comap.mpr (by rw [key']; exact (f.hom s).2))
  refine ⟨Spec.map (CommRingCat.ofHom f') ≫ X.fromSpecStalk _, ?_, ?_⟩
  · have e1 : CommRingCat.ofHom f' ≫ CommRingCat.ofHom (A.comap φ).subtype = g₀ := by
      ext s; rfl
    rw [← Spec.map_comp_assoc, e1, hg₀, Spec.map_comp, Category.assoc,
      Scheme.SpecMap_stalkSpecializes_fromSpecStalk, Scheme.Spec_stalkClosedPointTo_fromSpecStalk]
  · have e2 : CommRingCat.ofHom f' ≫
        CommRingCat.ofHom ((φ.comp (A.comap φ).subtype).codRestrict A.toSubring (fun r => r.2)) = f := by
      ext s
      exact key' s
    rw [← Spec.map_comp_assoc, e2, hf]
    exact Scheme.Spec_stalkClosedPointTo_fromSpecStalk y

end S_AlgebraicGeometry_exists_comp_eq_and_comp_eq_of_valuationSubring_comap
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_comp_eq_and_comp_eq_of_valuationSubring_comap.lean
section
open CategoryTheory AlgebraicGeometry

universe u

theorem AlgebraicGeometry.exists_comp_eq_and_comp_eq_of_valuationSubring_comap
    {Ω K' : Type u} [Field Ω] [Field K'] (φ : K' →+* Ω) (A : ValuationSubring Ω)
    {X : Scheme.{u}} (x : Spec (CommRingCat.of K') ⟶ X) (y : Spec (CommRingCat.of ↥A) ⟶ X)
    (hxy : Spec.map (CommRingCat.ofHom A.subtype) ≫ y = Spec.map (CommRingCat.ofHom φ) ≫ x) :
    ∃ z : Spec (CommRingCat.of ↥(A.comap φ)) ⟶ X,
      Spec.map (CommRingCat.ofHom (A.comap φ).subtype) ≫ z = x ∧
      Spec.map (CommRingCat.ofHom ((φ.comp (A.comap φ).subtype).codRestrict A.toSubring (fun r => r.2))) ≫ z = y := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_comp_eq_and_comp_eq_of_valuationSubring_comap.solution

end
