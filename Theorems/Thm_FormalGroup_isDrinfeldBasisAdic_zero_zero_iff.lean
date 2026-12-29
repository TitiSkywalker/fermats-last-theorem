module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
public import P2M.Sol.S_FormalGroup_isDrinfeldBasisAdic_zero_zero_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open FormalGroup

theorem FormalGroup.isDrinfeldBasisAdic_zero_zero_iff
    {T : Type*} [CommRing T] (I : Ideal T) [IsAdicComplete I T] (F : FormalGroup T) (q : ℕ) :
    F.IsDrinfeldBasisAdic I q 0 0 ↔
      ∃ u : PowerSeries T, IsUnit u ∧ F.nthSeries q = u * PowerSeries.X ^ (q * q) := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_isDrinfeldBasisAdic_zero_zero_iff.solution
