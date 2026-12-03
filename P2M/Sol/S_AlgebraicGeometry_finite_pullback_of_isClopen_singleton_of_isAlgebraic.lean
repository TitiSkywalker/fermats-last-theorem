import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.QuasiFinite
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Fiber
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyInjective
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
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Cartesian.GrpLimits
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.CategoryTheory.SingleObj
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
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.QuasiFinite
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.ZariskisMainTheorem
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_finite_pullback_of_isClopen_singleton_of_isAlgebraic

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace Topology

theorem solution
    {K : Type u} [Field K] (k : Type u) [Field k] [Algebra K k] [Algebra.IsAlgebraic K k]
    {S : Scheme.{u}} (g : S ⟶ Spec (CommRingCat.of K)) [IrreducibleSpace S] [LocallyOfFiniteType g]
    (c : ↑(pullback g (Spec.map (CommRingCat.ofHom (algebraMap K k)))))
    (hc : IsClopen ({c} : Set ↑(pullback g (Spec.map (CommRingCat.ofHom (algebraMap K k)))))) :
    Finite ↑(pullback g (Spec.map (CommRingCat.ofHom (algebraMap K k)))) := by
  classical

  haveI : IsIntegralHom (Spec.map (CommRingCat.ofHom (algebraMap K k))) := by
    rw [IsIntegralHom.SpecMap_iff, CommRingCat.hom_ofHom]
    exact fun a => Algebra.IsIntegral.isIntegral a
  haveI : Flat (Spec.map (CommRingCat.ofHom (algebraMap K k))) := by
    rw [HasRingHomProperty.Spec_iff (P := @Flat), CommRingCat.hom_ofHom]
    unfold RingHom.Flat
    infer_instance
  have hclosed : IsClosedMap (pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base := (pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).isClosedMap
  have hgen : GeneralizingMap (pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base := Flat.generalizingMap (pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k))))

  have hxcl : IsClosed ({(pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c} : Set ↑S) := by
    have := hclosed _ hc.1
    rwa [Set.image_singleton] at this
  have hxgen : StableUnderGeneralization ({(pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c} : Set ↑S) := by
    have := hgen.stableUnderGeneralization_image hc.2.stableUnderGeneralization
    rwa [Set.image_singleton] at this
  have hηx : genericPoint ↑S = (pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c :=
    Set.mem_singleton_iff.mp (hxgen (genericPoint_specializes ((pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c)) (Set.mem_singleton _))
  have hall : ∀ y : ↑S, y = (pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c := by
    intro y
    have h1 : (pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c ⤳ y := hηx ▸ genericPoint_specializes y
    have h2 : y ∈ closure ({(pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c} : Set ↑S) := h1.mem_closure
    rwa [hxcl.closure_eq, Set.mem_singleton_iff] at h2
  haveI : Subsingleton ↑S := ⟨fun a b => (hall a).trans (hall b).symm⟩

  haveI : IsClosedImmersion (S.fromSpecResidueField ((pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c)) :=
    isClosed_singleton_iff_isClosedImmersion.mp hxcl
  haveI : Surjective (S.fromSpecResidueField ((pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c)) := ⟨by
    intro y
    obtain ⟨z, hz⟩ : (pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c ∈ Set.range (S.fromSpecResidueField ((pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c)).base := by
      rw [Scheme.range_fromSpecResidueField]; rfl
    exact ⟨z, hz.trans (hall y).symm⟩⟩
  haveI : IsFinite (S.fromSpecResidueField ((pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c) ≫ g) :=
    isFinite_iff_locallyOfFiniteType_of_jacobsonSpace.mpr inferInstance

  have hG : Finite ↑(pullback (S.fromSpecResidueField ((pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c) ≫ g) (Spec.map (CommRingCat.ofHom (algebraMap K k)))) := by
    have hfin := (pullback.snd (S.fromSpecResidueField ((pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c) ≫ g) (Spec.map (CommRingCat.ofHom (algebraMap K k)))).finite_preimage_singleton
      (IsLocalRing.closedPoint k)
    have huniv : (Set.univ : Set ↑(pullback (S.fromSpecResidueField ((pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c) ≫ g) (Spec.map (CommRingCat.ofHom (algebraMap K k))))).Finite :=
      hfin.subset fun t _ => Subsingleton.elim _ _
    exact Set.finite_univ_iff.mp huniv

  haveI : Finite ↑(pullback (S.fromSpecResidueField ((pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c)) (pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k))))) :=
    Finite.of_equiv _ (Scheme.homeoOfIso (pullbackRightPullbackFstIso g (Spec.map (CommRingCat.ofHom (algebraMap K k))) (S.fromSpecResidueField ((pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c)))).symm.toEquiv
  exact Finite.of_surjective _ (Surjective.surj (f := pullback.snd (S.fromSpecResidueField ((pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k)))).base c)) (pullback.fst g (Spec.map (CommRingCat.ofHom (algebraMap K k))))))

end S_AlgebraicGeometry_finite_pullback_of_isClopen_singleton_of_isAlgebraic
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_finite_pullback_of_isClopen_singleton_of_isAlgebraic.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.finite_pullback_of_isClopen_singleton_of_isAlgebraic
    {K : Type u} [Field K] (k : Type u) [Field k] [Algebra K k] [Algebra.IsAlgebraic K k]
    {S : Scheme.{u}} (g : S ⟶ Spec (CommRingCat.of K)) [IrreducibleSpace S] [LocallyOfFiniteType g]
    (c : ↑(pullback g (Spec.map (CommRingCat.ofHom (algebraMap K k)))))
    (hc : IsClopen ({c} : Set ↑(pullback g (Spec.map (CommRingCat.ofHom (algebraMap K k)))))) :
    Finite ↑(pullback g (Spec.map (CommRingCat.ofHom (algebraMap K k)))) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_finite_pullback_of_isClopen_singleton_of_isAlgebraic.solution

end
