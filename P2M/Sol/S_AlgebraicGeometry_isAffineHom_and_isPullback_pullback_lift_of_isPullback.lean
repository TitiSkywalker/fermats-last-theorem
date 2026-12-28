module

public import Mathlib
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_isAffineHom_and_isPullback_pullback_lift_of_isPullback

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {T k : Type u} [CommRing T] [CommRing k] (ρ : T →+* k)
    {A₀ Ak : Scheme.{u}} (f₀ : A₀ ⟶ Spec (CommRingCat.of T)) (fk : Ak ⟶ Spec (CommRingCat.of k))
    (i₀ : Ak ⟶ A₀) [IsAffineHom i₀] (hi₀ : IsPullback i₀ fk f₀ (Spec.map (CommRingCat.ofHom ρ))) :
    IsAffineHom (pullback.lift (pullback.fst fk fk ≫ i₀) (pullback.snd fk fk ≫ i₀)
          (by rw [Category.assoc, Category.assoc, hi₀.w, ← Category.assoc, ← Category.assoc, pullback.condition])) ∧
    IsPullback (pullback.lift (pullback.fst fk fk ≫ i₀) (pullback.snd fk fk ≫ i₀)
          (by rw [Category.assoc, Category.assoc, hi₀.w, ← Category.assoc, ← Category.assoc, pullback.condition]))
      (pullback.fst fk fk ≫ fk) (pullback.fst f₀ f₀ ≫ f₀) (Spec.map (CommRingCat.ofHom ρ)) := by
  set jP := (pullback.lift (pullback.fst fk fk ≫ i₀) (pullback.snd fk fk ≫ i₀)
          (by rw [Category.assoc, Category.assoc, hi₀.w, ← Category.assoc, ← Category.assoc, pullback.condition])) with hjP
  have hj1 : jP ≫ pullback.fst f₀ f₀ = pullback.fst fk fk ≫ i₀ := pullback.lift_fst _ _ _
  have hj2 : jP ≫ pullback.snd f₀ f₀ = pullback.snd fk fk ≫ i₀ := pullback.lift_snd _ _ _

  have hrect : IsPullback (pullback.snd fk fk ≫ i₀) (pullback.fst fk fk) f₀ (i₀ ≫ f₀) := by
    have s : IsPullback (pullback.fst fk fk) (pullback.snd fk fk) fk fk := IsPullback.of_hasPullback fk fk
    have t := s.paste_vert hi₀.flip

    rw [hi₀.w]
    exact t.flip

  have htop : IsPullback jP (pullback.fst fk fk) (pullback.fst f₀ f₀) i₀ := by
    refine IsPullback.of_right (h₁₂ := pullback.snd f₀ f₀) (v₁₃ := f₀) (h₂₂ := f₀) ?_ hj1 (IsPullback.of_hasPullback f₀ f₀).flip
    rw [hj2]
    exact hrect
  refine ⟨?_, htop.paste_vert hi₀⟩
  exact MorphismProperty.of_isPullback htop.flip inferInstance

end S_AlgebraicGeometry_isAffineHom_and_isPullback_pullback_lift_of_isPullback
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_isAffineHom_and_isPullback_pullback_lift_of_isPullback.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.isAffineHom_and_isPullback_pullback_lift_of_isPullback
    {T k : Type u} [CommRing T] [CommRing k] (ρ : T →+* k)
    {A₀ Ak : Scheme.{u}} (f₀ : A₀ ⟶ Spec (CommRingCat.of T)) (fk : Ak ⟶ Spec (CommRingCat.of k))
    (i₀ : Ak ⟶ A₀) [IsAffineHom i₀] (hi₀ : IsPullback i₀ fk f₀ (Spec.map (CommRingCat.ofHom ρ))) :
    IsAffineHom (pullback.lift (pullback.fst fk fk ≫ i₀) (pullback.snd fk fk ≫ i₀)
          (by rw [Category.assoc, Category.assoc, hi₀.w, ← Category.assoc, ← Category.assoc, pullback.condition])) ∧
    IsPullback (pullback.lift (pullback.fst fk fk ≫ i₀) (pullback.snd fk fk ≫ i₀)
          (by rw [Category.assoc, Category.assoc, hi₀.w, ← Category.assoc, ← Category.assoc, pullback.condition]))
      (pullback.fst fk fk ≫ fk) (pullback.fst f₀ f₀ ≫ f₀) (Spec.map (CommRingCat.ofHom ρ)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isAffineHom_and_isPullback_pullback_lift_of_isPullback.solution

end
