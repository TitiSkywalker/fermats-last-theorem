import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.Tactic.ENatToNat
import Mathlib
import P2M.Sol.S_AlgebraicGeometry_isAffineOpen_preimage_and_faithfullyFlat_of_isFinite_of_flat_of_surjective

namespace P2MW.S_AlgebraicGeometry_exists_finite_faithfullyFlat_etale_isPullback_specMap_of_isFinite_of_flat_of_etale_of_surjective

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
open scoped TensorProduct

theorem solution
    {H M : Scheme.{u}} (q : H ⟶ M) [IsFinite q] [Flat q] [Etale q] (hqsurj : Function.Surjective q.base)
    {S : Type u} [CommRing S] (x : Spec (CommRingCat.of S) ⟶ M) :
    ∃ (S' : Type u) (_ : CommRing S') (_ : Algebra S S'),
      Module.Finite S S' ∧ Module.FaithfullyFlat S S' ∧ Algebra.Etale S S' ∧
      ∃ y : Spec (CommRingCat.of S') ⟶ H, IsPullback (Spec.map (CommRingCat.ofHom (algebraMap S S'))) y x q := by
  classical
  haveI : Surjective q := ⟨hqsurj⟩
  haveI : IsAffine (pullback x q) := isAffine_of_isAffineHom (pullback.fst x q)

  let R₀ : Type u := Γ(Spec (CommRingCat.of S), ⊤)
  let S' : Type u := Γ(pullback x q, ⊤)
  let fst := pullback.fst x q
  letI algR₀ : Algebra S R₀ := (Scheme.ΓSpecIso (CommRingCat.of S)).inv.hom.toAlgebra
  letI alg' : Algebra R₀ S' := (pullback.fst x q).appTop.hom.toAlgebra
  letI algS' : Algebra S S' := ((pullback.fst x q).appTop.hom.comp (Scheme.ΓSpecIso (CommRingCat.of S)).inv.hom).toAlgebra
  haveI : IsScalarTower S R₀ S' := IsScalarTower.of_algebraMap_eq (fun _ => rfl)

  let eR : S ≃ₐ[S] R₀ :=
    AlgEquiv.ofRingEquiv (f := (Scheme.ΓSpecIso (CommRingCat.of S)).symm.commRingCatIsoToRingEquiv) (fun _ => rfl)
  haveI : Module.Finite S R₀ := Module.Finite.equiv eR.toLinearEquiv
  haveI : Module.FaithfullyFlat S R₀ := Module.FaithfullyFlat.of_linearEquiv S S eR.toLinearEquiv.symm
  haveI : Algebra.Etale S R₀ :=
    { formallyEtale := Algebra.FormallyEtale.of_equiv eR, finitePresentation := Algebra.FinitePresentation.equiv eR }

  haveI : Module.Finite R₀ S' := IsFinite.finite_app (f := pullback.fst x q) ⊤ (isAffineOpen_top _)
  haveI : Module.FaithfullyFlat R₀ S' :=
    (AlgebraicGeometry.isAffineOpen_preimage_and_faithfullyFlat_of_isFinite_of_flat_of_surjective (pullback.fst x q)
      (pullback.fst x q).surjective ⊤ (isAffineOpen_top _)).2.2
  haveI : Algebra.Etale R₀ S' := by
    have h := Etale.etale_appLE (pullback.fst x q) (U := ⊤) (isAffineOpen_top _) (V := ⊤) (isAffineOpen_top _) le_top
    have h1 : (pullback.fst x q).appLE ⊤ ⊤ le_top = (pullback.fst x q).appTop := by
      simp [Scheme.Hom.appLE, Scheme.Hom.appTop]
    rw [h1] at h
    exact h
  refine ⟨S', inferInstance, algS', Module.Finite.trans R₀ S', Module.FaithfullyFlat.trans S R₀ S', Algebra.Etale.comp S R₀ S',
    (pullback x q).isoSpec.inv ≫ pullback.snd x q, ?_⟩
  have hfst : Spec.map (CommRingCat.ofHom (algebraMap S S')) = (pullback x q).isoSpec.inv ≫ pullback.fst x q := by
    show Spec.map (CommRingCat.ofHom (((pullback.fst x q).appTop).hom.comp (Scheme.ΓSpecIso (CommRingCat.of S)).inv.hom)) = _
    rw [CommRingCat.ofHom_comp, CommRingCat.ofHom_hom, CommRingCat.ofHom_hom, Spec.map_comp, ← Scheme.isoSpec_Spec_inv,
      Scheme.isoSpec_inv_naturality]
  rw [hfst]
  exact IsPullback.of_iso (IsPullback.of_hasPullback x q) (pullback x q).isoSpec (Iso.refl _) (Iso.refl _) (Iso.refl _)
    (by simp) (by simp) (by simp) (by simp)

end S_AlgebraicGeometry_exists_finite_faithfullyFlat_etale_isPullback_specMap_of_isFinite_of_flat_of_etale_of_surjective
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_finite_faithfullyFlat_etale_isPullback_specMap_of_isFinite_of_flat_of_etale_of_surjective.lean
section
set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry~isAffineOpen_preimage_and_faithfullyFlat_of_isFinite_of_flat_of_surjective"
open scoped TensorProduct

theorem AlgebraicGeometry.exists_finite_faithfullyFlat_etale_isPullback_specMap_of_isFinite_of_flat_of_etale_of_surjective
    {H M : Scheme.{u}} (q : H ⟶ M) [IsFinite q] [Flat q] [Etale q] (hqsurj : Function.Surjective q.base)
    {S : Type u} [CommRing S] (x : Spec (CommRingCat.of S) ⟶ M) :
    ∃ (S' : Type u) (_ : CommRing S') (_ : Algebra S S'),
      Module.Finite S S' ∧ Module.FaithfullyFlat S S' ∧ Algebra.Etale S S' ∧
      ∃ y : Spec (CommRingCat.of S') ⟶ H, IsPullback (Spec.map (CommRingCat.ofHom (algebraMap S S'))) y x q := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_finite_faithfullyFlat_etale_isPullback_specMap_of_isFinite_of_flat_of_etale_of_surjective.solution

end
