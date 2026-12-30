module
public import Mathlib
public import Definitions.Def_LaurentSeries_HeckeU
public import Definitions.Def_PowerSeries_FormalHeckeOperators
public import Definitions.Def_LaurentSeries_HeckeV
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_LaurentCoeff
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LaurentSeries_heckeV_eq_qExpand

set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

set_option autoImplicit false

open ModularCurve LaurentSeries

theorem solution (R : Type*) [CommRing R] (ℓ : ℕ) [NeZero ℓ] (f : LaurentSeries R) :
    heckeV R ℓ (Nat.pos_of_ne_zero (NeZero.ne ℓ)) f = qExpand R ℓ f  := by
  ext n
  rw [coeff_heckeV]
  split_ifs with h
  · obtain ⟨m, rfl⟩ := h
    have hℓ0 : (ℓ : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne ℓ
    rw [Int.mul_ediv_cancel_left _ hℓ0, qExpand_coeff_mul]
  · rw [qExpand_coeff_of_not_dvd _ _ h]
