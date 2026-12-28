module

public import Mathlib
public import P2M.Sol.S_Algebra_Smooth_isReduced_of_isReduced_of_isNoetherianRing
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_Smooth_isReduced_of_field

set_option autoImplicit false

theorem solution
    (K R : Type) [Field K] [CommRing R] [Algebra K R] [Algebra.Smooth K R] :
    IsReduced R :=
  Algebra.Smooth.isReduced_of_isReduced_of_isNoetherianRing K R

end S_Algebra_Smooth_isReduced_of_field
end P2MW
end

-- merged from Theorems/Thm_Algebra_Smooth_isReduced_of_field.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem Algebra.Smooth.isReduced_of_field
    (K R : Type) [Field K] [CommRing R] [Algebra K R] [Algebra.Smooth K R] :
    IsReduced R := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Smooth_isReduced_of_field.solution

end
