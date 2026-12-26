module
public import Mathlib
public import Definitions.Def_LaurentSeries_HeckeU
public import Definitions.Def_LaurentSeries_HeckeV
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_LaurentCoeff
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LaurentSeries_commute_heckeU_heckeU

set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

set_option autoImplicit false

open ModularCurve LaurentSeries

theorem solution (R : Type*) [CommRing R] (a b : ℕ) (ha : 0 < a) (hb : 0 < b) :
    Commute (heckeU R a ha) (heckeU R b hb)  := by
  ext f n
  simp only [Module.End.mul_apply, coeff_heckeU]
  ring_nf
