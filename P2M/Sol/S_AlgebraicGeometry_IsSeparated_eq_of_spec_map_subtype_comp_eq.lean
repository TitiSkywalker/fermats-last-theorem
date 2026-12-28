module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_IsSeparated_eq_of_spec_map_subtype_comp_eq

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem solution
    {X Y : Scheme.{0}} (f : X ⟶ Y) [IsSeparated f]
    {Ω : Type} [Field Ω] (A : ValuationSubring Ω)
    (s₁ s₂ : Spec (CommRingCat.of ↥A) ⟶ X)
    (h : Spec.map (CommRingCat.ofHom A.subtype) ≫ s₁ = Spec.map (CommRingCat.ofHom A.subtype) ≫ s₂)
    (hf : s₁ ≫ f = s₂ ≫ f) : s₁ = s₂ := by
  have hA : CommRingCat.ofHom A.subtype = CommRingCat.ofHom (algebraMap (↥A) Ω) := rfl
  let S : ValuativeCommSq f :=
    { R := ↥A
      K := Ω
      i₁ := Spec.map (CommRingCat.ofHom (algebraMap (↥A) Ω)) ≫ s₁
      i₂ := s₁ ≫ f
      commSq := ⟨by rw [Category.assoc]⟩ }
  have hsub : Subsingleton S.commSq.LiftStruct := IsSeparated.valuativeCriterion f S
  let l₁ : S.commSq.LiftStruct := ⟨s₁, rfl, rfl⟩
  let l₂ : S.commSq.LiftStruct := ⟨s₂, by rw [← hA]; exact h.symm, hf.symm⟩
  have := hsub.elim l₁ l₂
  exact congrArg CommSq.LiftStruct.l this

end S_AlgebraicGeometry_IsSeparated_eq_of_spec_map_subtype_comp_eq
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_IsSeparated_eq_of_spec_map_subtype_comp_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option Elab.async false
set_option Elab.async true
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.IsSeparated.eq_of_spec_map_subtype_comp_eq
    {X Y : Scheme.{0}} (f : X ⟶ Y) [IsSeparated f]
    {Ω : Type} [Field Ω] (A : ValuationSubring Ω)
    (s₁ s₂ : Spec (CommRingCat.of ↥A) ⟶ X)
    (h : Spec.map (CommRingCat.ofHom A.subtype) ≫ s₁ = Spec.map (CommRingCat.ofHom A.subtype) ≫ s₂)
    (hf : s₁ ≫ f = s₂ ≫ f) : s₁ = s₂ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_IsSeparated_eq_of_spec_map_subtype_comp_eq.solution

end
