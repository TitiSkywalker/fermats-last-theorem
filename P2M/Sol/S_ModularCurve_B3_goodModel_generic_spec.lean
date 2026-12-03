import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib
import Definitions.Def_ModularCurve_TatePoint
import Definitions.Def_ModularCurve_SpecialisationVocab
import P2M.Util
namespace P2MW.S_ModularCurve_B3_goodModel_generic_spec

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

theorem ofNat_mem (n : ℕ) [n.AtLeastTwo] : (OfNat.ofNat n : H) ∈ integralO := by
  rw [← C_ofNat]; exact C_mem _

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

section Generic

variable {j₀ : Qbar} (h0 : j₀ ≠ 0) (h1728 : j₀ ≠ 1728)
include h0 h1728

theorem goodModel_generic : goodModel j₀ = ofJNe0Or1728 (jNear j₀) := by
  rw [goodModel_eq_nearCurve h0 h1728, nearCurve_eq]

theorem specialFibre_generic : specialFibre (goodModel j₀) = ofJNe0Or1728 j₀ := by
  rw [goodModel_generic h0 h1728]
  have hw := w_mem j₀
  have hc := coeff_zero_w j₀
  ext
  · show (jNear j₀ - 1728).coeff 0 = j₀ - 1728
    exact hc
  · show (0 : H).coeff 0 = 0
    simp
  · show (0 : H).coeff 0 = 0
    simp
  · show (-36 * (jNear j₀ - 1728) ^ 3).coeff 0 = -36 * (j₀ - 1728) ^ 3
    rw [neg_mul, HahnSeries.coeff_neg, coeff_zero_mul_mem (ofNat_mem 36) (Subring.pow_mem _ hw 3),
      coeff_zero_pow_mem hw, hc, coeff_zero_ofNat, neg_mul]
  · show (-(jNear j₀ - 1728) ^ 5).coeff 0 = -(j₀ - 1728) ^ 5
    rw [HahnSeries.coeff_neg, coeff_zero_pow_mem hw, hc]

theorem integralCoeffs_generic : IntegralCoeffs (goodModel j₀) := by
  rw [goodModel_generic h0 h1728]
  have hw := w_mem j₀
  refine ⟨orderTop_nonneg_of_mem hw, by simp [ofJNe0Or1728], by simp [ofJNe0Or1728],
    orderTop_nonneg_of_mem ?_, orderTop_nonneg_of_mem ?_⟩
  · show -36 * (jNear j₀ - 1728) ^ 3 ∈ integralO
    exact Subring.mul_mem _ (Subring.neg_mem _ (ofNat_mem 36)) (Subring.pow_mem _ hw 3)
  · show -(jNear j₀ - 1728) ^ 5 ∈ integralO
    exact Subring.neg_mem _ (Subring.pow_mem _ hw 5)

end Generic

section J1728

end J1728

section J0

end J0

end S12B3
p2m_reactivate "P2MW.S_ModularCurve_B3_goodModel_generic_spec.S12B3"

namespace S12B3

theorem orderTop_C_add_sMon {a : Qbar} (ha : a ≠ 0) : (HahnSeries.C a + sMon : H).orderTop = 0 := by
  have hC : (HahnSeries.C a : H).orderTop = 0 := by
    rw [HahnSeries.C_apply, HahnSeries.orderTop_single ha]; rfl
  have hs : (sMon : H).orderTop = 1 := by
    rw [HahnSeries.orderTop_single one_ne_zero]; rfl
  rw [HahnSeries.orderTop_add_eq_left (by rw [hC, hs]; exact zero_lt_one), hC]

theorem orderTop_jNear {j₀ : Qbar} (h0 : j₀ ≠ 0) : (jNear j₀).orderTop = 0 := by
  rw [jNear]; exact orderTop_C_add_sMon h0

theorem orderTop_w' {j₀ : Qbar} (h : j₀ ≠ 1728) : (jNear j₀ - 1728).orderTop = 0 := by
  rw [jNear_sub]; exact orderTop_C_add_sMon (sub_ne_zero.mpr h)

theorem orderTop_pow_of_eq_zero {x : H} (hx : x.orderTop = 0) (n : ℕ) : (x ^ n).orderTop = 0 := by
  induction n with
  | zero => rw [pow_zero, HahnSeries.orderTop_one]
  | succ n ih => rw [pow_succ, HahnSeries.orderTop_mul, ih, hx, add_zero]

theorem delta_nearCurve (j₀ : Qbar) : (nearCurve j₀).Δ = (jNear j₀) ^ 2 * (jNear j₀ - 1728) ^ 9 := by
  rw [nearCurve_eq, WeierstrassCurve.ofJNe0Or1728_Δ]

theorem orderTop_delta_nearCurve_generic {j₀ : Qbar} (h0 : j₀ ≠ 0) (h1728 : j₀ ≠ 1728) :
    (nearCurve j₀).Δ.orderTop = 0 := by
  rw [delta_nearCurve, HahnSeries.orderTop_mul, orderTop_pow_of_eq_zero (orderTop_jNear h0),
    orderTop_pow_of_eq_zero (orderTop_w' h1728), add_zero]

end S12B3
p2m_reactivate "P2MW.S_ModularCurve_B3_goodModel_generic_spec.S12B3"

end
p2m_reactivate "P2MW.S_ModularCurve_B3_goodModel_generic_spec.S12B3"

open ModularCurve.B3 ModularCurve.TatePoint WeierstrassCurve

theorem solution (j₀ : Qbar) (h0 : j₀ ≠ 0) (h1728 : j₀ ≠ 1728) :
    IntegralCoeffs (goodModel j₀) ∧ (goodModel j₀).Δ.orderTop = 0 ∧
      specialFibre (goodModel j₀) = WeierstrassCurve.ofJ j₀ := by
  refine ⟨S12B3.integralCoeffs_generic h0 h1728, ?_, ?_⟩
  · rw [goodModel_eq_nearCurve h0 h1728]; exact S12B3.orderTop_delta_nearCurve_generic h0 h1728
  · rw [S12B3.specialFibre_generic h0 h1728]; exact (WeierstrassCurve.ofJ_ne_0_ne_1728 j₀ h0 h1728).symm
