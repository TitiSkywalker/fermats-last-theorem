module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_cocycles1_conj_apply_sub_eq

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology

theorem solution
    {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (c : cocycles₁ A) (g s : G) :
    A.ρ g (c (g⁻¹ * s * g)) - c s = A.ρ s (c g) - c g := by
  have hco := (mem_cocycles₁_iff (⇑c)).1 c.2
  have h1 : c (g⁻¹ * s * g) = A.ρ g⁻¹ (c (s * g)) + c g⁻¹ := by
    rw [mul_assoc]; exact hco g⁻¹ (s * g)
  have h2 : c (s * g) = A.ρ s (c g) + c s := hco s g
  rw [h1, map_add, h2, ← Module.End.mul_apply (A.ρ g) (A.ρ g⁻¹), ← map_mul,
    mul_inv_cancel, map_one, Module.End.one_apply, cocycles₁_map_inv c g]
  abel

end S_groupCohomology_cocycles1_conj_apply_sub_eq
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_cocycles1_conj_apply_sub_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
theorem groupCohomology.cocycles1_conj_apply_sub_eq
    {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (c : cocycles₁ A) (g s : G) :
    A.ρ g (c (g⁻¹ * s * g)) - c s = A.ρ s (c g) - c g := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_cocycles1_conj_apply_sub_eq.solution

end
