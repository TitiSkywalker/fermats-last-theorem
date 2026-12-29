module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_Algebra_Smooth_isReduced_of_field
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem Algebra.Smooth.isReduced_of_field
    (K R : Type) [Field K] [CommRing R] [Algebra K R] [Algebra.Smooth K R] :
    IsReduced R := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Smooth_isReduced_of_field.solution
