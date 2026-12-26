module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
public import Definitions.Def_AlgebraicGeometry_RelPicardThetaBundle
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
public import Definitions.Def_AlgebraicGeometry_TwoChartCechSectionsOf
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_RelPicard_exists_fibreIso_hom_comp_eq

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicGeometry.RelPicard NeronModelInfra

theorem solution
    {R : Type u} [CommRing R] {C : Scheme.{u}} (c : C ⟶ Spec (CommRingCat.of R))
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
    {k : Type u} [Field k] (s : Spec (CommRingCat.of k) ⟶ T) (x : Spec (CommRingCat.of k) ⟶ Spec (CommRingCat.of R))
    (hx : s ≫ t = x) :
    ∃ φ : pullback (pullback.snd c t) s ≅ pullback c x,
      φ.hom ≫ pullback.snd c x = fibreAt c t s ∧
      φ.hom ≫ pullback.fst c x = pullback.fst (pullback.snd c t) s ≫ pullback.fst c t ∧
      φ.hom ≫ baseChangeSnd c (⟨s, hx⟩ : SchemeHomOver x t) = pullback.fst (pullback.snd c t) s := by

  subst hx
  refine ⟨pullbackLeftPullbackSndIso c t s, ?_, ?_, ?_⟩
  · simp [fibreAt]
  · simp
  · apply pullback.hom_ext
    · simp only [baseChangeSnd, Category.assoc, pullback.lift_fst, Category.comp_id, pullbackLeftPullbackSndIso_hom_fst]
    · simp only [baseChangeSnd, Category.assoc, pullback.lift_snd, pullbackLeftPullbackSndIso_hom_snd_assoc, pullback.condition]
