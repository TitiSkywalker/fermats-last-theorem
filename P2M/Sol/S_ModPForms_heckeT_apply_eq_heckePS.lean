module
public import Mathlib
public import Definitions.Def_CuspForm_ModPForms
public import Definitions.Def_PowerSeries_FormalHeckeOperators
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModPForms_heckeT_apply_eq_heckePS

set_option autoImplicit false

theorem solution (F : Type) [Field F] (k : ℕ) (hk : 1 ≤ k) (ℓ : ℕ) (φ : PowerSeries F) :
    PowerSeries.heckeT ℓ k φ = ModPForms.heckePS (k : ℤ) ℓ φ := by
  ext n
  unfold ModPForms.heckePS
  rw [PowerSeries.coeff_heckeT, PowerSeries.coeff_mk, mul_comm ℓ n, mul_ite, mul_zero,
    show ((k : ℤ) - 1) = ((k - 1 : ℕ) : ℤ) by omega, zpow_natCast]
