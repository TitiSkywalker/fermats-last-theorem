module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_exists_mem_isClosed_singleton_ne_of_isIrreducible

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    (k : Type u) [Field k] {X : Scheme.{u}} (t : X ⟶ Spec (CommRingCat.of k)) [LocallyOfFiniteType t]
    (Z : Set X) (hZ : IsClosed Z) (hZ' : IsIrreducible Z)
    (x : X) (hxZ : x ∈ Z) (hx : IsClosed ({x} : Set X)) (hne : Z ≠ {x}) :
    ∃ x' ∈ Z, IsClosed ({x'} : Set X) ∧ x' ≠ x := by
  haveI : JacobsonSpace X := LocallyOfFiniteType.jacobsonSpace t
  by_contra h
  push Not at h
  apply hne
  have hsub : Z ∩ closedPoints X ⊆ {x} := by
    rintro y ⟨hyZ, hy⟩
    exact h y hyZ (mem_closedPoints_iff.mp hy)
  have h1 : Z ⊆ {x} := by
    rw [← JacobsonSpace.closure_inter_closedPoints hZ]
    exact (closure_mono hsub).trans hx.closure_subset
  exact Set.Subset.antisymm h1 (Set.singleton_subset_iff.mpr hxZ)

end S_AlgebraicGeometry_exists_mem_isClosed_singleton_ne_of_isIrreducible
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_exists_mem_isClosed_singleton_ne_of_isIrreducible.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.exists_mem_isClosed_singleton_ne_of_isIrreducible
    (k : Type u) [Field k] {X : Scheme.{u}} (t : X ⟶ Spec (CommRingCat.of k)) [LocallyOfFiniteType t]
    (Z : Set X) (hZ : IsClosed Z) (hZ' : IsIrreducible Z)
    (x : X) (hxZ : x ∈ Z) (hx : IsClosed ({x} : Set X)) (hne : Z ≠ {x}) :
    ∃ x' ∈ Z, IsClosed ({x'} : Set X) ∧ x' ≠ x := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_mem_isClosed_singleton_ne_of_isIrreducible.solution

end
