import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.Morphisms.ClosedImmersion
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Closed.Cartesian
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.Ring.Under.Limits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.IdealSheaf.Subscheme
import Mathlib.AlgebraicGeometry.Morphisms.AffineAnd
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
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
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Closed.Basic
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.RingTheory.RingHom.FaithfullyFlat
import Mathlib.RingTheory.SimpleRing.Field
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isIso_stalkMap_pullback_fst_and_ringKrullDim_stalk_le_of_isFractionRing

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {R : Type u} [CommRing R] [IsDomain R] (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) :
    (∀ y : ↥(pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))),
        IsIso ((pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).stalkMap y)) ∧
    ∀ (n : ℕ),
      (∀ y : ↥(pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))),
          ringKrullDim ((pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).presheaf.stalk y) ≤ n) →
      ∀ x : X, (f.base x).asIdeal = ⊥ → ringKrullDim (X.presheaf.stalk x) ≤ n := by
  haveI hpre : IsPreimmersion (Spec.map (CommRingCat.ofHom (algebraMap R K))) :=
    IsPreimmersion.of_isLocalization (nonZeroDivisors R)
  haveI : IsPreimmersion (pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R K)))) :=
    MorphismProperty.pullback_fst _ _ inferInstance
  haveI hflat : Flat (Spec.map (CommRingCat.ofHom (algebraMap R K))) :=
    (HasRingHomProperty.Spec_iff (P := @Flat)).mpr
      (RingHom.flat_algebraMap_iff.mpr (IsLocalization.flat K (nonZeroDivisors R)))
  haveI : Flat (pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R K)))) :=
    MorphismProperty.pullback_fst _ _ inferInstance
  have hiso : ∀ y : ↥(pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))),
      IsIso ((pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).stalkMap y) := by
    intro y
    set φ := (pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).stalkMap y with hφ
    have hsurj : Function.Surjective φ.hom :=
      (pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).stalkMap_surjective y
    have hinj : Function.Injective φ.hom := by
      have hfl : φ.hom.Flat := Flat.stalkMap _ y
      let A : Type u := ↑(X.presheaf.stalk ((pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).base y))
      let B : Type u := ↑((pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).presheaf.stalk y)
      have hloc : IsLocalHom φ.hom := inferInstance
      letI : Algebra A B := φ.hom.toAlgebra
      haveI : Module.Flat A B := hfl
      haveI : IsLocalHom (algebraMap A B) := hloc
      have hff : Module.FaithfullyFlat A B := Module.FaithfullyFlat.of_flat_of_isLocalHom
      have hinj' : Function.Injective (algebraMap A B) := (RingHom.faithfullyFlat_algebraMap_iff.mpr hff).injective
      exact hinj'
    haveI : IsIso ((forget CommRingCat).map φ) := (isIso_iff_bijective _).mpr ⟨hinj, hsurj⟩
    exact isIso_of_reflects_iso φ (forget CommRingCat)
  refine ⟨hiso, fun n hn x hx => ?_⟩

  let pt : ↥(Spec (CommRingCat.of K)) := (⟨⊥, Ideal.isPrime_bot⟩ : PrimeSpectrum K)
  have hpt : f.base x = (Spec.map (CommRingCat.ofHom (algebraMap R K))).base pt := by
    apply PrimeSpectrum.ext
    rw [hx]
    change (⊥ : Ideal R) = Ideal.comap (algebraMap R K) (⊥ : Ideal K)
    exact (Ideal.comap_bot_of_injective (algebraMap R K) (IsFractionRing.injective R K)).symm
  obtain ⟨y, hy, -⟩ := Scheme.Pullback.exists_preimage_pullback (f := f)
    (g := Spec.map (CommRingCat.ofHom (algebraMap R K))) x pt hpt
  haveI := hiso y
  let e : ↑(X.presheaf.stalk ((pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).base y)) ≃+*
      ↑((pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).presheaf.stalk y) :=
    (asIso ((pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).stalkMap y)).commRingCatIsoToRingEquiv
  have hxy : ((pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).base y) = x := hy
  rw [← hxy, ringKrullDim_eq_of_ringEquiv e]
  exact hn y

end S_AlgebraicGeometry_isIso_stalkMap_pullback_fst_and_ringKrullDim_stalk_le_of_isFractionRing
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isIso_stalkMap_pullback_fst_and_ringKrullDim_stalk_le_of_isFractionRing.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.isIso_stalkMap_pullback_fst_and_ringKrullDim_stalk_le_of_isFractionRing
    {R : Type u} [CommRing R] [IsDomain R] (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) :
    (∀ y : ↥(pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))),
        IsIso ((pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).stalkMap y)) ∧
    ∀ (n : ℕ),
      (∀ y : ↥(pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))),
          ringKrullDim ((pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K)))).presheaf.stalk y) ≤ n) →
      ∀ x : X, (f.base x).asIdeal = ⊥ → ringKrullDim (X.presheaf.stalk x) ≤ n := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isIso_stalkMap_pullback_fst_and_ringKrullDim_stalk_le_of_isFractionRing.solution

end
