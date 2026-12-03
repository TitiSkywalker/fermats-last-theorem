import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.TotallySplit
import Mathlib
import Definitions.Def_ModularCurve_TatePoint
import Definitions.Def_ModularCurve_SpecialisationVocab
import P2M.Util
namespace P2MW.S_ModularCurve_B3_goodModel_zero_spec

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

theorem coeff_zero_sMon : sMon.coeff 0 = 0 :=
  HahnSeries.coeff_single_of_ne (by norm_num)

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

theorem sMon_mem : sMon ∈ integralO := single_mem zero_le_one 1

theorem inv_ofNat_mem (n : ℕ) [n.AtLeastTwo] : ((OfNat.ofNat n : H)⁻¹) ∈ integralO := by
  rw [← C_ofNat, ← map_inv₀]; exact C_mem _

theorem w_mem (j₀ : Qbar) : jNear j₀ - 1728 ∈ integralO := by
  rw [jNear_sub]; exact Subring.add_mem _ (C_mem _) sMon_mem

theorem coeff_zero_w (j₀ : Qbar) : (jNear j₀ - 1728).coeff 0 = j₀ - 1728 := by
  rw [jNear_sub, HahnSeries.coeff_add, coeff_zero_C, coeff_zero_sMon, add_zero]

theorem orderTop_nonneg_of_mem {x : H} (hx : x ∈ integralO) : 0 ≤ x.orderTop := mem_integralO.mp hx

theorem coeff_zero_mul_mem {x y : H} (hx : x ∈ integralO) (hy : y ∈ integralO) :
    (x * y).coeff 0 = x.coeff 0 * y.coeff 0 :=
  coeff_zero_mul_of_integral (mem_integralO.mp hx) (mem_integralO.mp hy)

theorem coeff_zero_pow_mem {x : H} (hx : x ∈ integralO) (k : ℕ) :
    (x ^ k).coeff 0 = x.coeff 0 ^ k :=
  coeff_zero_pow_of_integral (mem_integralO.mp hx) k

theorem delta_j0 (a : Qbar) : (⟨0, 0, 0, 0, a⟩ : WeierstrassCurve Qbar).Δ = -432 * a ^ 2 := by
  simp only [WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆,
    WeierstrassCurve.b₈]
  ring

theorem c4_j0 (a : Qbar) : (⟨0, 0, 0, 0, a⟩ : WeierstrassCurve Qbar).c₄ = 0 := by
  simp only [WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄]
  ring

