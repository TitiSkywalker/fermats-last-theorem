module

public import Mathlib
public import P2M.Sol.S_AlgebraicGeometry_isIntegral_of_smooth_of_preconnectedSpace
public import P2M.Sol.S_AlgebraicGeometry_pullback_snd_specMap_comp_of_isStableUnderBaseChange
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_isIntegral_pullback_of_geometricallyConnected_of_smooth_pullback_snd
attribute [-simp] RegularLocalRingQuotientAscent.dualNumberFst_apply

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {R K L : Type u} [CommRing R] [Field K] [Field L] (i : R →+* K) (j : K →+* L)
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R))
    [Smooth (pullback.snd f (Spec.map (CommRingCat.ofHom i)))]
    [GeometricallyConnected (pullback.snd f (Spec.map (CommRingCat.ofHom i)))] :
    IsIntegral (pullback f (Spec.map (CommRingCat.ofHom (j.comp i)))) := by
  haveI hS : Smooth (pullback.snd f (Spec.map (CommRingCat.ofHom (j.comp i)))) :=
    AlgebraicGeometry.pullback_snd_specMap_comp_of_isStableUnderBaseChange @Smooth i j f ‹_›
  haveI hG : GeometricallyConnected (pullback.snd f (Spec.map (CommRingCat.ofHom (j.comp i)))) :=
    AlgebraicGeometry.pullback_snd_specMap_comp_of_isStableUnderBaseChange @GeometricallyConnected i j f ‹_›
  haveI : ConnectedSpace ↥(pullback f (Spec.map (CommRingCat.ofHom (j.comp i)))) :=
    GeometricallyConnected.connectedSpace_of_subsingleton (pullback.snd f (Spec.map (CommRingCat.ofHom (j.comp i))))
  exact AlgebraicGeometry.isIntegral_of_smooth_of_preconnectedSpace
    (pullback.snd f (Spec.map (CommRingCat.ofHom (j.comp i))))

end S_AlgebraicGeometry_isIntegral_pullback_of_geometricallyConnected_of_smooth_pullback_snd
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_isIntegral_pullback_of_geometricallyConnected_of_smooth_pullback_snd.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] RegularLocalRingQuotientAscent.dualNumberFst_apply

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits open AlgebraicGeometry hiding isIntegral_of_smooth_of_preconnectedSpace

theorem AlgebraicGeometry.isIntegral_pullback_of_geometricallyConnected_of_smooth_pullback_snd
    {R K L : Type u} [CommRing R] [Field K] [Field L] (i : R →+* K) (j : K →+* L)
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R))
    [Smooth (pullback.snd f (Spec.map (CommRingCat.ofHom i)))]
    [GeometricallyConnected (pullback.snd f (Spec.map (CommRingCat.ofHom i)))] :
    IsIntegral (pullback f (Spec.map (CommRingCat.ofHom (j.comp i)))) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isIntegral_pullback_of_geometricallyConnected_of_smooth_pullback_snd.solution

end
