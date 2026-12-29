module
public import Mathlib
public import Theorems.Thm_Algebra_Smooth_isReduced_of_isReduced_of_isNoetherianRing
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
