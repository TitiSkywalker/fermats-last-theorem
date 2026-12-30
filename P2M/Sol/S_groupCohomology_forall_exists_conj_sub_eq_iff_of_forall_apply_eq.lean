module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_forall_exists_conj_sub_eq_iff_of_forall_apply_eq

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology

theorem solution
    {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (S : Subgroup G)
    (htriv : ∀ s ∈ S, ∀ v : A, A.ρ s v = v) (c : cocycles₁ (Rep.res S.subtype A)) :
    (∀ g : G, ∃ a : A, ∀ s t : S, (g⁻¹ * s * g : G) = t →
        A.ρ g (c t) - c s = A.ρ (s : G) a - a) ↔
      ∀ (g : G) (s t : S), (g⁻¹ * s * g : G) = t → A.ρ g (c t) = c s := by
  constructor
  · intro h g s t hst
    obtain ⟨a, ha⟩ := h g
    have := ha s t hst
    rwa [htriv _ s.2, sub_self, sub_eq_zero] at this
  · intro h g
    exact ⟨0, fun s t hst => by rw [h g s t hst, sub_self, map_zero, sub_self]⟩

end S_groupCohomology_forall_exists_conj_sub_eq_iff_of_forall_apply_eq
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_forall_exists_conj_sub_eq_iff_of_forall_apply_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
theorem groupCohomology.forall_exists_conj_sub_eq_iff_of_forall_apply_eq
    {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (S : Subgroup G)
    (htriv : ∀ s ∈ S, ∀ v : A, A.ρ s v = v) (c : cocycles₁ (Rep.res S.subtype A)) :
    (∀ g : G, ∃ a : A, ∀ s t : S, (g⁻¹ * s * g : G) = t →
        A.ρ g (c t) - c s = A.ρ (s : G) a - a) ↔
      ∀ (g : G) (s t : S), (g⁻¹ * s * g : G) = t → A.ρ g (c t) = c s := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_forall_exists_conj_sub_eq_iff_of_forall_apply_eq.solution

end
