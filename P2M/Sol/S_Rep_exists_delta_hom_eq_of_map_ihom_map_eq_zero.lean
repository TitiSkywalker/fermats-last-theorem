module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_exists_delta_hom_eq_of_map_ihom_map_eq_zero

set_option autoImplicit false
open CategoryTheory

namespace ExtLes1
open groupCohomology

universe u
variable {k G : Type u} [CommRing k] [Group G] (R : Rep k G)

noncomputable def clsE (Y : Rep k G) : (R ⟶ Y) ≃ₗ[k] groupCohomology ((ihom R).obj Y) 0 :=
  (Representation.linHom.invariantsEquivRepHom R Y).symm ≪≫ₗ (H0Iso ((ihom R).obj Y)).toLinearEquiv.symm

variable {T : ShortComplex (Rep k G)} (hT : (T.map (ihom R)).ShortExact)
include hT

lemma exists_delta_eq (x : groupCohomology ((ihom R).obj T.X₁) 1)
    (hx : (map (MonoidHom.id G) ((ihom R).map T.f) 1).hom x = 0) :
    ∃ z : groupCohomology ((ihom R).obj T.X₃) 0, (δ hT 0 1 rfl).hom z = x := by
  have hex := (map_cochainsFunctor_shortExact hT).homology_exact₁ 0 1 rfl
  rw [ShortComplex.moduleCat_exact_iff] at hex
  exact hex x hx

end ExtLes1

open ExtLes1

theorem solution {G : Type} [Group G] (R : Rep ℤ G)
    {T : ShortComplex (Rep ℤ G)} (hT : (T.map (ihom R)).ShortExact)
    (x : groupCohomology ((ihom R).obj T.X₁) 1)
    (hx : (groupCohomology.map (MonoidHom.id G) ((ihom R).map T.f) 1).hom x = 0) :
    ∃ t : R ⟶ T.X₃, (groupCohomology.δ hT 0 1 rfl).hom
        ((groupCohomology.H0Iso ((ihom R).obj T.X₃)).inv ((Representation.linHom.invariantsEquivRepHom R T.X₃).symm t)) = x := by
  obtain ⟨z, hz⟩ := exists_delta_eq R hT x hx
  obtain ⟨t, rfl⟩ := (clsE R T.X₃).surjective z
  exact ⟨t, hz⟩

end S_Rep_exists_delta_hom_eq_of_map_ihom_map_eq_zero
end P2MW
end

-- merged from Theorems/Thm_Rep_exists_delta_hom_eq_of_map_ihom_map_eq_zero.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory

theorem Rep.exists_delta_hom_eq_of_map_ihom_map_eq_zero {G : Type} [Group G] (R : Rep ℤ G)
    {T : ShortComplex (Rep ℤ G)} (hT : (T.map (ihom R)).ShortExact)
    (x : groupCohomology ((ihom R).obj T.X₁) 1)
    (hx : (groupCohomology.map (MonoidHom.id G) ((ihom R).map T.f) 1).hom x = 0) :
    ∃ t : R ⟶ T.X₃, (groupCohomology.δ hT 0 1 rfl).hom
        ((groupCohomology.H0Iso ((ihom R).obj T.X₃)).inv ((Representation.linHom.invariantsEquivRepHom R T.X₃).symm t)) = x := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_delta_hom_eq_of_map_ihom_map_eq_zero.solution

end
