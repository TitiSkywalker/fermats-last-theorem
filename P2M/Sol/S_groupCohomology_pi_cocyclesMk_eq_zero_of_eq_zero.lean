module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_pi_cocyclesMk_eq_zero_of_eq_zero

set_option autoImplicit false
open CategoryTheory groupCohomology

theorem solution
    {k G : Type} [CommRing k] [Group G] (A : Rep.{0} k G) (n : ℕ) (x : (Fin n → G) → A)
    (hx : (inhomogeneousCochains.d A n).hom x = 0) (h0 : x = 0) :
    groupCohomology.π A n (groupCohomology.cocyclesMk x hx) = 0 := by
  subst h0
  have h0' : groupCohomology.cocyclesMk (0 : (Fin n → G) → A) hx = 0 := by
    apply (ModuleCat.mono_iff_injective (groupCohomology.iCocycles A n)).mp inferInstance
    show (groupCohomology.iCocycles A n).hom (groupCohomology.cocyclesMk 0 hx) = (groupCohomology.iCocycles A n).hom 0
    rw [map_zero]
    exact groupCohomology.iCocycles_mk 0 hx
  rw [h0', map_zero]

end S_groupCohomology_pi_cocyclesMk_eq_zero_of_eq_zero
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_pi_cocyclesMk_eq_zero_of_eq_zero.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory groupCohomology

theorem groupCohomology.pi_cocyclesMk_eq_zero_of_eq_zero
    {k G : Type} [CommRing k] [Group G] (A : Rep.{0} k G) (n : ℕ) (x : (Fin n → G) → A)
    (hx : (inhomogeneousCochains.d A n).hom x = 0) (h0 : x = 0) :
    groupCohomology.π A n (groupCohomology.cocyclesMk x hx) = 0 := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_pi_cocyclesMk_eq_zero_of_eq_zero.solution

end
