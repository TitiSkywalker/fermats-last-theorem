module
public import Mathlib
public import Definitions.Def_LaurentSeries_HeckeU
public import Definitions.Def_PowerSeries_FormalHeckeOperators
public import Definitions.Def_LaurentSeries_HeckeV
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_LaurentCoeff
public import P2M.Util
public import P2M.Sol.S_LaurentSeries_commute_heckeV_heckeV
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
set_option maxHeartbeats 800000

open ModularCurve LaurentSeries

theorem LaurentSeries.commute_heckeV_heckeV (R : Type*) [CommRing R] (ℓ ℓ' : ℕ) (hℓ : 0 < ℓ) (hℓ' : 0 < ℓ')
    (h : Nat.Coprime ℓ ℓ') :
    Commute (heckeV R ℓ hℓ) (heckeV R ℓ' hℓ') := by p2m_exact_reverting @_root_.P2MW.S_LaurentSeries_commute_heckeV_heckeV.solution
