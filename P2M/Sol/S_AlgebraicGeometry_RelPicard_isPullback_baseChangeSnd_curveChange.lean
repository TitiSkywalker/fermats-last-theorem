module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RelPicardPullback
public import Theorems.Thm_CategoryTheory_IsPullback_fst_pullbackMap_of_comp_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_RelPicard_isPullback_baseChangeSnd_curveChange

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.RelPicard

theorem solution
    {R : Type u} [CommRing R] {C C' : Scheme.{u}}
    {c : C ⟶ Spec (CommRingCat.of R)} {c' : C' ⟶ Spec (CommRingCat.of R)}
    (f : C' ⟶ C) (hf : f ≫ c = c')
    {T T' : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)} {t' : T' ⟶ Spec (CommRingCat.of R)}
    (ψ : SchemeHomOver t' t) :
    IsPullback (baseChangeSnd c' ψ) (curveChange f hf t') (curveChange f hf t) (baseChangeSnd c ψ) := by

  have sq : IsPullback (pullback.fst c' t) (curveChange f hf t) f (pullback.fst c t) :=
    CategoryTheory.IsPullback.fst_pullbackMap_of_comp_eq c c' t f hf
  have sq' : IsPullback (pullback.fst c' t') (curveChange f hf t') f (pullback.fst c t') :=
    CategoryTheory.IsPullback.fst_pullbackMap_of_comp_eq c c' t' f hf
  have e₁ : baseChangeSnd c' ψ ≫ pullback.fst c' t = pullback.fst c' t' :=
    (pullback.lift_fst _ _ _).trans (Category.comp_id _)
  have e₂ : baseChangeSnd c ψ ≫ pullback.fst c t = pullback.fst c t' :=
    (pullback.lift_fst _ _ _).trans (Category.comp_id _)
  rw [← e₁, ← e₂] at sq'
  exact IsPullback.of_right sq' (curveChange_baseChangeSnd f hf ψ).symm sq
