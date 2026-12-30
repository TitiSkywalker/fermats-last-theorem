module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_surjective_specMap_of_surjective_of_ker_le_nilradical

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem solution
    {R S : Type u} [CommRing R] [CommRing S] (f : R →+* S) (hf : Function.Surjective f)
    (hker : RingHom.ker f ≤ nilradical R) :
    Surjective (Spec.map (CommRingCat.ofHom f)) := by
  have h := PrimeSpectrum.isHomeomorph_comap f (fun x => ⟨1, one_pos, by simpa using hf x⟩) hker
  exact ⟨fun x => by
    obtain ⟨y, hy⟩ := h.surjective x
    exact ⟨y, hy⟩⟩

end S_AlgebraicGeometry_surjective_specMap_of_surjective_of_ker_le_nilradical
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_surjective_specMap_of_surjective_of_ker_le_nilradical.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.surjective_specMap_of_surjective_of_ker_le_nilradical
    {R S : Type u} [CommRing R] [CommRing S] (f : R →+* S) (hf : Function.Surjective f)
    (hker : RingHom.ker f ≤ nilradical R) :
    Surjective (Spec.map (CommRingCat.ofHom f)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_surjective_specMap_of_surjective_of_ker_le_nilradical.solution

end
