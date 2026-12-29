module
public import Mathlib
public import Definitions.Def_NumberField_InfinitePlaceTransport
public import Definitions.Def_NumberField_ArchimedeanIdeleModule
public import P2M.Util
public import P2M.Sol.S_NumberField_InfinitePlaceTransport_transport_eq_actRingEquiv
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem NumberField.InfinitePlaceTransport.transport_eq_actRingEquiv (E K : Type*) [Field E] [Field K] [Algebra E K]
    (w : NumberField.InfinitePlace K) (σ : NumberField.InfPlaceDecomp.decomp E K w) (h : (σ : K ≃ₐ[E] K) • w = w) :
    NumberField.InfinitePlaceTransport.transport (σ : K ≃ₐ[E] K) h = NumberField.InfPlaceDecomp.actRingEquiv σ := by p2m_exact_reverting @_root_.P2MW.S_NumberField_InfinitePlaceTransport_transport_eq_actRingEquiv.solution
