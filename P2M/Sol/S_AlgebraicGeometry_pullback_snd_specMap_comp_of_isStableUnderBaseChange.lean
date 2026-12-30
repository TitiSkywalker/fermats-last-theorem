module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_pullback_snd_specMap_comp_of_isStableUnderBaseChange

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    (P : MorphismProperty Scheme.{u}) [P.IsStableUnderBaseChange]
    {R S T : Type u} [CommRing R] [CommRing S] [CommRing T] (i : R →+* S) (j : S →+* T)
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R))
    (h : P (pullback.snd f (Spec.map (CommRingCat.ofHom i)))) :
    P (pullback.snd f (Spec.map (CommRingCat.ofHom (j.comp i)))) := by
  have hcomp : Spec.map (CommRingCat.ofHom (j.comp i)) =
      Spec.map (CommRingCat.ofHom j) ≫ Spec.map (CommRingCat.ofHom i) := by
    rw [CommRingCat.ofHom_comp, Spec.map_comp]
  rw [hcomp, ← pullbackLeftPullbackSndIso_inv_snd_snd f (Spec.map (CommRingCat.ofHom i)) (Spec.map (CommRingCat.ofHom j))]
  rw [P.cancel_left_of_respectsIso]
  exact P.pullback_snd _ _ h

end S_AlgebraicGeometry_pullback_snd_specMap_comp_of_isStableUnderBaseChange
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_pullback_snd_specMap_comp_of_isStableUnderBaseChange.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.pullback_snd_specMap_comp_of_isStableUnderBaseChange
    (P : MorphismProperty Scheme.{u}) [P.IsStableUnderBaseChange]
    {R S T : Type u} [CommRing R] [CommRing S] [CommRing T] (i : R →+* S) (j : S →+* T)
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R))
    (h : P (pullback.snd f (Spec.map (CommRingCat.ofHom i)))) :
    P (pullback.snd f (Spec.map (CommRingCat.ofHom (j.comp i)))) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_pullback_snd_specMap_comp_of_isStableUnderBaseChange.solution

end
