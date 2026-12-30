module

public import Mathlib
public import P2M.Sol.S_AlgebraicGeometry_GeometricallyIrreducible_of_irreducibleSpace_of_isAlgClosed
public import Theorems.Thm_AlgebraicGeometry_GeometricallyReduced_of_isReduced_of_perfectField
public import P2M.Sol.S_AlgebraicGeometry_GeometricallyIntegral_of_isPullback_of_geometricallyIntegral
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_isIntegral_and_isIntegral_pullback_of_isIntegral_pullback_of_isAlgClosed

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry
open CategoryTheory.Limits

theorem solution
    (K : Type) [Field K] (X : Scheme.{0}) (πX : X ⟶ Spec (CommRingCat.of K)) [LocallyOfFiniteType πX]
    (L : Type) [Field L] [IsAlgClosed L] [Algebra K L]
    (hL : IsIntegral (CategoryTheory.Limits.pullback πX (Spec.map (CommRingCat.ofHom (algebraMap K L))))) :
    IsIntegral X ∧
      ∀ (k : Type) [Field k] [IsAlgClosed k] [Algebra K k],
        IsIntegral (CategoryTheory.Limits.pullback πX (Spec.map (CommRingCat.ofHom (algebraMap K k)))) := by
  let ιL := Spec.map (CommRingCat.ofHom (algebraMap K L))
  let fL : pullback πX ιL ⟶ Spec (CommRingCat.of L) := pullback.snd πX ιL
  haveI : IsIntegral (pullback πX ιL) := hL
  haveI : LocallyOfFiniteType fL := inferInstance
  haveI : GeometricallyIrreducible fL :=
    AlgebraicGeometry.GeometricallyIrreducible.of_irreducibleSpace_of_isAlgClosed fL
  haveI : GeometricallyReduced fL :=
    AlgebraicGeometry.GeometricallyReduced.of_isReduced_of_perfectField fL
  haveI : GeometricallyIntegral fL :=
    GeometricallyIntegral.of_geometricallyReduced_of_geometricallyIrreducible fL
  haveI hGI : GeometricallyIntegral πX :=
    AlgebraicGeometry.GeometricallyIntegral.of_isPullback_of_geometricallyIntegral πX fL (pullback.fst πX ιL)
      (IsPullback.of_hasPullback πX ιL)
  refine ⟨GeometricallyIntegral.isIntegral_of_subsingleton πX, fun k _ _ _ => ?_⟩
  exact pullback_of_geometrically (GeometricallyIntegral.eq_geometrically ▸ hGI) k
    (Spec.map (CommRingCat.ofHom (algebraMap K k)))

end S_AlgebraicGeometry_isIntegral_and_isIntegral_pullback_of_isIntegral_pullback_of_isAlgClosed
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_isIntegral_and_isIntegral_pullback_of_isIntegral_pullback_of_isAlgClosed.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.isIntegral_and_isIntegral_pullback_of_isIntegral_pullback_of_isAlgClosed
    (K : Type) [Field K] (X : Scheme.{0}) (πX : X ⟶ Spec (CommRingCat.of K)) [LocallyOfFiniteType πX]
    (L : Type) [Field L] [IsAlgClosed L] [Algebra K L]
    (hL : IsIntegral (CategoryTheory.Limits.pullback πX (Spec.map (CommRingCat.ofHom (algebraMap K L))))) :
    IsIntegral X ∧
      ∀ (k : Type) [Field k] [IsAlgClosed k] [Algebra K k],
        IsIntegral (CategoryTheory.Limits.pullback πX (Spec.map (CommRingCat.ofHom (algebraMap K k)))) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isIntegral_and_isIntegral_pullback_of_isIntegral_pullback_of_isAlgClosed.solution

end
