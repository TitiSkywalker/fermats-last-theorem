module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsPrimitiveRoot_exists_ringHom_zeta_eq_of_isCyclotomicExtension

set_option autoImplicit false

open IsLocalRing Polynomial

theorem solution
    (n : ℕ) [NeZero n] (K : Type*) [Field K] [Algebra ℚ K] [IsCyclotomicExtension {n} ℚ K]
    (L : Type*) [Field L] [CharZero L] (ξ : L) (hξ : IsPrimitiveRoot ξ n) :
    ∃ φ : K →+* L, φ (IsCyclotomicExtension.zeta n ℚ K) = ξ := by
  classical
  have hζ := IsCyclotomicExtension.zeta_spec n ℚ K
  have hirr : Irreducible (cyclotomic n ℚ) := cyclotomic.irreducible_rat (NeZero.pos n)
  let E := hζ.embeddingsEquivPrimitiveRoots L hirr
  have hξmem : ξ ∈ primitiveRoots n L := (mem_primitiveRoots (NeZero.pos n)).mpr hξ
  let φ : K →ₐ[ℚ] L := E.symm ⟨ξ, hξmem⟩
  refine ⟨φ.toRingHom, ?_⟩
  have : (E φ : L) = φ (IsCyclotomicExtension.zeta n ℚ K) := hζ.embeddingsEquivPrimitiveRoots_apply_coe L hirr φ
  rw [show E φ = ⟨ξ, hξmem⟩ from E.apply_symm_apply _] at this
  exact this.symm

end S_IsPrimitiveRoot_exists_ringHom_zeta_eq_of_isCyclotomicExtension
end P2MW
end

-- merged from Theorems/Thm_IsPrimitiveRoot_exists_ringHom_zeta_eq_of_isCyclotomicExtension.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsLocalRing Polynomial

theorem IsPrimitiveRoot.exists_ringHom_zeta_eq_of_isCyclotomicExtension
    (n : ℕ) [NeZero n] (K : Type*) [Field K] [Algebra ℚ K] [IsCyclotomicExtension {n} ℚ K]
    (L : Type*) [Field L] [CharZero L] (ξ : L) (hξ : IsPrimitiveRoot ξ n) :
    ∃ φ : K →+* L, φ (IsCyclotomicExtension.zeta n ℚ K) = ξ := by p2m_exact_reverting @_root_.P2MW.S_IsPrimitiveRoot_exists_ringHom_zeta_eq_of_isCyclotomicExtension.solution

end
