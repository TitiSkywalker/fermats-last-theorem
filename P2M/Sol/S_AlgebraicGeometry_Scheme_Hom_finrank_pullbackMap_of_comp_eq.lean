module

public import Mathlib
public import P2M.Sol.S_CategoryTheory_IsPullback_fst_pullbackMap_of_comp_eq
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_Hom_finrank_pullbackMap_of_comp_eq

set_option autoImplicit false

universe v w u

open CategoryTheory CategoryTheory.Limits

theorem solution {X X' S T : AlgebraicGeometry.Scheme.{u}}
    (f : X ⟶ S) (f' : X' ⟶ S) (t : T ⟶ S) (π : X' ⟶ X) (hπ : π ≫ f = f')
    [AlgebraicGeometry.Flat π] [AlgebraicGeometry.IsFinite π] (y : ↑(pullback f t)) :
    (pullback.map f' t f t π (𝟙 T) (𝟙 S) (by rw [Category.comp_id, hπ])
        (by rw [Category.comp_id, Category.id_comp])).finrank y =
      π.finrank (pullback.fst f t y) :=
  AlgebraicGeometry.Scheme.Hom.finrank_of_isPullback _ _ _ _
    (CategoryTheory.IsPullback.fst_pullbackMap_of_comp_eq f f' t π hπ) y

end S_AlgebraicGeometry_Scheme_Hom_finrank_pullbackMap_of_comp_eq
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_Hom_finrank_pullbackMap_of_comp_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe v w u

open CategoryTheory CategoryTheory.Limits

theorem AlgebraicGeometry.Scheme.Hom.finrank_pullbackMap_of_comp_eq {X X' S T : AlgebraicGeometry.Scheme.{u}}
    (f : X ⟶ S) (f' : X' ⟶ S) (t : T ⟶ S) (π : X' ⟶ X) (hπ : π ≫ f = f')
    [AlgebraicGeometry.Flat π] [AlgebraicGeometry.IsFinite π] (y : ↑(pullback f t)) :
    (pullback.map f' t f t π (𝟙 T) (𝟙 S) (by rw [Category.comp_id, hπ])
        (by rw [Category.comp_id, Category.id_comp])).finrank y =
      π.finrank (pullback.fst f t y) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Hom_finrank_pullbackMap_of_comp_eq.solution

end
