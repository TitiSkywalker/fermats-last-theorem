module

public import Mathlib
public import P2M.Sol.S_AlgebraicGeometry_existsUnique_section_comp_eq_of_universallyClosed_of_isSeparated
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_existsUnique_section_comp_eq_of_isFinite_valuationSubring

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem solution
    {L : Type u} [Field L] (O : ValuationSubring L)
    {Z : Scheme.{u}} (f : Z ⟶ Spec (CommRingCat.of ↥O)) [IsFinite f]
    (x : Spec (CommRingCat.of L) ⟶ Z) (hx : x ≫ f = Spec.map (CommRingCat.ofHom O.subtype)) :
    ∃! z : Spec (CommRingCat.of ↥O) ⟶ Z, z ≫ f = 𝟙 _ ∧ Spec.map (CommRingCat.ofHom O.subtype) ≫ z = x := by
  haveI : IsProper f := inferInstance
  haveI : UniversallyClosed f := inferInstance
  haveI : IsSeparated f := inferInstance
  exact AlgebraicGeometry.existsUnique_section_comp_eq_of_universallyClosed_of_isSeparated
    (R := ↥O) (K := L) f x hx

end S_AlgebraicGeometry_existsUnique_section_comp_eq_of_isFinite_valuationSubring
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_existsUnique_section_comp_eq_of_isFinite_valuationSubring.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.existsUnique_section_comp_eq_of_isFinite_valuationSubring
    {L : Type u} [Field L] (O : ValuationSubring L)
    {Z : Scheme.{u}} (f : Z ⟶ Spec (CommRingCat.of ↥O)) [IsFinite f]
    (x : Spec (CommRingCat.of L) ⟶ Z) (hx : x ≫ f = Spec.map (CommRingCat.ofHom O.subtype)) :
    ∃! z : Spec (CommRingCat.of ↥O) ⟶ Z, z ≫ f = 𝟙 _ ∧ Spec.map (CommRingCat.ofHom O.subtype) ≫ z = x := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_existsUnique_section_comp_eq_of_isFinite_valuationSubring.solution

end
