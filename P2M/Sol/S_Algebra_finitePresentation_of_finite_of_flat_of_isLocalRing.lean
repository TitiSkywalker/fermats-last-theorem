module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_finitePresentation_of_finite_of_flat_of_isLocalRing

set_option autoImplicit false

universe u v

theorem solution
    {R : Type u} [CommRing R] [IsLocalRing R] (C : Type v) [CommRing C] [Algebra R C]
    [Module.Finite R C] [Module.Flat R C] :
    Algebra.FinitePresentation R C := by
  haveI : Module.Free R C := Module.free_of_flat_of_isLocalRing
  haveI : Module.FinitePresentation R C := Module.finitePresentation_of_projective R C
  exact Algebra.FinitePresentation.of_finitePresentation R C

end S_Algebra_finitePresentation_of_finite_of_flat_of_isLocalRing
end P2MW
end

-- merged from Theorems/Thm_Algebra_finitePresentation_of_finite_of_flat_of_isLocalRing.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u v

theorem Algebra.finitePresentation_of_finite_of_flat_of_isLocalRing
    {R : Type u} [CommRing R] [IsLocalRing R] (C : Type v) [CommRing C] [Algebra R C]
    [Module.Finite R C] [Module.Flat R C] :
    Algebra.FinitePresentation R C := by p2m_exact_reverting @_root_.P2MW.S_Algebra_finitePresentation_of_finite_of_flat_of_isLocalRing.solution

end
