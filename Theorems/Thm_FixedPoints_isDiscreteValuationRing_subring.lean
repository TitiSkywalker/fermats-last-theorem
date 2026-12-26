module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_FixedPoints_isDiscreteValuationRing_subring
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] FixedPoints.isLocalRing_subring FixedPoints.isLocalHom_subring_subtype

set_option autoImplicit false

theorem FixedPoints.isDiscreteValuationRing_subring
    {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {H : Type*} [Group H] [Finite H] [MulSemiringAction H R] :
    IsDiscreteValuationRing (FixedPoints.subring R H) := by p2m_exact_reverting @_root_.P2MW.S_FixedPoints_isDiscreteValuationRing_subring.solution
