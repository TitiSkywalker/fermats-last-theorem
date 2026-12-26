module
public import Mathlib
public import Definitions.Def_NumberField_PlaceTransport
public import P2M.Util
public import P2M.Sol.S_NumberField_PlaceTransport_orbit_eq_setOf_under_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open scoped NumberField.PlaceTransport
theorem NumberField.PlaceTransport.orbit_eq_setOf_under_eq (E K : Type*) [Field E] [Field K] [NumberField K]
    [Algebra E K] [IsGalois E K] (w : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers K)) :
    MulAction.orbit (K ≃ₐ[E] K) w =
      {w' | w'.under (NumberField.RingOfIntegers E) = w.under (NumberField.RingOfIntegers E)} := by p2m_exact_reverting @_root_.P2MW.S_NumberField_PlaceTransport_orbit_eq_setOf_under_eq.solution
