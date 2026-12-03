import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib
import Definitions.Def_ModularCurve_TatePoint
import Definitions.Def_ModularCurve_SpecialisationVocab
import P2M.Util
namespace P2MW.S_ModularCurve_B3_goodModel_1728_spec

set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

open scoped Classical
open ModularCurve.TatePoint ModularCurve.B3 WeierstrassCurve

noncomputable section

namespace S12B3

abbrev sMon : H := HahnSeries.single (1 : ℚ) (1 : Qbar)

scoped instance charZero_H : CharZero H :=
  (RingHom.charZero_iff (HahnSeries.C_injective (Γ := ℚ) (R := Qbar))).mp inferInstance

theorem C_ofNat (n : ℕ) [n.AtLeastTwo] :
    (HahnSeries.C (OfNat.ofNat n : Qbar) : H) = (OfNat.ofNat n : H) := map_ofNat _ n

theorem coeff_zero_C (c : Qbar) : (HahnSeries.C c : H).coeff 0 = c := by
  rw [HahnSeries.C_apply, HahnSeries.coeff_single_same]

theorem coeff_zero_ofNat (n : ℕ) [n.AtLeastTwo] : (OfNat.ofNat n : H).coeff 0 = (OfNat.ofNat n : Qbar) := by
  rw [← C_ofNat, coeff_zero_C]

theorem coeff_one_jNear (j₀ : Qbar) : (jNear j₀).coeff 1 = 1 := by
  simp only [jNear, HahnSeries.C_apply, HahnSeries.coeff_add, HahnSeries.coeff_single_same,
    HahnSeries.coeff_single_of_ne (one_ne_zero : (1 : ℚ) ≠ 0), zero_add]

theorem jNear_ne_C (j₀ c : Qbar) : jNear j₀ ≠ HahnSeries.C c := by
  intro h
  have h1 := congrArg (fun x : H => x.coeff (1 : ℚ)) h
  simp only [coeff_one_jNear, HahnSeries.C_apply,
    HahnSeries.coeff_single_of_ne (one_ne_zero : (1 : ℚ) ≠ 0)] at h1
  exact one_ne_zero h1

theorem jNear_ne_zero (j₀ : Qbar) : jNear j₀ ≠ 0 := by
  simpa using jNear_ne_C j₀ 0

theorem jNear_ne_1728 (j₀ : Qbar) : jNear j₀ ≠ 1728 := by
  rw [← C_ofNat]; exact jNear_ne_C j₀ _

theorem nearCurve_eq (j₀ : Qbar) : nearCurve j₀ = ofJNe0Or1728 (jNear j₀) := by
  unfold nearCurve
  exact ofJ_ne_0_ne_1728 _ (jNear_ne_zero j₀) (jNear_ne_1728 j₀)

theorem jNear_sub (j₀ : Qbar) : jNear j₀ - 1728 = HahnSeries.C (j₀ - 1728) + sMon := by
  rw [jNear, map_sub, C_ofNat]; ring

theorem single_mem {q : ℚ} (hq : 0 ≤ q) (c : Qbar) : (HahnSeries.single q c : H) ∈ integralO := by
  rw [mem_integralO]
  by_cases hc : c = 0
  · simp [hc]
  · rw [HahnSeries.orderTop_single hc]; exact_mod_cast hq

theorem C_mem (c : Qbar) : (HahnSeries.C c : H) ∈ integralO := by
  rw [HahnSeries.C_apply]; exact single_mem le_rfl c

theorem ofNat_mem (n : ℕ) [n.AtLeastTwo] : (OfNat.ofNat n : H) ∈ integralO := by
  rw [← C_ofNat]; exact C_mem _

theorem orderTop_nonneg_of_mem {x : H} (hx : x ∈ integralO) : 0 ≤ x.orderTop := mem_integralO.mp hx

theorem delta_j1728 : (⟨0, 0, 0, -36, 0⟩ : WeierstrassCurve Qbar).Δ = 2985984 := by
  simp only [WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆,
    WeierstrassCurve.b₈]
  norm_num

theorem c4_j1728 : (⟨0, 0, 0, -36, 0⟩ : WeierstrassCurve Qbar).c₄ = 1728 := by
  simp only [WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄]
  norm_num

