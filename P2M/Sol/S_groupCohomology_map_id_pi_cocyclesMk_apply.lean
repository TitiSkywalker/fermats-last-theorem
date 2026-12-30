module

public import Mathlib
public import P2M.Sol.S_groupCohomology_map_pi_cocyclesMk_apply
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_map_id_pi_cocyclesMk_apply

set_option autoImplicit false
open CategoryTheory groupCohomology

theorem solution
    {k G : Type} [CommRing k] [Group G] {A B : Rep.{0} k G}
    (φ : A ⟶ B) (n : ℕ) (x : (Fin n → G) → A)
    (hx : (inhomogeneousCochains.d A n).hom x = 0)
    (hx' : (inhomogeneousCochains.d B n).hom (fun g => φ.hom (x g)) = 0) :
    (groupCohomology.map (MonoidHom.id G) φ n).hom (groupCohomology.π A n (groupCohomology.cocyclesMk x hx)) =
      groupCohomology.π B n (groupCohomology.cocyclesMk (fun g => φ.hom (x g)) hx') := groupCohomology.map_pi_cocyclesMk_apply (MonoidHom.id G) φ n x hx hx'

end S_groupCohomology_map_id_pi_cocyclesMk_apply
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_map_id_pi_cocyclesMk_apply.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory groupCohomology

theorem groupCohomology.map_id_pi_cocyclesMk_apply
    {k G : Type} [CommRing k] [Group G] {A B : Rep.{0} k G}
    (φ : A ⟶ B) (n : ℕ) (x : (Fin n → G) → A)
    (hx : (inhomogeneousCochains.d A n).hom x = 0)
    (hx' : (inhomogeneousCochains.d B n).hom (fun g => φ.hom (x g)) = 0) :
    (groupCohomology.map (MonoidHom.id G) φ n).hom (groupCohomology.π A n (groupCohomology.cocyclesMk x hx)) =
      groupCohomology.π B n (groupCohomology.cocyclesMk (fun g => φ.hom (x g)) hx') := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_map_id_pi_cocyclesMk_apply.solution

end
