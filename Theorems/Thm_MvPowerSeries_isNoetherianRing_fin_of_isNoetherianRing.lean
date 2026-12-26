module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_MvPowerSeries_isNoetherianRing_fin_of_isNoetherianRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem MvPowerSeries.isNoetherianRing_fin_of_isNoetherianRing
    (R : Type u) [CommRing R] [IsNoetherianRing R] (n : ℕ) :
    IsNoetherianRing (MvPowerSeries (Fin n) R) := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_isNoetherianRing_fin_of_isNoetherianRing.solution
