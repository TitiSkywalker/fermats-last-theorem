module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsLocalRing_surjective_of_isAdicComplete_of_maximalIdeal_le_map_sup_sq

set_option autoImplicit false

theorem solution
    {R S : Type} [CommRing R] [CommRing S] [IsLocalRing R] [IsLocalRing S] [IsNoetherianRing S]
    [IsAdicComplete (IsLocalRing.maximalIdeal R) R] [IsAdicComplete (IsLocalRing.maximalIdeal S) S]
    (f : R →+* S) (hloc : ∀ r ∈ IsLocalRing.maximalIdeal R, f r ∈ IsLocalRing.maximalIdeal S)
    (hres : ∀ s : S, ∃ r : R, s - f r ∈ IsLocalRing.maximalIdeal S)
    (hcot : IsLocalRing.maximalIdeal S ≤
      (IsLocalRing.maximalIdeal R).map f ⊔ IsLocalRing.maximalIdeal S ^ 2) :
    Function.Surjective f := by
  classical
  have hmap_le : (IsLocalRing.maximalIdeal R).map f ≤ IsLocalRing.maximalIdeal S := by
    rw [Ideal.map_le_iff_le_comap]
    intro r hr
    exact hloc r hr
  have heq : IsLocalRing.maximalIdeal S = (IsLocalRing.maximalIdeal R).map f := by
    refine le_antisymm ?_ hmap_le
    apply Submodule.le_of_le_smul_of_le_jacobson_bot (I := IsLocalRing.maximalIdeal S)
      (IsNoetherian.noetherian _) (IsLocalRing.maximalIdeal_le_jacobson _)
    rw [Ideal.smul_eq_mul, ← pow_two]
    exact hcot
  haveI : IsHausdorff ((IsLocalRing.maximalIdeal R).map f) S := by rw [← heq]; infer_instance
  apply surjective_of_mk_map_comp_surjective (I := IsLocalRing.maximalIdeal R) f
  intro y
  obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective y
  obtain ⟨r, hr⟩ := hres s
  refine ⟨r, ?_⟩
  rw [RingHom.comp_apply, eq_comm, Ideal.Quotient.mk_eq_mk_iff_sub_mem, ← heq]
  exact hr

end S_IsLocalRing_surjective_of_isAdicComplete_of_maximalIdeal_le_map_sup_sq
end P2MW
end

-- merged from Theorems/Thm_IsLocalRing_surjective_of_isAdicComplete_of_maximalIdeal_le_map_sup_sq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem IsLocalRing.surjective_of_isAdicComplete_of_maximalIdeal_le_map_sup_sq
    {R S : Type} [CommRing R] [CommRing S] [IsLocalRing R] [IsLocalRing S] [IsNoetherianRing S]
    [IsAdicComplete (IsLocalRing.maximalIdeal R) R] [IsAdicComplete (IsLocalRing.maximalIdeal S) S]
    (f : R →+* S) (hloc : ∀ r ∈ IsLocalRing.maximalIdeal R, f r ∈ IsLocalRing.maximalIdeal S)
    (hres : ∀ s : S, ∃ r : R, s - f r ∈ IsLocalRing.maximalIdeal S)
    (hcot : IsLocalRing.maximalIdeal S ≤
      (IsLocalRing.maximalIdeal R).map f ⊔ IsLocalRing.maximalIdeal S ^ 2) :
    Function.Surjective f := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_surjective_of_isAdicComplete_of_maximalIdeal_le_map_sup_sq.solution

end
