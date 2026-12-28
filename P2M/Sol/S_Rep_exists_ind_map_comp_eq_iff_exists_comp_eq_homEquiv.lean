module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_exists_ind_map_comp_eq_iff_exists_comp_eq_homEquiv

set_option autoImplicit false
open CategoryTheory

theorem solution
    {G : Type} [Group G] (H : Subgroup G) {R₀ P₀ : Rep ℤ ↥H} (f₀ : R₀ ⟶ P₀) (C : Rep ℤ G)
    (φ : (Rep.indFunctor ℤ H.subtype).obj R₀ ⟶ C) :
    (∃ χ : (Rep.indFunctor ℤ H.subtype).obj P₀ ⟶ C, (Rep.indFunctor ℤ H.subtype).map f₀ ≫ χ = φ) ↔
      ∃ χ₀ : P₀ ⟶ Rep.res H.subtype C, f₀ ≫ χ₀ = (Rep.indResAdjunction ℤ H.subtype).homEquiv R₀ C φ := by
  constructor
  · rintro ⟨χ, rfl⟩
    exact ⟨(Rep.indResAdjunction ℤ H.subtype).homEquiv P₀ C χ,
      ((Rep.indResAdjunction ℤ H.subtype).homEquiv_naturality_left f₀ χ).symm⟩
  · rintro ⟨χ₀, h⟩
    refine ⟨((Rep.indResAdjunction ℤ H.subtype).homEquiv P₀ C).symm χ₀, ?_⟩
    apply ((Rep.indResAdjunction ℤ H.subtype).homEquiv R₀ C).injective
    rw [Adjunction.homEquiv_naturality_left, Equiv.apply_symm_apply, h]

end S_Rep_exists_ind_map_comp_eq_iff_exists_comp_eq_homEquiv
end P2MW
end

-- merged from Theorems/Thm_Rep_exists_ind_map_comp_eq_iff_exists_comp_eq_homEquiv.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory

theorem Rep.exists_ind_map_comp_eq_iff_exists_comp_eq_homEquiv
    {G : Type} [Group G] (H : Subgroup G) {R₀ P₀ : Rep ℤ ↥H} (f₀ : R₀ ⟶ P₀) (C : Rep ℤ G)
    (φ : (Rep.indFunctor ℤ H.subtype).obj R₀ ⟶ C) :
    (∃ χ : (Rep.indFunctor ℤ H.subtype).obj P₀ ⟶ C, (Rep.indFunctor ℤ H.subtype).map f₀ ≫ χ = φ) ↔
      ∃ χ₀ : P₀ ⟶ Rep.res H.subtype C, f₀ ≫ χ₀ = (Rep.indResAdjunction ℤ H.subtype).homEquiv R₀ C φ := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_ind_map_comp_eq_iff_exists_comp_eq_homEquiv.solution

end
