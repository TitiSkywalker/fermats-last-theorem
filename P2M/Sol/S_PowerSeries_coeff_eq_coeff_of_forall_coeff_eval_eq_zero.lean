module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_PlaceTaylorCoeff
public import Theorems.Thm_AlgebraicCurve_Place_mk_taylorCoeff_evalEval
public import Theorems.Thm_AlgebraicCurve_Place_mk_taylorCoeff_eq_C_add_X
public import Theorems.Thm_AlgebraicCurve_Place_evalEval_C_add_X_mk_taylorCoeff_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_PowerSeries_coeff_eq_coeff_of_forall_coeff_eval_eq_zero

set_option autoImplicit false

open AlgebraicCurve AlgebraicCurve.Place Polynomial

namespace JetBridge

theorem coeff_eq_of_forall_coeff_eval_eq_zero {K : Type*} [CommRing K] (f : Polynomial (PowerSeries K))
    (a Y : PowerSeries K) (ha : f.eval a = 0)
    (hunit : IsUnit (PowerSeries.constantCoeff (f.derivative.eval a)))
    (h0 : PowerSeries.constantCoeff Y = PowerSeries.constantCoeff a) (m : ℕ)
    (hY : ∀ r, r < m → PowerSeries.coeff r (f.eval Y) = 0) :
    ∀ r, r < m → PowerSeries.coeff r Y = PowerSeries.coeff r a := by
  have hYroot : (PowerSeries.X : PowerSeries K) ^ m ∣ f.eval Y := by
    rw [PowerSeries.X_pow_dvd_iff]; exact hY
  have hD : PowerSeries.constantCoeff (Y - a) = 0 := by rw [map_sub, h0, sub_self]
  obtain ⟨k, hk⟩ := Polynomial.binomExpansion f a (Y - a)
  rw [show a + (Y - a) = Y by ring, ha, zero_add] at hk
  have hfac : f.eval Y = (Y - a) * (f.derivative.eval a + k * (Y - a)) := by rw [hk]; ring
  have hunit2 : IsUnit (f.derivative.eval a + k * (Y - a)) := by
    rw [PowerSeries.isUnit_iff_constantCoeff, map_add, map_mul, hD, mul_zero, add_zero]
    exact hunit
  obtain ⟨u, hu⟩ := hunit2
  have hdvdD : (PowerSeries.X : PowerSeries K) ^ m ∣ Y - a := by
    have e : Y - a = f.eval Y * ↑u⁻¹ := by
      rw [hfac, ← hu, mul_assoc, Units.mul_inv, mul_one]
    rw [e]
    exact Dvd.dvd.mul_right hYroot _
  rw [PowerSeries.X_pow_dvd_iff] at hdvdD
  intro r hr
  have e := hdvdD r hr
  rwa [map_sub, sub_eq_zero] at e

section TaylorHom

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

end TaylorHom

end JetBridge

theorem solution {K : Type*} [CommRing K]
    (f : Polynomial (PowerSeries K)) (a Y : PowerSeries K) (ha : f.eval a = 0)
    (hunit : IsUnit (PowerSeries.constantCoeff (f.derivative.eval a)))
    (h0 : PowerSeries.constantCoeff Y = PowerSeries.constantCoeff a) (m : ℕ)
    (hY : ∀ r, r < m → PowerSeries.coeff r (f.eval Y) = 0) :
    ∀ r, r < m → PowerSeries.coeff r Y = PowerSeries.coeff r a :=
  JetBridge.coeff_eq_of_forall_coeff_eval_eq_zero f a Y ha hunit h0 m hY
