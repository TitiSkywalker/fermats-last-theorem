module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_groupCohomology_cocycles1_conj_apply_sub_eq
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
