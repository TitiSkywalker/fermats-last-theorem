import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Lean.Meta.Inductive
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Geometrically.Irreducible
import Mathlib.AlgebraicGeometry.Geometrically.Reduced
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isIntegral_pullback_specMap_of_geometricallyIntegral_pullback_snd_of_iso_pullback

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {L : Type} [Field L] (A : ValuationSubring L)
    (A₀ : Type) [CommRing A₀] [IsDomain A₀]
    (ι : A₀ →+* ↥A) (hι : Function.Injective ι)
    (X₀ : Scheme.{0}) (toBase₀ : X₀ ⟶ Spec (CommRingCat.of A₀))
    (X : Scheme.{0}) (toBase : X ⟶ Spec (CommRingCat.of ↥A))
    (iso : X ≅ Limits.pullback toBase₀ (Spec.map (CommRingCat.ofHom ι)))
    (hiso : iso.hom ≫ Limits.pullback.snd toBase₀ (Spec.map (CommRingCat.ofHom ι)) = toBase)
    (hGI : GeometricallyIntegral
      (Limits.pullback.snd toBase₀ (Spec.map (CommRingCat.ofHom (algebraMap A₀ (FractionRing A₀)))))) :
    IsIntegral ↑(Limits.pullback toBase (Spec.map (CommRingCat.ofHom (algebraMap ↥A L)))) := by
  classical

  let K₀ := FractionRing A₀
  let i₀ : A₀ →+* K₀ := algebraMap A₀ K₀
  let jA : CommRingCat.of ↥A ⟶ CommRingCat.of L := CommRingCat.ofHom (algebraMap ↥A L)

  have hinj : Function.Injective ((algebraMap ↥A L).comp ι) :=
    (show Function.Injective (algebraMap ↥A L) from Subtype.val_injective).comp hι
  have hunits : ∀ y : nonZeroDivisors A₀, IsUnit (((algebraMap ↥A L).comp ι) y) := by
    intro y
    apply IsUnit.mk0
    intro h0
    exact nonZeroDivisors.ne_zero y.2 (hinj (by rw [h0, map_zero]))
  let lam : K₀ →+* L := IsLocalization.lift (M := nonZeroDivisors A₀) (g := (algebraMap ↥A L).comp ι) hunits
  have hlam : lam.comp i₀ = (algebraMap ↥A L).comp ι := IsLocalization.lift_comp hunits

  have hbot : Spec.map jA ≫ Spec.map (CommRingCat.ofHom ι) =
      Spec.map (CommRingCat.ofHom lam) ≫ Spec.map (CommRingCat.ofHom i₀) := by
    rw [← Spec.map_comp, ← Spec.map_comp]
    congr 1
    ext a
    change ((algebraMap ↥A L).comp ι) a = (lam.comp i₀) a
    rw [hlam]

  have hsqX : IsPullback (iso.hom ≫ pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))) toBase toBase₀
      (Spec.map (CommRingCat.ofHom ι)) := by
    refine IsPullback.of_iso_pullback ⟨?_⟩ iso rfl hiso
    rw [Category.assoc, pullback.condition, ← Category.assoc, hiso]
  have hsqZ : IsPullback (pullback.fst toBase (Spec.map jA)) (pullback.snd toBase (Spec.map jA)) toBase (Spec.map jA) :=
    IsPullback.of_hasPullback _ _
  have hbig := hsqZ.paste_horiz hsqX
  rw [hbot] at hbig

  have hsq₀ : IsPullback (pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom i₀)))
      (pullback.snd toBase₀ (Spec.map (CommRingCat.ofHom i₀))) toBase₀ (Spec.map (CommRingCat.ofHom i₀)) :=
    IsPullback.of_hasPullback _ _
  let liftZ : pullback toBase (Spec.map jA) ⟶ pullback toBase₀ (Spec.map (CommRingCat.ofHom i₀)) :=
    pullback.lift (pullback.fst toBase (Spec.map jA) ≫ iso.hom ≫ pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι)))
      (pullback.snd toBase (Spec.map jA) ≫ Spec.map (CommRingCat.ofHom lam))
      (by rw [hbig.w, Category.assoc])
  have h1 : liftZ ≫ pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom i₀)) =
      pullback.fst toBase (Spec.map jA) ≫ iso.hom ≫ pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι)) :=
    pullback.lift_fst _ _ _
  have h2 : liftZ ≫ pullback.snd toBase₀ (Spec.map (CommRingCat.ofHom i₀)) =
      pullback.snd toBase (Spec.map jA) ≫ Spec.map (CommRingCat.ofHom lam) :=
    pullback.lift_snd _ _ _
  have hbig' : IsPullback (liftZ ≫ pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom i₀)))
      (pullback.snd toBase (Spec.map jA)) toBase₀
      (Spec.map (CommRingCat.ofHom lam) ≫ Spec.map (CommRingCat.ofHom i₀)) := by
    rw [h1]; exact hbig
  have hsq : IsPullback liftZ (pullback.snd toBase (Spec.map jA))
      (pullback.snd toBase₀ (Spec.map (CommRingCat.ofHom i₀))) (Spec.map (CommRingCat.ofHom lam)) :=
    hbig'.of_right h2 hsq₀

  exact hGI.geometrically_isIntegral (Spec.map (CommRingCat.ofHom lam)) liftZ (pullback.snd toBase (Spec.map jA)) hsq

end S_AlgebraicGeometry_isIntegral_pullback_specMap_of_geometricallyIntegral_pullback_snd_of_iso_pullback
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isIntegral_pullback_specMap_of_geometricallyIntegral_pullback_snd_of_iso_pullback.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.isIntegral_pullback_specMap_of_geometricallyIntegral_pullback_snd_of_iso_pullback
    {L : Type} [Field L] (A : ValuationSubring L)
    (A₀ : Type) [CommRing A₀] [IsDomain A₀]
    (ι : A₀ →+* ↥A) (hι : Function.Injective ι)
    (X₀ : Scheme.{0}) (toBase₀ : X₀ ⟶ Spec (CommRingCat.of A₀))
    (X : Scheme.{0}) (toBase : X ⟶ Spec (CommRingCat.of ↥A))
    (iso : X ≅ Limits.pullback toBase₀ (Spec.map (CommRingCat.ofHom ι)))
    (hiso : iso.hom ≫ Limits.pullback.snd toBase₀ (Spec.map (CommRingCat.ofHom ι)) = toBase)
    (hGI : GeometricallyIntegral
      (Limits.pullback.snd toBase₀ (Spec.map (CommRingCat.ofHom (algebraMap A₀ (FractionRing A₀)))))) :
    IsIntegral ↑(Limits.pullback toBase (Spec.map (CommRingCat.ofHom (algebraMap ↥A L)))) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isIntegral_pullback_specMap_of_geometricallyIntegral_pullback_snd_of_iso_pullback.solution

end
