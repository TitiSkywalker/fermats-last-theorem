import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_AlgebraicCurve_PlaceTaylorCoeff
import Lean
import P2M.Util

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

end S_PowerSeries_coeff_eq_coeff_of_forall_coeff_eval_eq_zero
end P2MW

-- merged from Theorems/Thm_PowerSeries_coeff_eq_coeff_of_forall_coeff_eval_eq_zero.lean
section
attribute [-instance] AlgebraicCurve.Place.instIsScalarTowerSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Divisor.instDistribMulActionAlgEquiv AlgebraicCurve.Place.instSMulAlgEquiv AlgebraicCurve.Place.instIsPrincipalIdealRingSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Place.instIsDiscreteValuationRingSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Pic0.instDistribMulActionAlgEquiv AlgebraicCurve.Place.instAlgebraSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Place.instMulActionAlgEquiv AlgebraicCurve.Pic0.instSMulAlgEquiv
attribute [-simp] AlgebraicCurve.Place.taylorRem_zero AlgebraicCurve.jetMatrix_order_zero AlgebraicCurve.Place.taylorCoeff_zero AlgebraicCurve.Divisor.evalFun_zero AlgebraicCurve.Place.evalAt_one AlgebraicCurve.Place.mk.injEq AlgebraicCurve.Divisor.degree_single AlgebraicCurve.Divisor.smul_single AlgebraicCurve.Place.smul_toValuationSubring AlgebraicCurve.Place.heightOneSpectrum_asIdeal AlgebraicCurve.Place.coe_algebraMap AlgebraicCurve.Place.ord_one AlgebraicCurve.Place.coe_smulRingEquiv_apply AlgebraicCurve.Pic0.coe_degZeroSMulHom AlgebraicCurve.Place.deg_smul AlgebraicCurve.Pic0.mk_zero AlgebraicCurve.Place.mk.sizeOf_spec AlgebraicCurve.Divisor.degree_smul AlgebraicCurve.Pic0.mk_add AlgebraicCurve.Place.ord_zero AlgebraicCurve.Place.ofHeightOneSpectrum_toValuationSubring

set_option autoImplicit false

open Polynomial

theorem PowerSeries.coeff_eq_coeff_of_forall_coeff_eval_eq_zero {K : Type*} [CommRing K]
    (f : Polynomial (PowerSeries K)) (a Y : PowerSeries K) (ha : f.eval a = 0)
    (hunit : IsUnit (PowerSeries.constantCoeff (f.derivative.eval a)))
    (h0 : PowerSeries.constantCoeff Y = PowerSeries.constantCoeff a) (m : ℕ)
    (hY : ∀ r, r < m → PowerSeries.coeff r (f.eval Y) = 0) :
    ∀ r, r < m → PowerSeries.coeff r Y = PowerSeries.coeff r a := by p2m_exact_reverting @_root_.P2MW.S_PowerSeries_coeff_eq_coeff_of_forall_coeff_eval_eq_zero.solution

end
