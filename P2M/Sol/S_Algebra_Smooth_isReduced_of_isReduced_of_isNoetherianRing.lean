module

public import Mathlib
public import P2M.Sol.S_AlgebraicGeometry_Smooth_isReduced_of_isReduced_of_isLocallyNoetherian
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_Smooth_isReduced_of_isReduced_of_isNoetherianRing

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem solution
    (R S : Type u) [CommRing R] [CommRing S] [Algebra R S] [Algebra.Smooth R S]
    [IsReduced R] [IsNoetherianRing R] : IsReduced S := by
  have hsm : AlgebraicGeometry.Smooth (Spec.map (CommRingCat.ofHom (algebraMap R S))) := by
    rw [HasRingHomProperty.Spec_iff (P := @AlgebraicGeometry.Smooth)]
    show (algebraMap R S).Smooth
    rw [RingHom.smooth_algebraMap]
    infer_instance
  have := AlgebraicGeometry.Smooth.isReduced_of_isReduced_of_isLocallyNoetherian
    (Spec.map (CommRingCat.ofHom (algebraMap R S)))
  exact (affine_isReduced_iff (CommRingCat.of S)).mp this

end S_Algebra_Smooth_isReduced_of_isReduced_of_isNoetherianRing
end P2MW
end

-- merged from Theorems/Thm_Algebra_Smooth_isReduced_of_isReduced_of_isNoetherianRing.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem Algebra.Smooth.isReduced_of_isReduced_of_isNoetherianRing
    (R S : Type u) [CommRing R] [CommRing S] [Algebra R S] [Algebra.Smooth R S]
    [IsReduced R] [IsNoetherianRing R] : IsReduced S := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Smooth_isReduced_of_isReduced_of_isNoetherianRing.solution

end
