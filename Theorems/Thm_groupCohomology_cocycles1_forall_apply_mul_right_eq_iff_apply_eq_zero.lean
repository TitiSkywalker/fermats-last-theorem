module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_groupCohomology_cocycles1_forall_apply_mul_right_eq_iff_apply_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory Module groupCohomology

universe u
theorem groupCohomology.cocycles1_forall_apply_mul_right_eq_iff_apply_eq_zero {k G : Type u} [CommRing k] [Group G] {M : Rep k G} (c : cocycles₁ M) (u : G) :
    (∀ g : G, c (g * u) = c g) ↔ c u = 0 := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_cocycles1_forall_apply_mul_right_eq_iff_apply_eq_zero.solution
