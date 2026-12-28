module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_eq_of_comp_eq_of_base_closedPoint_eq_of_isIso_residueFieldMap

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {K : Type u} [Field K] {X Y : Scheme.{u}} (f : X ⟶ Y) (u u' : Spec (CommRingCat.of K) ⟶ X) (h : u ≫ f = u' ≫ f)
    (hpt : u.base (IsLocalRing.closedPoint K) = u'.base (IsLocalRing.closedPoint K))
    (hκ : IsIso (f.residueFieldMap (u.base (IsLocalRing.closedPoint K)))) :
    u = u' := by
  obtain ⟨⟨x, φ⟩, rfl⟩ := (Scheme.SpecToEquivOfField K X).symm.surjective u
  obtain ⟨⟨x', φ'⟩, rfl⟩ := (Scheme.SpecToEquivOfField K X).symm.surjective u'
  have hx : x = x' := by
    simpa [Scheme.fromSpecResidueField_apply] using hpt
  subst hx
  have hx0 : ((Scheme.SpecToEquivOfField K X).symm ⟨x, φ⟩).base (IsLocalRing.closedPoint K) = x := by
    simp [Scheme.fromSpecResidueField_apply]
  rw [hx0] at hκ

  have key : (Scheme.SpecToEquivOfField K Y).symm ⟨f.base x, f.residueFieldMap x ≫ φ⟩ =
      (Scheme.SpecToEquivOfField K Y).symm ⟨f.base x, f.residueFieldMap x ≫ φ'⟩ := by
    simp only [Scheme.SpecToEquivOfField, Equiv.coe_fn_symm_mk, Spec.map_comp, Category.assoc,
      Scheme.Hom.SpecMap_residueFieldMap_fromSpecResidueField]
    simpa using h
  have key' := (Scheme.SpecToEquivOfField K Y).symm.injective key
  simp only [Sigma.mk.injEq, heq_eq_eq, true_and] at key'
  have hφ : φ = φ' := by
    haveI := hκ
    exact (cancel_epi (f.residueFieldMap x)).mp key'
  subst hφ
  rfl

end S_AlgebraicGeometry_eq_of_comp_eq_of_base_closedPoint_eq_of_isIso_residueFieldMap
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_eq_of_comp_eq_of_base_closedPoint_eq_of_isIso_residueFieldMap.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.eq_of_comp_eq_of_base_closedPoint_eq_of_isIso_residueFieldMap
    {K : Type u} [Field K] {X Y : Scheme.{u}} (f : X ⟶ Y) (u u' : Spec (CommRingCat.of K) ⟶ X) (h : u ≫ f = u' ≫ f)
    (hpt : u.base (IsLocalRing.closedPoint K) = u'.base (IsLocalRing.closedPoint K))
    (hκ : IsIso (f.residueFieldMap (u.base (IsLocalRing.closedPoint K)))) :
    u = u' := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_eq_of_comp_eq_of_base_closedPoint_eq_of_isIso_residueFieldMap.solution

end
