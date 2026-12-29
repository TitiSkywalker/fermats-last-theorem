module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsRegularLocalRing_isDomain_and_isIntegrallyClosed_adicCompletion_of_ringKrullDim_eq_two
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] AdicCompletion.instIsLocalRingMaximalIdeal

set_option autoImplicit false

open IsLocalRing

theorem IsRegularLocalRing.isDomain_and_isIntegrallyClosed_adicCompletion_of_ringKrullDim_eq_two (O : Type) [CommRing O] [IsRegularLocalRing O] (hdimO : ringKrullDim O = 2) :
    IsDomain (AdicCompletion (maximalIdeal O) O) ∧ IsIntegrallyClosed (AdicCompletion (maximalIdeal O) O) ∧
      IsNoetherianRing (AdicCompletion (maximalIdeal O) O) ∧ ringKrullDim (AdicCompletion (maximalIdeal O) O) = 2 := by p2m_exact_reverting @_root_.P2MW.S_IsRegularLocalRing_isDomain_and_isIntegrallyClosed_adicCompletion_of_ringKrullDim_eq_two.solution
