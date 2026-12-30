module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_inhomogeneousCochains_d_d_apply

set_option autoImplicit false
open CategoryTheory groupCohomology

theorem solution
    {k G : Type} [CommRing k] [Group G] (A : Rep.{0} k G) (n : ℕ) (y : (Fin n → G) → A) :
    (inhomogeneousCochains.d A (n + 1)).hom ((inhomogeneousCochains.d A n).hom y) = 0 := by
  have h := congrArg (fun T => (ModuleCat.Hom.hom T) y) (inhomogeneousCochains.d_comp_d (A := A) (n := n))
  exact h

end S_groupCohomology_inhomogeneousCochains_d_d_apply
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_inhomogeneousCochains_d_d_apply.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory groupCohomology

theorem groupCohomology.inhomogeneousCochains_d_d_apply
    {k G : Type} [CommRing k] [Group G] (A : Rep.{0} k G) (n : ℕ) (y : (Fin n → G) → A) :
    (inhomogeneousCochains.d A (n + 1)).hom ((inhomogeneousCochains.d A n).hom y) = 0 := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_inhomogeneousCochains_d_d_apply.solution

end
