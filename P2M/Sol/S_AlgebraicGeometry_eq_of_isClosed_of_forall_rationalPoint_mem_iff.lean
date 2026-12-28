module

public import Mathlib
public import P2M.Sol.S_AlgebraicGeometry_jacobsonSpace_of_locallyOfFiniteType
public import P2M.Sol.S_AlgebraicGeometry_exists_over_hom_base_closedPoint_eq_of_isClosed_singleton
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_eq_of_isClosed_of_forall_rationalPoint_mem_iff

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem solution
    {κ : Type u} [Field κ] [IsAlgClosed κ] {Y : Scheme.{u}} (f : Y ⟶ Spec (CommRingCat.of κ)) [LocallyOfFiniteType f]
    {Z₁ Z₂ : Set Y} (h₁ : IsClosed Z₁) (h₂ : IsClosed Z₂)
    (h : ∀ y : Spec (CommRingCat.of κ) ⟶ Y, y ≫ f = 𝟙 _ →
      (y.base (IsLocalRing.closedPoint κ) ∈ Z₁ ↔ y.base (IsLocalRing.closedPoint κ) ∈ Z₂)) :
    Z₁ = Z₂ := by
  haveI : JacobsonSpace Y := AlgebraicGeometry.jacobsonSpace_of_locallyOfFiniteType f

  have key : Z₁ ∩ closedPoints Y = Z₂ ∩ closedPoints Y := by
    ext x
    simp only [Set.mem_inter_iff]
    constructor
    · rintro ⟨hx, hc⟩
      obtain ⟨z, hz⟩ := AlgebraicGeometry.exists_over_hom_base_closedPoint_eq_of_isClosed_singleton κ f x hc
      have hw : z.left ≫ f = 𝟙 _ := Over.w z
      exact ⟨by rw [← hz]; exact (h z.left hw).mp (hz ▸ hx), hc⟩
    · rintro ⟨hx, hc⟩
      obtain ⟨z, hz⟩ := AlgebraicGeometry.exists_over_hom_base_closedPoint_eq_of_isClosed_singleton κ f x hc
      have hw : z.left ≫ f = 𝟙 _ := Over.w z
      exact ⟨by rw [← hz]; exact (h z.left hw).mpr (hz ▸ hx), hc⟩
  rw [← closure_inter_closedPoints h₁, ← closure_inter_closedPoints h₂, key]

end S_AlgebraicGeometry_eq_of_isClosed_of_forall_rationalPoint_mem_iff
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_eq_of_isClosed_of_forall_rationalPoint_mem_iff.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.eq_of_isClosed_of_forall_rationalPoint_mem_iff
    {κ : Type u} [Field κ] [IsAlgClosed κ] {Y : Scheme.{u}} (f : Y ⟶ Spec (CommRingCat.of κ)) [LocallyOfFiniteType f]
    {Z₁ Z₂ : Set Y} (h₁ : IsClosed Z₁) (h₂ : IsClosed Z₂)
    (h : ∀ y : Spec (CommRingCat.of κ) ⟶ Y, y ≫ f = 𝟙 _ →
      (y.base (IsLocalRing.closedPoint κ) ∈ Z₁ ↔ y.base (IsLocalRing.closedPoint κ) ∈ Z₂)) :
    Z₁ = Z₂ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_eq_of_isClosed_of_forall_rationalPoint_mem_iff.solution

end
