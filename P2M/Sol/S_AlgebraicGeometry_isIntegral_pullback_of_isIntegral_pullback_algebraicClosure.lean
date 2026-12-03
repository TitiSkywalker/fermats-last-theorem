import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicGeometry.IdealSheaf.IrreducibleComponent
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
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
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Geometrically.Irreducible
import Mathlib.AlgebraicGeometry.Geometrically.Reduced
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Shift.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isIntegral_pullback_of_isIntegral_pullback_algebraicClosure

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits

noncomputable section
set_option autoImplicit false

set_option maxHeartbeats 6400000 in
set_option synthInstance.maxHeartbeats 1600000 in
theorem solution
    {R : Type} [CommRing R] {X : Scheme.{0}} (f : X ⟶ Spec (CommRingCat.of R))
    (K : Type) [Field K] [Algebra R K]
    (h : IsIntegral ↑(pullback f (Spec.map (CommRingCat.ofHom
      ((algebraMap K (AlgebraicClosure K)).comp (algebraMap R K)))))) :
    IsIntegral ↑(pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))) := by
  set ψ : Spec (CommRingCat.of K) ⟶ Spec (CommRingCat.of R) :=
    Spec.map (CommRingCat.ofHom (algebraMap R K)) with hψ
  set φ : Spec (CommRingCat.of (AlgebraicClosure K)) ⟶ Spec (CommRingCat.of K) :=
    Spec.map (CommRingCat.ofHom (algebraMap K (AlgebraicClosure K))) with hφ
  have hcomp : Spec.map (CommRingCat.ofHom
      ((algebraMap K (AlgebraicClosure K)).comp (algebraMap R K))) = φ ≫ ψ := by
    rw [hφ, hψ, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
  rw [hcomp] at h
  haveI := h
  let g : pullback f (φ ≫ ψ) ⟶ pullback f ψ :=
    (pullbackLeftPullbackSndIso f ψ φ).inv ≫ pullback.fst (pullback.snd f ψ) φ
  haveI : Surjective φ := by
    rw [hφ]
    exact ⟨fun y => ⟨⟨⊥, Ideal.bot_prime⟩, Subsingleton.elim (α := PrimeSpectrum K) _ _⟩⟩
  haveI : Flat φ := by rw [hφ]; infer_instance
  haveI : Surjective (pullback.fst (pullback.snd f ψ) φ) :=
    MorphismProperty.pullback_fst _ _ inferInstance
  haveI : Flat (pullback.fst (pullback.snd f ψ) φ) :=
    MorphismProperty.pullback_fst _ _ inferInstance
  haveI hsurj : Surjective g := by unfold g; infer_instance
  haveI hflat : Flat g := by unfold g; infer_instance
  haveI : Nonempty ↥(pullback f (φ ≫ ψ)) := inferInstance

  haveI : IrreducibleSpace ↥(pullback f ψ) := by
    have himg : IsIrreducible (Set.univ : Set ↥(pullback f ψ)) := by
      rw [← Set.image_univ_of_surjective g.surjective]
      exact (IrreducibleSpace.isIrreducible_univ _).image _ (by fun_prop)
    exact { isPreirreducible_univ := himg.isPreirreducible
            toNonempty := ⟨g.base (Classical.arbitrary _)⟩ }

  haveI : IsReduced ↑(pullback f ψ) := by
    haveI : ∀ y : ↥(pullback f ψ), IsReduced ↑((pullback f ψ).presheaf.stalk y) := by
      intro y
      obtain ⟨z, hz⟩ := g.surjective y
      subst hz
      haveI hzred : IsReduced ↑((pullback f (φ ≫ ψ)).presheaf.stalk z) := inferInstance

      letI : Algebra ↑((pullback f ψ).presheaf.stalk (g.base z))
                     ↑((pullback f (φ ≫ ψ)).presheaf.stalk z) :=
        (g.stalkMap z).hom.toAlgebra

      haveI hmf : Module.Flat ↑((pullback f ψ).presheaf.stalk (g.base z))
                              ↑((pullback f (φ ≫ ψ)).presheaf.stalk z) :=
        (Flat.iff_flat_stalkMap g).1 hflat z

      haveI hlh : IsLocalHom (algebraMap
          ↑((pullback f ψ).presheaf.stalk (g.base z))
          ↑((pullback f (φ ≫ ψ)).presheaf.stalk z)) :=
        inferInstanceAs (IsLocalHom (g.stalkMap z).hom)

      haveI hff : Module.FaithfullyFlat ↑((pullback f ψ).presheaf.stalk (g.base z))
                                        ↑((pullback f (φ ≫ ψ)).presheaf.stalk z) :=
        Module.FaithfullyFlat.of_flat_of_isLocalHom

      have hrff : (g.stalkMap z).hom.FaithfullyFlat := hff
      have hinj : Function.Injective (g.stalkMap z).hom := hrff.injective
      exact isReduced_of_injective (g.stalkMap z).hom hinj
    exact isReduced_of_isReduced_stalk _
  exact isIntegral_of_irreducibleSpace_of_isReduced _

end
end S_AlgebraicGeometry_isIntegral_pullback_of_isIntegral_pullback_algebraicClosure
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isIntegral_pullback_of_isIntegral_pullback_algebraicClosure.lean
section
open AlgebraicGeometry CategoryTheory CategoryTheory.Limits

noncomputable section
set_option autoImplicit false

theorem AlgebraicGeometry.isIntegral_pullback_of_isIntegral_pullback_algebraicClosure
    {R : Type} [CommRing R] {X : Scheme.{0}} (f : X ⟶ Spec (CommRingCat.of R))
    (K : Type) [Field K] [Algebra R K]
    (h : IsIntegral ↑(pullback f (Spec.map (CommRingCat.ofHom
      ((algebraMap K (AlgebraicClosure K)).comp (algebraMap R K)))))) :
    IsIntegral ↑(pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isIntegral_pullback_of_isIntegral_pullback_algebraicClosure.solution

end
