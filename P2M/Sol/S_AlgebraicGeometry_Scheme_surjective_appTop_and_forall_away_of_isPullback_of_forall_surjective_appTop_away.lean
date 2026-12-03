import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Pullbacks
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib.AlgebraicGeometry.Gluing
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Cartesian.Over
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_surjective_appTop_and_forall_away_of_isPullback_of_forall_surjective_appTop_away

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace C7HG

theorem surj_appTop_of_isPullback_away
    {S : Type u} [CommRing S] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of S))
    (hΓ : ∀ r : S, Function.Surjective
      ((pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap S (Localization.Away r))))).appTop).hom)
    (r : S) (B : Type u) [CommRing B] [Algebra S B] [IsLocalization.Away r B]
    {A' : Scheme.{u}} (f' : A' ⟶ Spec (CommRingCat.of B)) (g : A' ⟶ A)
    (hg : IsPullback g f' f (Spec.map (CommRingCat.ofHom (algebraMap S B)))) :
    Function.Surjective (f'.appTop).hom := by
  classical
  let L := Localization.Away r

  let ε : L ≃ₐ[S] B := IsLocalization.algEquiv (Submonoid.powers r) L B
  have hε : (ε.toAlgHom.toRingHom).comp (algebraMap S L) = algebraMap S B := ε.toAlgHom.comp_algebraMap
  have hSpec : Spec.map (CommRingCat.ofHom (algebraMap S B)) =
      Spec.map (CommRingCat.ofHom ε.toAlgHom.toRingHom) ≫ Spec.map (CommRingCat.ofHom (algebraMap S L)) := by
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, hε]

  let ιε : Spec (CommRingCat.of B) ≅ Spec (CommRingCat.of L) := Scheme.Spec.mapIso (ε.toRingEquiv.toCommRingCatIso).op
  have hιε : ιε.hom = Spec.map (CommRingCat.ofHom ε.toAlgHom.toRingHom) := rfl

  have hsq : IsPullback g (f' ≫ ιε.hom) f (Spec.map (CommRingCat.ofHom (algebraMap S L))) := by
    have := hg
    rw [hSpec, ← hιε] at this

    refine IsPullback.of_iso this (Iso.refl _) (Iso.refl _) ιε (Iso.refl _) (by simp) (by simp) (by simp) (by simp [hιε])
  let P₀ := pullback f (Spec.map (CommRingCat.ofHom (algebraMap S L)))
  let θ : A' ≅ P₀ := hsq.isoPullback
  have hθ : θ.hom ≫ pullback.snd _ _ = f' ≫ ιε.hom := hsq.isoPullback_hom_snd

  have h1 : Function.Surjective ((θ.hom ≫ pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap S L)))).appTop).hom := by
    rw [Scheme.Hom.comp_appTop]
    show Function.Surjective ((θ.hom.appTop).hom ∘ (pullback.snd f _).appTop.hom)
    haveI : IsIso θ.hom.appTop := by
      rw [← Scheme.Γ_map_op]
      exact Functor.map_isIso Scheme.Γ θ.op.hom
    exact (ConcreteCategory.bijective_of_isIso θ.hom.appTop).2.comp (hΓ r)
  rw [hθ, Scheme.Hom.comp_appTop] at h1
  exact Function.Surjective.of_comp h1

end C7HG

open C7HG in
theorem solution
    {S : Type u} [CommRing S] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of S))
    (hΓ : ∀ r : S, Function.Surjective
      ((pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap S (Localization.Away r))))).appTop).hom)
    (r : S) (B : Type u) [CommRing B] [Algebra S B] [IsLocalization.Away r B]
    {A' : Scheme.{u}} (f' : A' ⟶ Spec (CommRingCat.of B)) (g : A' ⟶ A)
    (hg : IsPullback g f' f (Spec.map (CommRingCat.ofHom (algebraMap S B)))) :
    Function.Surjective (f'.appTop).hom ∧
      ∀ r' : B, Function.Surjective
        ((pullback.snd f' (Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away r'))))).appTop).hom := by
  classical
  refine ⟨surj_appTop_of_isPullback_away f hΓ r B f' g hg, fun r' => ?_⟩

  let T := Localization.Away r'
  obtain ⟨⟨s, ⟨_, n, rfl⟩⟩, hs⟩ := IsLocalization.surj (Submonoid.powers r) (S := B) r'

  have hu : IsUnit (algebraMap B T (algebraMap S B (r ^ n))) := by
    rw [map_pow, map_pow]
    exact (((IsLocalization.Away.algebraMap_isUnit (S := B) r).map (algebraMap B T)).pow n)
  haveI : IsLocalization.Away (algebraMap S B s) T := by
    rw [← hs]
    exact IsLocalization.Away.mul_of_isUnit r' _ hu
  haveI : IsLocalization.Away (s * r) T := IsLocalization.Away.mul B T r s

  have hsq : IsPullback (pullback.fst f' (Spec.map (CommRingCat.ofHom (algebraMap B T))) ≫ g)
      (pullback.snd f' (Spec.map (CommRingCat.ofHom (algebraMap B T)))) f
      (Spec.map (CommRingCat.ofHom (algebraMap S T))) := by
    have := (IsPullback.of_hasPullback f' (Spec.map (CommRingCat.ofHom (algebraMap B T)))).paste_horiz hg
    rwa [← Spec.map_comp, ← CommRingCat.ofHom_comp, ← IsScalarTower.algebraMap_eq S B T] at this
  exact surj_appTop_of_isPullback_away f hΓ (s * r) T _ _ hsq

end S_AlgebraicGeometry_Scheme_surjective_appTop_and_forall_away_of_isPullback_of_forall_surjective_appTop_away
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_surjective_appTop_and_forall_away_of_isPullback_of_forall_surjective_appTop_away.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.Scheme.surjective_appTop_and_forall_away_of_isPullback_of_forall_surjective_appTop_away
    {S : Type u} [CommRing S] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of S))
    (hΓ : ∀ r : S, Function.Surjective
      ((pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap S (Localization.Away r))))).appTop).hom)
    (r : S) (B : Type u) [CommRing B] [Algebra S B] [IsLocalization.Away r B]
    {A' : Scheme.{u}} (f' : A' ⟶ Spec (CommRingCat.of B)) (g : A' ⟶ A)
    (hg : IsPullback g f' f (Spec.map (CommRingCat.ofHom (algebraMap S B)))) :
    Function.Surjective (f'.appTop).hom ∧
      ∀ r' : B, Function.Surjective
        ((pullback.snd f' (Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away r'))))).appTop).hom := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_surjective_appTop_and_forall_away_of_isPullback_of_forall_surjective_appTop_away.solution

end
