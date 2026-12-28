module
public import Definitions.Def_ModularCurve_X0ModL
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_transcendental_jqNModC

set_option autoImplicit false

open Polynomial

namespace ModularCurve
p2m_export "ModularCurve" "jqModC jqNModC qExpand_coeff_mul qExpand_coeff_of_not_dvd algebraMap_laurentSeries_eq_single coeff_jqModC_pow_self coeff_jqModC_pow_of_lt"
p2m_open "ModularCurve"

variable (K : Type*) [Field K] (N : ℕ) [NeZero N]

private theorem coeff_jqNModC_pow_self (i : ℕ) : (jqNModC K N ^ i).coeff (-((N : ℤ) * i)) = 1 := by
  rw [jqNModC, ← map_pow, show -((N : ℤ) * i) = (N : ℤ) * (-(i : ℤ)) by ring, qExpand_coeff_mul,
    coeff_jqModC_pow_self]

private theorem coeff_jqNModC_pow_of_lt (i : ℕ) {m : ℤ} (hm : m < -((N : ℤ) * i)) :
    (jqNModC K N ^ i).coeff m = 0 := by
  rw [jqNModC, ← map_pow]
  by_cases hdvd : (N : ℤ) ∣ m
  · obtain ⟨k, rfl⟩ := hdvd
    rw [qExpand_coeff_mul]
    apply coeff_jqModC_pow_of_lt
    have hN : (0 : ℤ) < N := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne N)
    have h1 : (N : ℤ) * k < N * (-(i : ℤ)) := by linarith
    exact lt_of_mul_lt_mul_left h1 hN.le
  · exact qExpand_coeff_of_not_dvd N _ hdvd

private theorem coeff_aeval_jqNModC_natDegree (P : K[X]) :
    (aeval (jqNModC K N) P).coeff (-((N : ℤ) * P.natDegree)) = P.leadingCoeff := by
  have hN : (0 : ℤ) < N := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne N)
  rw [aeval_eq_sum_range, HahnSeries.coeff_sum, Finset.sum_eq_single P.natDegree]
  · rw [Algebra.smul_def, algebraMap_laurentSeries_eq_single, HahnSeries.coeff_single_zero_mul,
      coeff_jqNModC_pow_self, mul_one, leadingCoeff]
  · intro i hi hne
    have hid : i < P.natDegree := lt_of_le_of_ne (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)) hne
    have h1 : (i : ℤ) < P.natDegree := by exact_mod_cast hid
    rw [Algebra.smul_def, algebraMap_laurentSeries_eq_single, HahnSeries.coeff_single_zero_mul,
      coeff_jqNModC_pow_of_lt K N i (by nlinarith), mul_zero]
  · intro h
    exact absurd (Finset.mem_range.mpr (Nat.lt_succ_self _)) h

private theorem aeval_jqNModC_ne_zero (P : K[X]) (hP : P ≠ 0) : aeval (jqNModC K N) P ≠ 0 :=
  HahnSeries.ne_zero_of_coeff_ne_zero
    (by rw [coeff_aeval_jqNModC_natDegree]; exact leadingCoeff_ne_zero.mpr hP)

private theorem solution_impl : Transcendental K (jqNModC K N) :=
  fun ⟨P, hP0, hPx⟩ => aeval_jqNModC_ne_zero K N P hP0 hPx

end ModularCurve

