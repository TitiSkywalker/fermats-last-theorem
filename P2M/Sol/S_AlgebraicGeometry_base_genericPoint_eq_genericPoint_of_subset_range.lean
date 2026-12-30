module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_base_genericPoint_eq_genericPoint_of_subset_range

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {Z X : Scheme.{u}} [IrreducibleSpace ↥Z] [IsIntegral X] (q : Z ⟶ X) (U : X.Opens)
    (hU : (U : Set ↥X).Nonempty) (hsub : (U : Set ↥X) ⊆ Set.range q.base) :
    q.base (genericPoint ↥Z) = genericPoint ↥X := by
  have h1 : IsGenericPoint (q.base (genericPoint ↥Z)) (closure (q.base '' (⊤ : Set ↥Z))) :=
    (genericPoint_spec ↥Z).image q.continuous
  have hdense : closure (q.base '' (⊤ : Set ↥Z)) = (⊤ : Set ↥X) := by
    apply Set.eq_univ_of_univ_subset
    have hUd : Dense (U : Set ↥X) := U.isOpen.dense hU
    rw [← hUd.closure_eq]
    apply closure_minimal _ isClosed_closure
    refine hsub.trans ?_
    rw [Set.top_eq_univ, Set.image_univ]
    exact subset_closure
  rw [hdense] at h1
  exact h1.eq (genericPoint_spec ↥X)

end S_AlgebraicGeometry_base_genericPoint_eq_genericPoint_of_subset_range
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_base_genericPoint_eq_genericPoint_of_subset_range.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.base_genericPoint_eq_genericPoint_of_subset_range
    {Z X : Scheme.{u}} [IrreducibleSpace ↥Z] [IsIntegral X] (q : Z ⟶ X) (U : X.Opens)
    (hU : (U : Set ↥X).Nonempty) (hsub : (U : Set ↥X) ⊆ Set.range q.base) :
    q.base (genericPoint ↥Z) = genericPoint ↥X := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_base_genericPoint_eq_genericPoint_of_subset_range.solution

end
