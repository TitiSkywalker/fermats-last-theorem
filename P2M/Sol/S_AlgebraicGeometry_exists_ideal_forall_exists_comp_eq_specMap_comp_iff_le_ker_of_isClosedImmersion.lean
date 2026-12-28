module

public import Mathlib
public import P2M.Sol.S_AlgebraicGeometry_IsClosedImmersion_exists_ideal_forall_exists_comp_eq_specMap_iff_forall_map_eq_zero
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_exists_ideal_forall_exists_comp_eq_specMap_comp_iff_le_ker_of_isClosedImmersion

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {R : Type u} [CommRing R] {X Z : Scheme.{u}} (ι : Z ⟶ X) [IsClosedImmersion ι]
    (y : Spec (CommRingCat.of R) ⟶ X) :
    ∃ J : Ideal R, ∀ (R' : Type u) [CommRing R'] (ψ : R →+* R'),
      (∃ z : Spec (CommRingCat.of R') ⟶ Z, z ≫ ι = Spec.map (CommRingCat.ofHom ψ) ≫ y) ↔ J ≤ RingHom.ker ψ := by
  haveI : IsClosedImmersion (pullback.snd ι y) := inferInstance
  obtain ⟨J, hJ⟩ := AlgebraicGeometry.IsClosedImmersion.exists_ideal_forall_exists_comp_eq_specMap_iff_forall_map_eq_zero
    (pullback.snd ι y)
  refine ⟨J, fun R' _ ψ => ?_⟩
  constructor
  · rintro ⟨z, hz⟩
    have h1 : ∀ x ∈ J, ψ x = 0 :=
      (hJ R' ψ).mp ⟨pullback.lift z (Spec.map (CommRingCat.ofHom ψ)) hz, pullback.lift_snd _ _ _⟩
    exact fun x hx => (RingHom.mem_ker).mpr (h1 x hx)
  · intro hle
    obtain ⟨t, ht⟩ := (hJ R' ψ).mpr (fun x hx => (RingHom.mem_ker).mp (hle hx))
    exact ⟨t ≫ pullback.fst ι y, by rw [Category.assoc, pullback.condition, ← Category.assoc, ht]⟩

end S_AlgebraicGeometry_exists_ideal_forall_exists_comp_eq_specMap_comp_iff_le_ker_of_isClosedImmersion
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_exists_ideal_forall_exists_comp_eq_specMap_comp_iff_le_ker_of_isClosedImmersion.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.exists_ideal_forall_exists_comp_eq_specMap_comp_iff_le_ker_of_isClosedImmersion
    {R : Type u} [CommRing R] {X Z : Scheme.{u}} (ι : Z ⟶ X) [IsClosedImmersion ι]
    (y : Spec (CommRingCat.of R) ⟶ X) :
    ∃ J : Ideal R, ∀ (R' : Type u) [CommRing R'] (ψ : R →+* R'),
      (∃ z : Spec (CommRingCat.of R') ⟶ Z, z ≫ ι = Spec.map (CommRingCat.ofHom ψ) ≫ y) ↔ J ≤ RingHom.ker ψ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_ideal_forall_exists_comp_eq_specMap_comp_iff_le_ker_of_isClosedImmersion.solution

end
