module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_isOpen_setOf_forall_preimage_mem_of_universallyClosed

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {Z T Y : Scheme.{u}} (π : Z ⟶ T) [UniversallyClosed π] (φ : Z ⟶ Y) (V : Y.Opens) :
    IsOpen {t : T | ∀ z : Z, π.base z = t → φ.base z ∈ V} := by
  have hset : {t : T | ∀ z : Z, π.base z = t → φ.base z ∈ V} = (π.base '' ((φ.base ⁻¹' (V : Set Y))ᶜ))ᶜ := by
    ext t
    simp only [Set.mem_setOf_eq, Set.mem_compl_iff, Set.mem_image, not_exists, not_and, SetLike.mem_coe]
    constructor
    · intro h z hz hzt; exact hz (h z hzt)
    · intro h z hzt; by_contra hz; exact h z hz hzt
  rw [hset, isOpen_compl_iff]
  refine π.isClosedMap _ ?_
  exact (V.isOpen.preimage φ.continuous).isClosed_compl

end S_AlgebraicGeometry_isOpen_setOf_forall_preimage_mem_of_universallyClosed
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_isOpen_setOf_forall_preimage_mem_of_universallyClosed.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.isOpen_setOf_forall_preimage_mem_of_universallyClosed
    {Z T Y : Scheme.{u}} (π : Z ⟶ T) [UniversallyClosed π] (φ : Z ⟶ Y) (V : Y.Opens) :
    IsOpen {t : T | ∀ z : Z, π.base z = t → φ.base z ∈ V} := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isOpen_setOf_forall_preimage_mem_of_universallyClosed.solution

end
