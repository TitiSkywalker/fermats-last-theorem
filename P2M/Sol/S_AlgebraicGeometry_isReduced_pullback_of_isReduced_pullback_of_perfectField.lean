module

public import Mathlib
public import Theorems.Thm_AlgebraicGeometry_GeometricallyReduced_of_isReduced_of_perfectField
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_isReduced_pullback_of_isReduced_pullback_of_perfectField

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {X S : Scheme.{u}} (f : X ⟶ S) [LocallyOfFiniteType f]
    {κ₀ : Type u} [Field κ₀] [PerfectField κ₀] (x₀ : Spec (CommRingCat.of κ₀) ⟶ S)
    [IsReduced (pullback f x₀)]
    {k : Type u} [Field k] (ι : κ₀ →+* k) (x : Spec (CommRingCat.of k) ⟶ S)
    (hx : x = Spec.map (CommRingCat.ofHom ι) ≫ x₀) :
    IsReduced (pullback f x) := by
  subst hx
  haveI : GeometricallyReduced (pullback.snd f x₀) :=
    AlgebraicGeometry.GeometricallyReduced.of_isReduced_of_perfectField (pullback.snd f x₀)
  haveI : IsReduced (pullback (pullback.snd f x₀) (Spec.map (CommRingCat.ofHom ι))) :=
    pullback_of_geometrically (GeometricallyReduced.geometrically_isReduced (f := pullback.snd f x₀)) k
      (Spec.map (CommRingCat.ofHom ι))
  exact isReduced_of_isOpenImmersion (pullbackLeftPullbackSndIso f x₀ (Spec.map (CommRingCat.ofHom ι))).inv

end S_AlgebraicGeometry_isReduced_pullback_of_isReduced_pullback_of_perfectField
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_isReduced_pullback_of_isReduced_pullback_of_perfectField.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.isReduced_pullback_of_isReduced_pullback_of_perfectField
    {X S : Scheme.{u}} (f : X ⟶ S) [LocallyOfFiniteType f]
    {κ₀ : Type u} [Field κ₀] [PerfectField κ₀] (x₀ : Spec (CommRingCat.of κ₀) ⟶ S)
    [IsReduced (pullback f x₀)]
    {k : Type u} [Field k] (ι : κ₀ →+* k) (x : Spec (CommRingCat.of k) ⟶ S)
    (hx : x = Spec.map (CommRingCat.ofHom ι) ≫ x₀) :
    IsReduced (pullback f x) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isReduced_pullback_of_isReduced_pullback_of_perfectField.solution

end
