module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Flat_isDomain_stalk_of_isDomain_stalk

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem solution
    {Y Z : Scheme.{u}} (h : Y ⟶ Z) [Flat h] (y : Y) [IsDomain (Y.presheaf.stalk y)] :
    IsDomain (Z.presheaf.stalk (h y)) := by
  have hflat : (h.stalkMap y).hom.Flat := Flat.stalkMap h y
  letI := (h.stalkMap y).hom.toAlgebra
  haveI : Module.Flat (Z.presheaf.stalk (h y)) (Y.presheaf.stalk y) := hflat
  haveI : IsLocalHom (algebraMap (Z.presheaf.stalk (h y)) (Y.presheaf.stalk y)) := by
    rw [RingHom.algebraMap_toAlgebra]; infer_instance
  haveI : Module.FaithfullyFlat (Z.presheaf.stalk (h y)) (Y.presheaf.stalk y) :=
    Module.FaithfullyFlat.of_flat_of_isLocalHom
  have hinj : Function.Injective (algebraMap (Z.presheaf.stalk (h y)) (Y.presheaf.stalk y)) :=
    (RingHom.faithfullyFlat_algebraMap_iff.mpr inferInstance).injective
  exact hinj.isDomain _

end S_AlgebraicGeometry_Flat_isDomain_stalk_of_isDomain_stalk
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_Flat_isDomain_stalk_of_isDomain_stalk.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.Flat.isDomain_stalk_of_isDomain_stalk
    {Y Z : Scheme.{u}} (h : Y ⟶ Z) [Flat h] (y : Y) [IsDomain (Y.presheaf.stalk y)] :
    IsDomain (Z.presheaf.stalk (h y)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Flat_isDomain_stalk_of_isDomain_stalk.solution

end
