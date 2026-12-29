module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
public import P2M.Sol.S_FormalGroup_exists_isUnit_derivative_nthSeries_eq_natCast_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open FormalGroup IsLocalRing

theorem FormalGroup.exists_isUnit_derivative_nthSeries_eq_natCast_mul
    {R : Type*} [CommRing R] (F : FormalGroup R) [F.IsComm] (n : ℕ) :
    ∃ u : PowerSeries R, IsUnit u ∧ PowerSeries.derivative R (F.nthSeries n) = (n : PowerSeries R) * u := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_exists_isUnit_derivative_nthSeries_eq_natCast_mul.solution
