module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_algHom_apply_mem_of_moduleFinite

set_option autoImplicit false

theorem solution
    {R : Type} [CommRing R] {L : Type} [Field L] [Algebra R L]
    (A : ValuationSubring L) (hR : ∀ r : R, algebraMap R L r ∈ A)
    {H : Type} [CommRing H] [Algebra R H] [Module.Finite R H]
    (f : H →ₐ[R] L) (h : H) : f h ∈ A := by

  letI : Algebra R A := ((algebraMap R L).codRestrict A.toSubring hR).toAlgebra
  haveI : IsScalarTower R A L := IsScalarTower.of_algebraMap_eq (fun _ => rfl)

  have hint : IsIntegral R (f h) := (Algebra.IsIntegral.isIntegral (R := R) h).map f
  have hintA : IsIntegral A (f h) := hint.tower_top

  obtain ⟨a, ha⟩ := IsIntegrallyClosed.isIntegral_iff.mp hintA
  rw [← ha]
  exact a.2

end S_ValuationSubring_algHom_apply_mem_of_moduleFinite
end P2MW
end

-- merged from Theorems/Thm_ValuationSubring_algHom_apply_mem_of_moduleFinite.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ValuationSubring.algHom_apply_mem_of_moduleFinite
    {R : Type} [CommRing R] {L : Type} [Field L] [Algebra R L]
    (A : ValuationSubring L) (hR : ∀ r : R, algebraMap R L r ∈ A)
    {H : Type} [CommRing H] [Algebra R H] [Module.Finite R H]
    (f : H →ₐ[R] L) (h : H) : f h ∈ A := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_algHom_apply_mem_of_moduleFinite.solution

end