theorem j_eq (E : WeierstrassCurve Qbar) [E.IsElliptic] : E.j = E.c₄ ^ 3 * E.Δ⁻¹ := by
  rw [WeierstrassCurve.j, Units.val_inv_eq_inv_val, WeierstrassCurve.coe_Δ', mul_comm]

section Generic

variable {j₀ : Qbar} (h0 : j₀ ≠ 0) (h1728 : j₀ ≠ 1728)
include h0 h1728

end Generic

section J1728

end J1728

section J0

abbrev mEl : H := jNear 0 - 1728

theorem jNear_zero : jNear 0 = sMon := by rw [jNear, map_zero, zero_add]

theorem mEl_add : mEl + 1728 = sMon := by rw [mEl, jNear_zero]; ring

theorem mEl_mem : mEl ∈ integralO := w_mem 0

theorem coeff_zero_mEl : mEl.coeff 0 = -1728 := by rw [mEl, coeff_zero_w, zero_sub]

theorem uInv_pow_mul_sMon_four :
    (HahnSeries.single (-(2 / 12) : ℚ) (1 : Qbar) : H) ^ 4 * sMon = HahnSeries.single (1 / 3 : ℚ) 1 := by
  rw [HahnSeries.single_pow, HahnSeries.single_mul_single]; norm_num

theorem uInv_pow_mul_sMon_six :
    (HahnSeries.single (-(2 / 12) : ℚ) (1 : Qbar) : H) ^ 6 * sMon = 1 := by
  rw [HahnSeries.single_pow, HahnSeries.single_mul_single]; norm_num

theorem goodModel_0_a₁ : (goodModel 0).a₁ = 0 := by
  rw [goodModel, scaleVC_zero, nearCurve_eq, variableChange_a₁]
  simp only [ofJNe0Or1728]
  ring

theorem goodModel_0_a₂ : (goodModel 0).a₂ = 0 := by
  rw [goodModel, scaleVC_zero, nearCurve_eq, variableChange_a₂]
  simp only [ofJNe0Or1728]
  ring

theorem goodModel_0_a₃ : (goodModel 0).a₃ = 0 := by
  rw [goodModel, scaleVC_zero, nearCurve_eq, variableChange_a₃]
  simp only [ofJNe0Or1728]
  ring

theorem goodModel_0_a₄ :
    (goodModel 0).a₄ = HahnSeries.single (1 / 3 : ℚ) (1 : Qbar) * (-mEl ^ 3 / 48) := by
  rw [goodModel, scaleVC_zero, nearCurve_eq, variableChange_a₄]
  simp only [ofJNe0Or1728, val_inv_sU]
  have key : (-36 * (jNear 0 - 1728) ^ 3 - -(jNear 0 - 1728) / 2 * 0 +
      2 * (-(jNear 0 - 1728) ^ 2 / 12) * 0 -
      ((jNear 0 - 1728) ^ 3 / 24 + -(jNear 0 - 1728) ^ 2 / 12 * (-(jNear 0 - 1728) / 2)) *
        (jNear 0 - 1728) +
      3 * (-(jNear 0 - 1728) ^ 2 / 12) ^ 2 - 2 * (-(jNear 0 - 1728) / 2) * ((jNear 0 - 1728) ^ 3 / 24))
      = sMon * (-mEl ^ 3 / 48) := by
    rw [← mEl_add]; simp only [mEl]; ring
  rw [key, ← mul_assoc, uInv_pow_mul_sMon_four]

theorem goodModel_0_a₆ : (goodModel 0).a₆ = mEl ^ 5 / 864 := by
  rw [goodModel, scaleVC_zero, nearCurve_eq, variableChange_a₆]
  simp only [ofJNe0Or1728, val_inv_sU]
  have key : (-(jNear 0 - 1728) ^ 5 + -(jNear 0 - 1728) ^ 2 / 12 * (-36 * (jNear 0 - 1728) ^ 3) +
      (-(jNear 0 - 1728) ^ 2 / 12) ^ 2 * 0 + (-(jNear 0 - 1728) ^ 2 / 12) ^ 3 -
      (jNear 0 - 1728) ^ 3 / 24 * 0 - ((jNear 0 - 1728) ^ 3 / 24) ^ 2 -
      -(jNear 0 - 1728) ^ 2 / 12 * ((jNear 0 - 1728) ^ 3 / 24) * (jNear 0 - 1728))
      = sMon * (mEl ^ 5 / 864) := by
    rw [← mEl_add]; simp only [mEl]; ring
  rw [key, ← mul_assoc, uInv_pow_mul_sMon_six, one_mul]

theorem a₄_0_mem : HahnSeries.single (1 / 3 : ℚ) (1 : Qbar) * (-mEl ^ 3 / 48) ∈ integralO := by
  refine Subring.mul_mem _ (single_mem (by norm_num) _) ?_
  rw [div_eq_mul_inv]
  exact Subring.mul_mem _ (Subring.neg_mem _ (Subring.pow_mem _ mEl_mem 3)) (inv_ofNat_mem 48)

theorem a₆_0_mem : mEl ^ 5 / 864 ∈ integralO := by
  rw [div_eq_mul_inv]
  exact Subring.mul_mem _ (Subring.pow_mem _ mEl_mem 5) (inv_ofNat_mem 864)

theorem coeff_zero_a₆_0 : (mEl ^ 5 / 864).coeff 0 = (-1728) ^ 5 / 864 := by
  rw [div_eq_mul_inv, coeff_zero_mul_mem (Subring.pow_mem _ mEl_mem 5) (inv_ofNat_mem 864),
    coeff_zero_pow_mem mEl_mem, coeff_zero_mEl, ← C_ofNat, ← map_inv₀, coeff_zero_C, div_eq_mul_inv]

theorem specialFibre_0 : specialFibre (goodModel 0) = ⟨0, 0, 0, 0, (-1728) ^ 5 / 864⟩ := by
  ext
  · show (goodModel 0).a₁.coeff 0 = 0
    rw [goodModel_0_a₁]; simp
  · show (goodModel 0).a₂.coeff 0 = 0
    rw [goodModel_0_a₂]; simp
  · show (goodModel 0).a₃.coeff 0 = 0
    rw [goodModel_0_a₃]; simp
  · show (goodModel 0).a₄.coeff 0 = 0
    rw [goodModel_0_a₄, coeff_zero_mul_mem (single_mem (by norm_num) _)
      (by simpa [div_eq_mul_inv] using
        (Subring.mul_mem _ (Subring.neg_mem _ (Subring.pow_mem _ mEl_mem 3)) (inv_ofNat_mem 48))),
      HahnSeries.coeff_single_of_ne (by norm_num), zero_mul]
  · show (goodModel 0).a₆.coeff 0 = (-1728) ^ 5 / 864
    rw [goodModel_0_a₆, coeff_zero_a₆_0]

theorem integralCoeffs_0 : IntegralCoeffs (goodModel 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [goodModel_0_a₁]; simp
  · rw [goodModel_0_a₂]; simp
  · rw [goodModel_0_a₃]; simp
  · rw [goodModel_0_a₄]; exact orderTop_nonneg_of_mem a₄_0_mem
  · rw [goodModel_0_a₆]; exact orderTop_nonneg_of_mem a₆_0_mem

theorem isGood_0 : IntegralCoeffs (goodModel 0) ∧
    ∃ h : (specialFibre (goodModel 0)).IsElliptic,
      @WeierstrassCurve.j Qbar _ (specialFibre (goodModel 0)) h = 0 := by
  refine ⟨integralCoeffs_0, ?_⟩
  rw [specialFibre_0]
  have ha : ((-1728 : Qbar) ^ 5 / 864) ≠ 0 := by norm_num
  have hΔ : (⟨0, 0, 0, 0, (-1728 : Qbar) ^ 5 / 864⟩ : WeierstrassCurve Qbar).Δ ≠ 0 := by
    rw [delta_j0]; exact mul_ne_zero (by norm_num) (pow_ne_zero _ ha)
  haveI : (⟨0, 0, 0, 0, (-1728 : Qbar) ^ 5 / 864⟩ : WeierstrassCurve Qbar).IsElliptic :=
    ⟨isUnit_iff_ne_zero.mpr hΔ⟩
  refine ⟨inferInstance, ?_⟩
  rw [j_eq, c4_j0]
  ring

end J0

end S12B3
p2m_reactivate "P2MW.S_ModularCurve_B3_goodModel_zero_spec.S12B3"

namespace S12B3

theorem orderTop_C_add_sMon {a : Qbar} (ha : a ≠ 0) : (HahnSeries.C a + sMon : H).orderTop = 0 := by
  have hC : (HahnSeries.C a : H).orderTop = 0 := by
    rw [HahnSeries.C_apply, HahnSeries.orderTop_single ha]; rfl
  have hs : (sMon : H).orderTop = 1 := by
    rw [HahnSeries.orderTop_single one_ne_zero]; rfl
  rw [HahnSeries.orderTop_add_eq_left (by rw [hC, hs]; exact zero_lt_one), hC]

theorem orderTop_w' {j₀ : Qbar} (h : j₀ ≠ 1728) : (jNear j₀ - 1728).orderTop = 0 := by
  rw [jNear_sub]; exact orderTop_C_add_sMon (sub_ne_zero.mpr h)

theorem orderTop_pow_of_eq_zero {x : H} (hx : x.orderTop = 0) (n : ℕ) : (x ^ n).orderTop = 0 := by
  induction n with
  | zero => rw [pow_zero, HahnSeries.orderTop_one]
  | succ n ih => rw [pow_succ, HahnSeries.orderTop_mul, ih, hx, add_zero]

theorem delta_nearCurve (j₀ : Qbar) : (nearCurve j₀).Δ = (jNear j₀) ^ 2 * (jNear j₀ - 1728) ^ 9 := by
  rw [nearCurve_eq, WeierstrassCurve.ofJNe0Or1728_Δ]

theorem delta_goodModel_zero : (goodModel 0).Δ = mEl ^ 9 := by
  rw [goodModel, WeierstrassCurve.variableChange_Δ, scaleVC_zero, delta_nearCurve, jNear_zero]
  simp only [val_inv_sU]
  rw [show (HahnSeries.single (-(2 / 12) : ℚ) (1 : Qbar) : H) ^ 12 * (sMon ^ 2 * (sMon - 1728) ^ 9)
      = (HahnSeries.single (-(2 / 12) : ℚ) (1 : Qbar) ^ 12 * sMon ^ 2) * (sMon - 1728) ^ 9 by ring,
    HahnSeries.single_pow, HahnSeries.single_pow, HahnSeries.single_mul_single]
  norm_num
  rw [mEl, jNear_zero]

theorem orderTop_delta_goodModel_zero : (goodModel 0).Δ.orderTop = 0 := by
  rw [delta_goodModel_zero]
  exact orderTop_pow_of_eq_zero (by rw [mEl]; exact orderTop_w' (by norm_num)) 9

end S12B3
p2m_reactivate "P2MW.S_ModularCurve_B3_goodModel_zero_spec.S12B3"

end
p2m_reactivate "P2MW.S_ModularCurve_B3_goodModel_zero_spec.S12B3"

open ModularCurve.B3 ModularCurve.TatePoint WeierstrassCurve

theorem solution :
    IntegralCoeffs (goodModel 0) ∧ (goodModel 0).Δ.orderTop = 0 ∧
      ∃ _ : (specialFibre (goodModel 0)).IsElliptic, (specialFibre (goodModel 0)).j = 0 := by
  obtain ⟨hint, h, hj⟩ := S12B3.isGood_0
  exact ⟨hint, S12B3.orderTop_delta_goodModel_zero, h, hj⟩