theorem j_eq (E : WeierstrassCurve Qbar) [E.IsElliptic] : E.j = E.c₄ ^ 3 * E.Δ⁻¹ := by
  rw [WeierstrassCurve.j, Units.val_inv_eq_inv_val, WeierstrassCurve.coe_Δ', mul_comm]

section Generic

variable {j₀ : Qbar} (h0 : j₀ ≠ 0) (h1728 : j₀ ≠ 1728)
include h0 h1728

end Generic

section J1728

theorem jNear_1728_sub : jNear 1728 - 1728 = sMon := by
  rw [jNear_sub, sub_self, map_zero, zero_add]

theorem goodModel_1728_a₁ : (goodModel 1728).a₁ = HahnSeries.single (1 / 4 : ℚ) (1 : Qbar) := by
  rw [goodModel, scaleVC_1728, nearCurve_eq, variableChange_a₁]
  simp only [ofJNe0Or1728, jNear_1728_sub, val_inv_sU, mul_zero, add_zero]
  rw [HahnSeries.single_mul_single]; norm_num

theorem goodModel_1728_a₂ : (goodModel 1728).a₂ = 0 := by
  rw [goodModel, scaleVC_1728, nearCurve_eq, variableChange_a₂]
  simp [ofJNe0Or1728]

theorem goodModel_1728_a₃ : (goodModel 1728).a₃ = 0 := by
  rw [goodModel, scaleVC_1728, nearCurve_eq, variableChange_a₃]
  simp [ofJNe0Or1728]

theorem goodModel_1728_a₄ : (goodModel 1728).a₄ = -36 := by
  rw [goodModel, scaleVC_1728, nearCurve_eq, variableChange_a₄]
  simp only [ofJNe0Or1728, jNear_1728_sub, val_inv_sU, mul_zero, zero_mul, sub_zero, add_zero,
    zero_pow (by norm_num : (2:ℕ) ≠ 0)]
  rw [HahnSeries.single_pow, show (-36 : H) * sMon ^ 3 = sMon ^ 3 * (-36) from mul_comm _ _,
    ← mul_assoc, HahnSeries.single_pow, HahnSeries.single_mul_single]
  norm_num

theorem goodModel_1728_a₆ : (goodModel 1728).a₆ = -HahnSeries.single (1 / 2 : ℚ) (1 : Qbar) := by
  rw [goodModel, scaleVC_1728, nearCurve_eq, variableChange_a₆]
  simp only [ofJNe0Or1728, jNear_1728_sub, val_inv_sU, mul_zero, zero_mul, sub_zero, add_zero,
    zero_pow (by norm_num : (2:ℕ) ≠ 0), zero_pow (by norm_num : (3:ℕ) ≠ 0)]
  rw [mul_neg, HahnSeries.single_pow, HahnSeries.single_pow, HahnSeries.single_mul_single]
  norm_num

theorem specialFibre_1728 : specialFibre (goodModel 1728) = ⟨0, 0, 0, -36, 0⟩ := by
  ext
  · show (goodModel 1728).a₁.coeff 0 = 0
    rw [goodModel_1728_a₁]; exact HahnSeries.coeff_single_of_ne (by norm_num)
  · show (goodModel 1728).a₂.coeff 0 = 0
    rw [goodModel_1728_a₂]; simp
  · show (goodModel 1728).a₃.coeff 0 = 0
    rw [goodModel_1728_a₃]; simp
  · show (goodModel 1728).a₄.coeff 0 = -36
    rw [goodModel_1728_a₄, show (-36 : H) = -(36 : H) from rfl, HahnSeries.coeff_neg, coeff_zero_ofNat]
  · show (goodModel 1728).a₆.coeff 0 = 0
    rw [goodModel_1728_a₆, HahnSeries.coeff_neg, HahnSeries.coeff_single_of_ne (by norm_num), neg_zero]

theorem integralCoeffs_1728 : IntegralCoeffs (goodModel 1728) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [goodModel_1728_a₁]; exact orderTop_nonneg_of_mem (single_mem (by norm_num) _)
  · rw [goodModel_1728_a₂]; simp
  · rw [goodModel_1728_a₃]; simp
  · rw [goodModel_1728_a₄]; exact orderTop_nonneg_of_mem (Subring.neg_mem _ (ofNat_mem 36))
  · rw [goodModel_1728_a₆]
    exact orderTop_nonneg_of_mem (Subring.neg_mem _ (single_mem (by norm_num) _))

theorem isGood_1728 : IntegralCoeffs (goodModel 1728) ∧
    ∃ h : (specialFibre (goodModel 1728)).IsElliptic,
      @WeierstrassCurve.j Qbar _ (specialFibre (goodModel 1728)) h = 1728 := by
  refine ⟨integralCoeffs_1728, ?_⟩
  rw [specialFibre_1728]
  have hΔ : (⟨0, 0, 0, -36, 0⟩ : WeierstrassCurve Qbar).Δ ≠ 0 := by
    rw [delta_j1728]; norm_num
  haveI : (⟨0, 0, 0, -36, 0⟩ : WeierstrassCurve Qbar).IsElliptic := ⟨isUnit_iff_ne_zero.mpr hΔ⟩
  refine ⟨inferInstance, ?_⟩
  rw [j_eq, c4_j1728, delta_j1728]
  norm_num

end J1728

section J0

end J0

end S12B3
p2m_reactivate "P2MW.S_ModularCurve_B3_goodModel_1728_spec.S12B3"

namespace S12B3

theorem orderTop_C_add_sMon {a : Qbar} (ha : a ≠ 0) : (HahnSeries.C a + sMon : H).orderTop = 0 := by
  have hC : (HahnSeries.C a : H).orderTop = 0 := by
    rw [HahnSeries.C_apply, HahnSeries.orderTop_single ha]; rfl
  have hs : (sMon : H).orderTop = 1 := by
    rw [HahnSeries.orderTop_single one_ne_zero]; rfl
  rw [HahnSeries.orderTop_add_eq_left (by rw [hC, hs]; exact zero_lt_one), hC]

theorem orderTop_jNear {j₀ : Qbar} (h0 : j₀ ≠ 0) : (jNear j₀).orderTop = 0 := by
  rw [jNear]; exact orderTop_C_add_sMon h0

theorem orderTop_pow_of_eq_zero {x : H} (hx : x.orderTop = 0) (n : ℕ) : (x ^ n).orderTop = 0 := by
  induction n with
  | zero => rw [pow_zero, HahnSeries.orderTop_one]
  | succ n ih => rw [pow_succ, HahnSeries.orderTop_mul, ih, hx, add_zero]

theorem delta_nearCurve (j₀ : Qbar) : (nearCurve j₀).Δ = (jNear j₀) ^ 2 * (jNear j₀ - 1728) ^ 9 := by
  rw [nearCurve_eq, WeierstrassCurve.ofJNe0Or1728_Δ]

theorem delta_goodModel_1728 : (goodModel 1728).Δ = (jNear 1728) ^ 2 := by
  rw [goodModel, WeierstrassCurve.variableChange_Δ, scaleVC_1728, delta_nearCurve, jNear_1728_sub]
  simp only [val_inv_sU]
  rw [show (HahnSeries.single (-(9 / 12) : ℚ) (1 : Qbar) : H) ^ 12 * (jNear 1728 ^ 2 * sMon ^ 9)
      = (HahnSeries.single (-(9 / 12) : ℚ) (1 : Qbar) ^ 12 * sMon ^ 9) * jNear 1728 ^ 2 by ring,
    HahnSeries.single_pow, HahnSeries.single_pow, HahnSeries.single_mul_single]
  norm_num

theorem orderTop_delta_goodModel_1728 : (goodModel 1728).Δ.orderTop = 0 := by
  rw [delta_goodModel_1728]
  exact orderTop_pow_of_eq_zero (orderTop_jNear (by norm_num)) 2

end S12B3
p2m_reactivate "P2MW.S_ModularCurve_B3_goodModel_1728_spec.S12B3"

end
p2m_reactivate "P2MW.S_ModularCurve_B3_goodModel_1728_spec.S12B3"

open ModularCurve.B3 ModularCurve.TatePoint WeierstrassCurve

theorem solution :
    IntegralCoeffs (goodModel 1728) ∧ (goodModel 1728).Δ.orderTop = 0 ∧
      ∃ _ : (specialFibre (goodModel 1728)).IsElliptic,
        (specialFibre (goodModel 1728)).j = 1728 := by
  obtain ⟨hint, h, hj⟩ := S12B3.isGood_1728
  exact ⟨hint, S12B3.orderTop_delta_goodModel_1728, h, hj⟩
