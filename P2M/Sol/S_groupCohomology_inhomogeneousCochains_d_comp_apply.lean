module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_inhomogeneousCochains_d_comp_apply

set_option autoImplicit false
open CategoryTheory groupCohomology

theorem solution
    {k G : Type} [CommRing k] [Group G] {A B : Rep.{0} k G} (φ : A ⟶ B) (n : ℕ)
    (x : (Fin n → G) → A) :
    ((inhomogeneousCochains B).d n (n + 1)).hom (fun g => φ.hom (x g)) =
      fun g => φ.hom (((inhomogeneousCochains A).d n (n + 1)).hom x g) := by
  have h := (cochainsMap (MonoidHom.id G) φ).comm n (n + 1)

  have h2 := congrArg (fun T => (ModuleCat.Hom.hom T) x) h
  simp only [ModuleCat.hom_comp, cochainsMap_id_f_hom_eq_compLeft] at h2
  exact h2

end S_groupCohomology_inhomogeneousCochains_d_comp_apply
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_inhomogeneousCochains_d_comp_apply.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory groupCohomology

theorem groupCohomology.inhomogeneousCochains_d_comp_apply
    {k G : Type} [CommRing k] [Group G] {A B : Rep.{0} k G} (φ : A ⟶ B) (n : ℕ)
    (x : (Fin n → G) → A) :
    ((inhomogeneousCochains B).d n (n + 1)).hom (fun g => φ.hom (x g)) =
      fun g => φ.hom (((inhomogeneousCochains A).d n (n + 1)).hom x g) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_inhomogeneousCochains_d_comp_apply.solution

end
