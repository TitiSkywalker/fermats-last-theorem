module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_cocycles1_forall_apply_mul_right_eq_iff_apply_eq_zero

open CategoryTheory Module groupCohomology

universe u

theorem solution {k G : Type u} [CommRing k] [Group G] {M : Rep k G} (c : cocycles₁ M) (u : G) :
    (∀ g : G, c (g * u) = c g) ↔ c u = 0 := by
  have hcoc := (mem_cocycles₁_iff (A := M) ⇑c).1 c.2
  constructor
  · intro h
    have h1 := h 1
    rw [one_mul, cocycles₁_map_one] at h1
    exact h1
  · intro hu g
    rw [hcoc g u, hu, map_zero, zero_add]

end S_groupCohomology_cocycles1_forall_apply_mul_right_eq_iff_apply_eq_zero
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_cocycles1_forall_apply_mul_right_eq_iff_apply_eq_zero.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory Module groupCohomology

universe u
theorem groupCohomology.cocycles1_forall_apply_mul_right_eq_iff_apply_eq_zero {k G : Type u} [CommRing k] [Group G] {M : Rep k G} (c : cocycles₁ M) (u : G) :
    (∀ g : G, c (g * u) = c g) ↔ c u = 0 := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_cocycles1_forall_apply_mul_right_eq_iff_apply_eq_zero.solution

end
