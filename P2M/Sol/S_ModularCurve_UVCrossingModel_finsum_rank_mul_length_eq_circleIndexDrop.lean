import Mathlib
import Definitions.Def_ModularCurve_UVCrossingModel
import Definitions.Def_ModularCurve_UVCrossingGaussOrder
import Definitions.Def_ModularCurve_UVCrossingDominantIndices
import Definitions.Def_ModularCurve_UVCrossingChart
import Theorems.Thm_ModularCurve_UVCrossingModel_isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete
import Theorems.Thm_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring
import Theorems.Thm_ModularCurve_UVCrossingModel_exists_mem_fixedSubring_eq_add_mul_U
import Theorems.Thm_ModularCurve_UVCrossingModel_chartHom_C
import Theorems.Thm_ModularCurve_UVCrossingModel_isNoetherianRing
import Theorems.Thm_ModularCurve_UVCrossingModel_free_finite_finrank_quotient_span_of_isUnit_coeff
import Theorems.Thm_ModularCurve_UVCrossingModel_gaussOrder_mul
import Theorems.Thm_ModularCurve_UVCrossingModel_gaussOrder_mul_scale
import Theorems.Thm_ModularCurve_UVCrossingModel_exists_forall_factorial_dvd_sInf_dominantIndices_mem_succ
import Theorems.Thm_ModularCurve_UVCrossingModel_gaussOrder_succ_sub_eq_sInf_dominantIndices
import Theorems.Thm_ModularCurve_UVCrossingModel_gaussOrder_sub_pred_eq_sSup_dominantIndices
import Theorems.Thm_ModularCurve_UVCrossingModel_sInf_dominantIndices_mul_and_sSup_dominantIndices_mul
import Theorems.Thm_ModularCurve_UVCrossingModel_setOf_horizontal_mem_finite
import Theorems.Thm_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add
import Theorems.Thm_IsDiscreteValuationRing_charpoly_mulLeft_quotient_eq_finprod_single_slope
import P2M.Util
namespace P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop

set_option maxHeartbeats 800000
set_option autoImplicit false

universe u
set_option autoImplicit false

set_option autoImplicit false

open Finset BigOperators

namespace AnnulusNF

variable {W : Type*} [CommRing W] (I : Ideal W)

def psum (c : ℕ → W) (π : W) (k N : ℕ) : W := ∑ m ∈ range N, c (k + m) * π ^ m

theorem psum_succ (c : ℕ → W) (π : W) (k N : ℕ) :
    psum c π k (N + 1) = c k + π * psum c π (k + 1) N := by
  unfold psum
  rw [Finset.sum_range_succ', pow_zero, mul_one, add_comm, Finset.mul_sum]
  congr 1
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [pow_succ, show k + (m + 1) = k + 1 + m by omega]
  ring

theorem psum_sub_psum_mem (c : ℕ → W) (π : W) (hπ : π ∈ I) (k : ℕ) {M N : ℕ} (hMN : M ≤ N) :
    psum c π k N - psum c π k M ∈ I ^ M := by
  unfold psum
  rw [← Finset.sum_range_add_sum_Ico _ hMN, add_sub_cancel_left]
  refine Ideal.sum_mem _ fun m hm => ?_
  rw [Finset.mem_Ico] at hm
  exact Ideal.mul_mem_left _ _ (Ideal.pow_le_pow_right hm.1 (Ideal.pow_mem_pow hπ m))

theorem exists_diag_sum [IsAdicComplete I W] (c : ℕ → W) (π : W) (hπ : π ∈ I) :
    ∃ h : ℕ → W, ∀ k, h k = c k + π * h (k + 1) := by

  have hlim : ∀ k, ∃ L : W, ∀ N, psum c π k N ≡ L [SMOD (I ^ N • ⊤ : Submodule W W)] := by
    intro k
    refine IsPrecomplete.prec' (fun N => psum c π k N) ?_
    intro M N hMN
    rw [SModEq.sub_mem, smul_eq_mul, Ideal.mul_top]
    have := psum_sub_psum_mem I c π hπ k hMN
    rw [← Ideal.neg_mem_iff, neg_sub]
    exact this
  choose h hh using hlim
  refine ⟨h, fun k => ?_⟩

  rw [← sub_eq_zero]
  apply IsHausdorff.haus' (I := I) (h k - (c k + π * h (k + 1)))
  intro N
  rw [SModEq.sub_mem, sub_zero, smul_eq_mul, Ideal.mul_top]
  have h1 : psum c π k (N + 1) - h k ∈ I ^ (N + 1) := by
    have := hh k (N + 1); rwa [SModEq.sub_mem, smul_eq_mul, Ideal.mul_top] at this
  have h2 : psum c π (k + 1) N - h (k + 1) ∈ I ^ N := by
    have := hh (k + 1) N; rwa [SModEq.sub_mem, smul_eq_mul, Ideal.mul_top] at this
  have h1' : psum c π k (N + 1) - h k ∈ I ^ N := Ideal.pow_le_pow_right (Nat.le_succ N) h1
  have key : h k - (c k + π * h (k + 1)) =
      π * (psum c π (k + 1) N - h (k + 1)) - (psum c π k (N + 1) - h k) := by
    rw [psum_succ]; ring
  rw [key]
  exact Ideal.sub_mem _ (Ideal.mul_mem_left _ _ h2) h1'

theorem eq_zero_of_diag_rec [IsAdicComplete I W] (x : ℕ → W) (π : W) (hπ : π ∈ I)
    (hx : ∀ k, x k = π * x (k + 1)) (k : ℕ) : x k = 0 := by
  have hpow : ∀ n, x k = π ^ n * x (k + n) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [ih, hx (k + n), pow_succ, mul_assoc, show k + n + 1 = k + (n + 1) by omega]
  apply IsHausdorff.haus' (I := I) (x k)
  intro n
  rw [SModEq.sub_mem, sub_zero, smul_eq_mul, Ideal.mul_top, hpow n]
  exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_pow hπ n)

end AnnulusNF

namespace AnnulusNF

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"

variable {W : Type*} [CommRing W]

noncomputable abbrev ij (i j : ℕ) : Fin 2 →₀ ℕ := Finsupp.single 0 i + Finsupp.single 1 j

theorem ij_apply_zero (i j : ℕ) : ij i j 0 = i := by simp [ij]
theorem ij_apply_one (i j : ℕ) : ij i j 1 = j := by simp [ij]

theorem eq_ij (d : Fin 2 →₀ ℕ) : d = ij (d 0) (d 1) := by
  ext k
  fin_cases k <;> simp [ij]

theorem exists_coherent {I : Ideal W} [IsAdicComplete I W] (c : ℕ → ℕ → W) (π : W) (hπ : π ∈ I) :
    ∃ H : ℕ → ℕ → W, ∀ i j, H i j = c i j + π * H (i + 1) (j + 1) := by
  have hex : ∀ i j : ℕ, ∃ h : ℕ → W, ∀ k, h k = c (i + k) (j + k) + π * h (k + 1) :=
    fun i j => exists_diag_sum I (fun k => c (i + k) (j + k)) π hπ
  choose h hh using hex
  refine ⟨fun i j => h (i - min i j) (j - min i j) (min i j), fun i j => ?_⟩
  have hmin : min (i + 1) (j + 1) = min i j + 1 := Nat.add_min_add_right i j 1
  simp only [hmin, Nat.add_sub_add_right]
  have h1 := hh (i - min i j) (j - min i j) (min i j)
  rw [Nat.sub_add_cancel (Nat.min_le_left i j), Nat.sub_add_cancel (Nat.min_le_right i j)] at h1
  exact h1

theorem coeff_X_mul_X_mul (G : MvPowerSeries (Fin 2) W) (d : Fin 2 →₀ ℕ) :
    MvPowerSeries.coeff d ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 * G) =
      if 1 ≤ d 0 ∧ 1 ≤ d 1 then MvPowerSeries.coeff (ij (d 0 - 1) (d 1 - 1)) G else 0 := by
  have hXX : (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 =
      MvPowerSeries.monomial (ij 1 1) 1 := by
    rw [MvPowerSeries.X, MvPowerSeries.X, MvPowerSeries.monomial_mul_monomial, one_mul]
  rw [hXX, MvPowerSeries.coeff_monomial_mul]
  have hle : ij 1 1 ≤ d ↔ 1 ≤ d 0 ∧ 1 ≤ d 1 := by
    constructor
    · intro h; exact ⟨by simpa [ij] using h 0, by simpa [ij] using h 1⟩
    · rintro ⟨h0, h1⟩ k; fin_cases k <;> simp [ij, h0, h1]
  by_cases h : 1 ≤ d 0 ∧ 1 ≤ d 1
  · rw [if_pos (hle.2 h), if_pos h, one_mul]
    congr 1
    rw [eq_ij (d - ij 1 1)]
    simp [ij]
  · rw [if_neg (fun h' => h (hle.1 h')), if_neg h]

theorem exists_normalForm (ϖ : W) [IsAdicComplete (Ideal.span {ϖ}) W] (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) :
    ∃ ab : PowerSeries W × PowerSeries W,
      PowerSeries.constantCoeff ab.2 = 0 ∧ mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x := by
  classical
  obtain ⟨F, rfl⟩ := mk_surjective (ϖ ^ e) x
  set π : W := ϖ ^ e with hπdef
  have hπ : π ∈ Ideal.span {ϖ} := by
    rw [hπdef, ← Nat.sub_add_cancel he, pow_succ]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)
  let c : ℕ → ℕ → W := fun i j => MvPowerSeries.coeff (ij i j) F
  obtain ⟨H, hH⟩ := exists_coherent c π hπ
  let a : PowerSeries W := PowerSeries.mk fun i => H i 0
  let b : PowerSeries W := PowerSeries.mk fun j => if j = 0 then 0 else H 0 j
  let G : MvPowerSeries (Fin 2) W := fun d => H (d 0 + 1) (d 1 + 1)
  refine ⟨(a, b), by simp [b], ?_⟩

  symm
  change Ideal.Quotient.mk _ F = Ideal.Quotient.mk _ (inU a + inV b)
  rw [Ideal.Quotient.eq, Ideal.mem_span_singleton']
  refine ⟨G, ?_⟩
  rw [mul_comm]
  ext d
  rw [map_sub, sub_mul, map_sub, coeff_X_mul_X_mul, MvPowerSeries.coeff_C_mul, map_add, coeff_inU, coeff_inV]
  have hc : MvPowerSeries.coeff d F = c (d 0) (d 1) := by
    show _ = MvPowerSeries.coeff (ij (d 0) (d 1)) F
    rw [← eq_ij d]
  rw [hc]
  simp only [a, b, PowerSeries.coeff_mk]
  have hG : ∀ i j, MvPowerSeries.coeff (ij i j) G = H (i + 1) (j + 1) := by
    intro i j
    show G (ij i j) = _
    simp only [G, ij_apply_zero, ij_apply_one]
  have hGd : MvPowerSeries.coeff d G = H (d 0 + 1) (d 1 + 1) := rfl
  rw [hGd]
  have hrec := hH (d 0) (d 1)
  by_cases h0 : d 0 = 0 <;> by_cases h1 : d 1 = 0
  ·
    rw [if_neg (by omega), if_pos h1, if_pos h0, if_pos h1, h0, h1]
    rw [h0, h1] at hrec
    rw [hrec]; ring
  ·
    rw [if_neg (by omega), if_neg h1, if_pos h0, if_neg h1, h0]
    rw [h0] at hrec
    rw [hrec]; ring
  ·
    rw [if_neg (by omega), if_pos h1, if_neg h0, h1]
    rw [h1] at hrec
    rw [hrec]; ring
  ·
    rw [if_pos ⟨by omega, by omega⟩, if_neg h1, if_neg h0, hG, Nat.sub_add_cancel (by omega),
      Nat.sub_add_cancel (by omega), hrec]
    ring

theorem normalForm_unique (ϖ : W) [IsAdicComplete (Ideal.span {ϖ}) W] (e : ℕ) (he : 1 ≤ e)
    (a b a' b' : PowerSeries W) (hb : PowerSeries.constantCoeff b = 0) (hb' : PowerSeries.constantCoeff b' = 0)
    (h : mk (ϖ ^ e) (inU a + inV b) = mk (ϖ ^ e) (inU a' + inV b')) : a = a' ∧ b = b' := by
  classical
  set π : W := ϖ ^ e with hπdef
  have hπ : π ∈ Ideal.span {ϖ} := by
    rw [hπdef, ← Nat.sub_add_cancel he, pow_succ]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)
  change Ideal.Quotient.mk _ _ = Ideal.Quotient.mk _ _ at h
  rw [Ideal.Quotient.eq, Ideal.mem_span_singleton'] at h
  obtain ⟨G, hG⟩ := h
  rw [mul_comm] at hG

  have hoff : ∀ i j, MvPowerSeries.coeff (ij i j) G = π * MvPowerSeries.coeff (ij (i + 1) (j + 1)) G := by
    intro i j
    have hc := congrArg (MvPowerSeries.coeff (ij (i + 1) (j + 1))) hG
    rw [sub_mul, map_sub, coeff_X_mul_X_mul, MvPowerSeries.coeff_C_mul, ij_apply_zero, ij_apply_one,
      if_pos ⟨by omega, by omega⟩, Nat.add_sub_cancel, Nat.add_sub_cancel] at hc
    have hz : MvPowerSeries.coeff (ij (i + 1) (j + 1)) (inU a + inV b - (inU a' + inV b')) = 0 := by
      simp [coeff_inU, coeff_inV, ij_apply_zero, ij_apply_one]
    rw [hz] at hc
    exact sub_eq_zero.mp hc

  have hG0 : ∀ i j, MvPowerSeries.coeff (ij i j) G = 0 := by
    intro i j
    have := eq_zero_of_diag_rec (Ideal.span {ϖ}) (fun k => MvPowerSeries.coeff (ij (i + k) (j + k)) G) π hπ
      (fun k => by
        have := hoff (i + k) (j + k)
        simpa [Nat.add_assoc] using this) 0
    simpa using this
  have hGzero : G = 0 := by
    ext d; rw [eq_ij d, hG0, map_zero]
  rw [hGzero, mul_zero] at hG

  have hz : ∀ d, MvPowerSeries.coeff d (inU a + inV b - (inU a' + inV b')) = 0 := by
    intro d; rw [← hG, map_zero]
  constructor
  · ext i
    rcases Nat.eq_zero_or_pos i with rfl | hi
    · have h00 := hz (ij 0 0)
      simp only [map_sub, map_add, coeff_inU, coeff_inV, ij_apply_zero, ij_apply_one, if_true] at h00
      have hb0 : PowerSeries.coeff 0 b = 0 := by simpa using hb
      have hb0' : PowerSeries.coeff 0 b' = 0 := by simpa using hb'
      rw [hb0, hb0'] at h00
      exact sub_eq_zero.mp (by simpa using h00)
    · have h := hz (ij i 0)
      simp only [map_sub, map_add, coeff_inU, coeff_inV, ij_apply_zero, ij_apply_one, if_true,
        if_neg (Nat.pos_iff_ne_zero.mp hi), add_zero] at h
      exact sub_eq_zero.mp h
  · ext j
    rcases Nat.eq_zero_or_pos j with rfl | hj
    · have hb0 : PowerSeries.coeff 0 b = 0 := by simpa using hb
      have hb0' : PowerSeries.coeff 0 b' = 0 := by simpa using hb'
      rw [hb0, hb0']
    · have h := hz (ij 0 j)
      simp only [map_sub, map_add, coeff_inU, coeff_inV, ij_apply_zero, ij_apply_one, if_true,
        if_neg (Nat.pos_iff_ne_zero.mp hj), zero_add] at h
      exact sub_eq_zero.mp h

end AnnulusNF

namespace AnnulusG1

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel Finset"

variable {W : Type*} [CommRing W]

theorem le_map_sum_add (v : AddValuation W ℕ∞) {ι : Type*} (s : Finset ι) (a : ι → W) (n w : ℕ∞)
    (h : ∀ k ∈ s, n ≤ v (a k) + w) : n ≤ v (∑ k ∈ s, a k) + w := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert x s hx ih =>
      rw [Finset.sum_insert hx]
      have h1 : n ≤ v (a x) + w := h x (Finset.mem_insert_self x s)
      have h2 : n ≤ v (∑ k ∈ s, a k) + w := ih fun k hk => h k (Finset.mem_insert_of_mem hk)
      calc n ≤ min (v (a x)) (v (∑ k ∈ s, a k)) + w := by
            rw [← min_add_add_right]; exact le_min h1 h2
        _ ≤ v (a x + ∑ k ∈ s, a k) + w := add_le_add (v.map_add _ _) le_rfl

end AnnulusG1

namespace AnnulusNF

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel Finset"

variable {W : Type*} [CommRing W]

theorem exists_normalForm_rec (ϖ : W) [IsAdicComplete (Ideal.span {ϖ}) W] (e : ℕ) (he : 1 ≤ e)
    (F : MvPowerSeries (Fin 2) W) :
    ∃ H : ℕ → ℕ → W, (∀ i j, H i j = MvPowerSeries.coeff (ij i j) F + ϖ ^ e * H (i + 1) (j + 1)) ∧
      mk (ϖ ^ e) (inU (PowerSeries.mk fun i => H i 0) + inV (PowerSeries.mk fun j => if j = 0 then 0 else H 0 j)) =
        mk (ϖ ^ e) F := by
  classical
  set π : W := ϖ ^ e with hπdef
  have hπ : π ∈ Ideal.span {ϖ} := by
    rw [hπdef, ← Nat.sub_add_cancel he, pow_succ]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)
  let c : ℕ → ℕ → W := fun i j => MvPowerSeries.coeff (ij i j) F
  obtain ⟨H, hH⟩ := exists_coherent c π hπ
  refine ⟨H, hH, ?_⟩
  let a : PowerSeries W := PowerSeries.mk fun i => H i 0
  let b : PowerSeries W := PowerSeries.mk fun j => if j = 0 then 0 else H 0 j
  let G : MvPowerSeries (Fin 2) W := fun d => H (d 0 + 1) (d 1 + 1)
  symm
  change Ideal.Quotient.mk _ F = Ideal.Quotient.mk _ (inU a + inV b)
  rw [Ideal.Quotient.eq, Ideal.mem_span_singleton']
  refine ⟨G, ?_⟩
  rw [mul_comm]
  ext d
  rw [map_sub, sub_mul, map_sub, coeff_X_mul_X_mul, MvPowerSeries.coeff_C_mul, map_add, coeff_inU, coeff_inV]
  have hc : MvPowerSeries.coeff d F = c (d 0) (d 1) := by
    show _ = MvPowerSeries.coeff (ij (d 0) (d 1)) F
    rw [← eq_ij d]
  rw [hc]
  simp only [a, b, PowerSeries.coeff_mk]
  have hG : ∀ i j, MvPowerSeries.coeff (ij i j) G = H (i + 1) (j + 1) := by
    intro i j
    show G (ij i j) = _
    simp only [G, ij_apply_zero, ij_apply_one]
  have hGd : MvPowerSeries.coeff d G = H (d 0 + 1) (d 1 + 1) := rfl
  rw [hGd]
  have hrec := hH (d 0) (d 1)
  by_cases h0 : d 0 = 0 <;> by_cases h1 : d 1 = 0
  · rw [if_neg (by omega), if_pos h1, if_pos h0, if_pos h1, h0, h1]
    rw [h0, h1] at hrec
    rw [hrec]; ring
  · rw [if_neg (by omega), if_neg h1, if_pos h0, if_neg h1, h0]
    rw [h0] at hrec
    rw [hrec]; ring
  · rw [if_neg (by omega), if_pos h1, if_neg h0, h1]
    rw [h1] at hrec
    rw [hrec]; ring
  · rw [if_pos ⟨by omega, by omega⟩, if_neg h1, if_neg h0, hG, Nat.sub_add_cancel (by omega),
      Nat.sub_add_cancel (by omega), hrec]
    ring

theorem rec_iterate {H c : ℕ → ℕ → W} {π : W} (hH : ∀ i j, H i j = c i j + π * H (i + 1) (j + 1))
    (i j N : ℕ) :
    H i j = (∑ k ∈ range N, c (i + k) (j + k) * π ^ k) + π ^ N * H (i + N) (j + N) := by
  induction N with
  | zero => simp
  | succ N ih =>
      rw [ih, Finset.sum_range_succ, hH (i + N) (j + N), pow_succ]
      simp only [Nat.add_assoc]
      ring

end AnnulusNF

namespace AnnulusStepA

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel Finset P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.AnnulusNF P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.AnnulusG1"

variable {W : Type*} [CommRing W]

theorem annulusWeight_diag_U (e t : ℕ) (ht : t ≤ e) (i k : ℕ) :
    annulusWeight e t (ij (i + k) k) = i * t + k * e := by
  simp only [annulusWeight, ij_apply_zero, ij_apply_one]
  have : k * (e - t) + k * t = k * e := by rw [← mul_add, Nat.sub_add_cancel ht]
  nlinarith [this]

theorem annulusWeight_diag_V (e t : ℕ) (ht : t ≤ e) (j k : ℕ) :
    annulusWeight e t (ij k (j + k)) = j * (e - t) + k * e := by
  simp only [annulusWeight, ij_apply_zero, ij_apply_one]
  have : k * (e - t) + k * t = k * e := by rw [← mul_add, Nat.sub_add_cancel ht]
  nlinarith [this]

theorem min_le_v_H_U (v : AddValuation W ℕ∞) (π : W) (e t : ℕ) (ht : t ≤ e) (hπ : ((e : ℕ) : ℕ∞) ≤ v π)
    (F : MvPowerSeries (Fin 2) W) {H : ℕ → ℕ → W}
    (hH : ∀ i j, H i j = MvPowerSeries.coeff (ij i j) F + π * H (i + 1) (j + 1)) (N i : ℕ) :
    min (repGaussOrder v e t F) ((N * e : ℕ) : ℕ∞) ≤ v (H i 0) + ((i * t : ℕ) : ℕ∞) := by
  rw [rec_iterate hH i 0 N]
  simp only [Nat.zero_add]

  have hsum : repGaussOrder v e t F ≤
      v (∑ k ∈ range N, MvPowerSeries.coeff (ij (i + k) k) F * π ^ k) + ((i * t : ℕ) : ℕ∞) := by
    apply le_map_sum_add
    intro k _
    have h1 := repGaussOrder_le v e t F (ij (i + k) k)
    rw [annulusWeight_diag_U e t ht] at h1
    calc repGaussOrder v e t F ≤ v (MvPowerSeries.coeff (ij (i + k) k) F) + ((i * t + k * e : ℕ) : ℕ∞) := h1
      _ ≤ v (MvPowerSeries.coeff (ij (i + k) k) F * π ^ k) + ((i * t : ℕ) : ℕ∞) := by
          rw [v.map_mul, v.map_pow, Nat.cast_add, Nat.cast_mul]
          have hk : ((k : ℕ) : ℕ∞) * (e : ℕ∞) ≤ k • v π := by
            rw [nsmul_eq_mul]; exact mul_le_mul_right hπ _
          calc v (MvPowerSeries.coeff (ij (i + k) k) F) + (↑i * ↑t + ↑k * ↑e)
              = (v (MvPowerSeries.coeff (ij (i + k) k) F) + ↑k * ↑e) + ↑i * ↑t := by ring
            _ ≤ (v (MvPowerSeries.coeff (ij (i + k) k) F) + k • v π) + ↑i * ↑t :=
                add_le_add (add_le_add le_rfl hk) le_rfl

  have htail : ((N * e : ℕ) : ℕ∞) ≤ v (π ^ N * H (i + N) N) + ((i * t : ℕ) : ℕ∞) := by
    rw [v.map_mul, v.map_pow, Nat.cast_mul]
    have hN : ((N : ℕ) : ℕ∞) * (e : ℕ∞) ≤ N • v π := by
      rw [nsmul_eq_mul]; exact mul_le_mul_right hπ _
    calc (↑N * ↑e : ℕ∞) ≤ N • v π := hN
      _ ≤ N • v π + v (H (i + N) N) := le_self_add
      _ ≤ N • v π + v (H (i + N) N) + ↑(i * t) := le_self_add
  calc min (repGaussOrder v e t F) ((N * e : ℕ) : ℕ∞)
      ≤ min (v (∑ k ∈ range N, MvPowerSeries.coeff (ij (i + k) k) F * π ^ k) + ((i * t : ℕ) : ℕ∞))
          (v (π ^ N * H (i + N) N) + ((i * t : ℕ) : ℕ∞)) := min_le_min hsum htail
    _ = min (v (∑ k ∈ range N, MvPowerSeries.coeff (ij (i + k) k) F * π ^ k)) (v (π ^ N * H (i + N) N)) +
          ((i * t : ℕ) : ℕ∞) := (min_add_add_right _ _ _)
    _ ≤ _ := add_le_add (v.map_add _ _) le_rfl

theorem min_le_v_H_V (v : AddValuation W ℕ∞) (π : W) (e t : ℕ) (ht : t ≤ e) (hπ : ((e : ℕ) : ℕ∞) ≤ v π)
    (F : MvPowerSeries (Fin 2) W) {H : ℕ → ℕ → W}
    (hH : ∀ i j, H i j = MvPowerSeries.coeff (ij i j) F + π * H (i + 1) (j + 1)) (N j : ℕ) :
    min (repGaussOrder v e t F) ((N * e : ℕ) : ℕ∞) ≤ v (H 0 j) + ((j * (e - t) : ℕ) : ℕ∞) := by
  rw [rec_iterate hH 0 j N]
  simp only [Nat.zero_add]
  have hsum : repGaussOrder v e t F ≤
      v (∑ k ∈ range N, MvPowerSeries.coeff (ij k (j + k)) F * π ^ k) + ((j * (e - t) : ℕ) : ℕ∞) := by
    apply le_map_sum_add
    intro k _
    have h1 := repGaussOrder_le v e t F (ij k (j + k))
    rw [annulusWeight_diag_V e t ht] at h1
    calc repGaussOrder v e t F ≤ v (MvPowerSeries.coeff (ij k (j + k)) F) + ((j * (e - t) + k * e : ℕ) : ℕ∞) := h1
      _ ≤ v (MvPowerSeries.coeff (ij k (j + k)) F * π ^ k) + ((j * (e - t) : ℕ) : ℕ∞) := by
          rw [v.map_mul, v.map_pow, Nat.cast_add, Nat.cast_mul, Nat.cast_mul]
          have hk : ((k : ℕ) : ℕ∞) * (e : ℕ∞) ≤ k • v π := by
            rw [nsmul_eq_mul]; exact mul_le_mul_right hπ _
          calc v (MvPowerSeries.coeff (ij k (j + k)) F) + (↑j * ↑(e - t) + ↑k * ↑e)
              = (v (MvPowerSeries.coeff (ij k (j + k)) F) + ↑k * ↑e) + ↑j * ↑(e - t) := by ring
            _ ≤ (v (MvPowerSeries.coeff (ij k (j + k)) F) + k • v π) + ↑j * ↑(e - t) :=
                add_le_add (add_le_add le_rfl hk) le_rfl
  have htail : ((N * e : ℕ) : ℕ∞) ≤ v (π ^ N * H N (j + N)) + ((j * (e - t) : ℕ) : ℕ∞) := by
    rw [v.map_mul, v.map_pow, Nat.cast_mul]
    have hN : ((N : ℕ) : ℕ∞) * (e : ℕ∞) ≤ N • v π := by
      rw [nsmul_eq_mul]; exact mul_le_mul_right hπ _
    calc (↑N * ↑e : ℕ∞) ≤ N • v π := hN
      _ ≤ N • v π + v (H N (j + N)) := le_self_add
      _ ≤ N • v π + v (H N (j + N)) + ↑(j * (e - t)) := le_self_add
  calc min (repGaussOrder v e t F) ((N * e : ℕ) : ℕ∞)
      ≤ min (v (∑ k ∈ range N, MvPowerSeries.coeff (ij k (j + k)) F * π ^ k) + ((j * (e - t) : ℕ) : ℕ∞))
          (v (π ^ N * H N (j + N)) + ((j * (e - t) : ℕ) : ℕ∞)) := min_le_min hsum htail
    _ = min (v (∑ k ∈ range N, MvPowerSeries.coeff (ij k (j + k)) F * π ^ k)) (v (π ^ N * H N (j + N))) +
          ((j * (e - t) : ℕ) : ℕ∞) := (min_add_add_right _ _ _)
    _ ≤ _ := add_le_add (v.map_add _ _) le_rfl

theorem le_of_forall_min_le {ρ X : ℕ∞} {e : ℕ} (he : 1 ≤ e)
    (h : ∀ N : ℕ, min ρ ((N * e : ℕ) : ℕ∞) ≤ X) : ρ ≤ X := by
  rw [← ENat.forall_natCast_le_iff_le]
  intro a ha
  have h1 : (a : ℕ∞) ≤ ((a * e : ℕ) : ℕ∞) := by exact_mod_cast Nat.le_mul_of_pos_right a he
  exact le_trans (le_min ha h1) (h a)

theorem repGaussOrder_le_normalForm (v : AddValuation W ℕ∞) (π : W) (e t : ℕ) (he : 1 ≤ e) (ht : t ≤ e)
    (hπ : ((e : ℕ) : ℕ∞) ≤ v π) (F : MvPowerSeries (Fin 2) W) {H : ℕ → ℕ → W}
    (hH : ∀ i j, H i j = MvPowerSeries.coeff (ij i j) F + π * H (i + 1) (j + 1)) :
    repGaussOrder v e t F ≤
      repGaussOrder v e t (inU (PowerSeries.mk fun i => H i 0) + inV (PowerSeries.mk fun j => if j = 0 then 0 else H 0 j)) := by
  classical
  rw [le_repGaussOrder_iff]
  intro d
  rw [map_add, coeff_inU, coeff_inV]
  simp only [PowerSeries.coeff_mk]
  by_cases h0 : d 0 = 0 <;> by_cases h1 : d 1 = 0
  ·
    rw [if_pos h1, if_pos h0, if_pos h1, add_zero, h0]
    have := le_of_forall_min_le he fun N => min_le_v_H_U v π e t ht hπ F hH N 0
    simp only [Nat.zero_mul, Nat.cast_zero, add_zero] at this
    have hw : annulusWeight e t d = 0 := by simp [annulusWeight, h0, h1]
    rw [hw, Nat.cast_zero, add_zero]
    exact this
  ·
    rw [if_neg h1, if_pos h0, if_neg h1, zero_add]
    have hw : annulusWeight e t d = d 1 * (e - t) := by simp [annulusWeight, h0]
    rw [hw]
    exact le_of_forall_min_le he fun N => min_le_v_H_V v π e t ht hπ F hH N (d 1)
  ·
    rw [if_pos h1, if_neg h0, add_zero]
    have hw : annulusWeight e t d = d 0 * t := by simp [annulusWeight, h1]
    rw [hw]
    exact le_of_forall_min_le he fun N => min_le_v_H_U v π e t ht hπ F hH N (d 0)
  ·
    rw [if_neg h1, if_neg h0, add_zero, v.map_zero, top_add]
    exact le_top

end AnnulusStepA

set_option autoImplicit false

namespace AnnulusSlope

end AnnulusSlope

namespace AnnulusStepA

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel Finset P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.AnnulusNF P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.AnnulusG1"

variable {W : Type*} [CommRing W]

end AnnulusStepA

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

section Toolkit
variable {W : Type u} [CommRing W]
variable {R : Type u} [CommRing R] [Algebra W R]

end Toolkit

section Wside
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

theorem exists_eq_mul_C_pow_of_ne_zero (ϖ : W) (hϖ : Irreducible ϖ) (g : PowerSeries W) (hg : g ≠ 0) :
    ∃ (m : ℕ) (g' : PowerSeries W), (∃ k, IsUnit (PowerSeries.coeff k g')) ∧ g = g' * PowerSeries.C (ϖ ^ m) := by
  classical
  have hex : ∃ m : ℕ, ∃ k, addv (PowerSeries.coeff k g) = m := by
    obtain ⟨k, hk⟩ : ∃ k, PowerSeries.coeff k g ≠ 0 := by
      by_contra h
      push_neg at h
      exact hg (PowerSeries.ext fun k => by simpa using h k)
    obtain ⟨m, hm⟩ := ENat.ne_top_iff_exists.mp
      (mt IsDiscreteValuationRing.addVal_eq_top_iff.mp hk)
    exact ⟨m, k, hm.symm⟩
  let m := Nat.find hex
  obtain ⟨k₀, hk₀⟩ : ∃ k, addv (PowerSeries.coeff k g) = m := Nat.find_spec hex
  have hmin : ∀ k, (m : ℕ∞) ≤ addv (PowerSeries.coeff k g) := by
    intro k
    by_cases h0 : PowerSeries.coeff k g = 0
    · rw [h0, (IsDiscreteValuationRing.addVal W).map_zero]; exact le_top
    · obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.mp (mt IsDiscreteValuationRing.addVal_eq_top_iff.mp h0)
      rw [← hn]
      exact_mod_cast Nat.find_min' hex ⟨k, hn.symm⟩
  have hdvd : ∀ k, ϖ ^ m ∣ PowerSeries.coeff k g := by
    intro k
    rw [← IsDiscreteValuationRing.addVal_le_iff_dvd, IsDiscreteValuationRing.addVal_pow,
      IsDiscreteValuationRing.addVal_uniformizer hϖ]
    simpa using hmin k
  choose c hc using hdvd
  refine ⟨m, PowerSeries.mk c, ⟨k₀, ?_⟩, ?_⟩
  · rw [PowerSeries.coeff_mk, ← IsDiscreteValuationRing.addVal_eq_zero_iff]
    have h1 : addv (PowerSeries.coeff k₀ g) = (m : ℕ∞) + addv (c k₀) := by
      rw [hc k₀, IsDiscreteValuationRing.addVal_mul, IsDiscreteValuationRing.addVal_pow,
        IsDiscreteValuationRing.addVal_uniformizer hϖ]
      simp
    rw [hk₀] at h1
    have h2 : (m : ℕ∞) + addv (c k₀) = (m : ℕ∞) + 0 := by rw [add_zero]; exact h1.symm
    exact (WithTop.add_left_inj (ENat.coe_ne_top m)).mp h2
  · ext k
    rw [PowerSeries.coeff_mul_C, PowerSeries.coeff_mk, mul_comm]
    exact hc k

variable [IsAdicComplete (maximalIdeal W) W]

theorem moduleFinite_quotient_of_isUnit_coeff (g : PowerSeries W) (hg : ∃ k, IsUnit (PowerSeries.coeff k g)) :
    Module.Finite W (PowerSeries W ⧸ Ideal.span {g}) := by
  classical
  have hres : PowerSeries.map (IsLocalRing.residue W) g ≠ 0 := by
    obtain ⟨k, hk⟩ := hg
    intro h
    have := congrArg (PowerSeries.coeff k) h
    rw [PowerSeries.coeff_map, map_zero] at this
    exact (IsLocalRing.residue_ne_zero_iff_isUnit _).mpr hk this
  set d : ℕ := (PowerSeries.map (IsLocalRing.residue W) g).order.toNat with hd

  let φ : Polynomial.degreeLT W d →ₗ[W] (PowerSeries W ⧸ Ideal.span {g}) :=
    ((Ideal.Quotient.mkₐ W (Ideal.span {g})).toLinearMap.comp
      (Polynomial.coeToPowerSeries.algHom W).toLinearMap).comp (Polynomial.degreeLT W d).subtype
  haveI : Module.Finite W (Polynomial.degreeLT W d) :=
    Module.Finite.equiv (Polynomial.degreeLTEquiv W d).symm
  refine Module.Finite.of_surjective φ ?_
  intro q
  obtain ⟨f, rfl⟩ := Ideal.Quotient.mk_surjective q
  obtain ⟨q', r, hdiv⟩ := PowerSeries.exists_isWeierstrassDivision f (g := g) hres
  refine ⟨⟨r, Polynomial.mem_degreeLT.mpr hdiv.degree_lt⟩, ?_⟩
  change Ideal.Quotient.mk (Ideal.span {g}) ((r : PowerSeries W)) = Ideal.Quotient.mk _ f
  rw [Ideal.Quotient.mk_eq_mk_iff_sub_mem, hdiv.eq_mul_add]
  exact Ideal.mem_span_singleton'.mpr ⟨-q', by ring⟩

omit [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W] in
theorem algebraMap_powerSeries_apply (w : W) : algebraMap W (PowerSeries W) w = PowerSeries.C w := by
  rw [PowerSeries.algebraMap_apply]
  rfl

end Wside

end P1Arch

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

section Rside
variable {W : Type u} [CommRing W]

theorem algebraMap_eq_const (π w : W) : algebraMap W (UVCrossingModel W π) w = const π w := by
  change Ideal.Quotient.mk _ (algebraMap W (MvPowerSeries (Fin 2) W) w) = _
  rw [MvPowerSeries.algebraMap_apply]
  rfl

theorem isUnit_of_isUnit_const_self (π : W) (h : IsUnit (const π π)) : IsUnit π := by
  obtain ⟨y, hy⟩ := h.exists_right_inv
  obtain ⟨G, rfl⟩ := mk_surjective π y
  rw [const, ← map_mul, ← (mk π).map_one] at hy
  change Ideal.Quotient.mk (uvCrossingIdeal W π) _ = Ideal.Quotient.mk (uvCrossingIdeal W π) _ at hy
  rw [Ideal.Quotient.mk_eq_mk_iff_sub_mem] at hy
  obtain ⟨H, hH⟩ := Ideal.mem_span_singleton'.mp hy
  have h0 := congrArg MvPowerSeries.constantCoeff hH
  simp only [map_mul, map_sub, map_one, MvPowerSeries.constantCoeff_X, MvPowerSeries.constantCoeff_C] at h0
  exact isUnit_iff_exists_inv.mpr ⟨MvPowerSeries.constantCoeff G + MvPowerSeries.constantCoeff H,
    by linear_combination (-1 : W) * h0⟩

theorem crossingSwap_crossingSwap (π : W) (x : UVCrossingModel W π) :
    crossingSwap π (crossingSwap π x) = x := by
  obtain ⟨F, rfl⟩ := mk_surjective π x
  rw [crossingSwap_mk, crossingSwap_mk]
  congr 1
  change (MvPowerSeries.renameEquiv W (Equiv.swap (0 : Fin 2) 1))
      ((MvPowerSeries.renameEquiv W (Equiv.swap (0 : Fin 2) 1)) F) = F
  conv_lhs => rw [← Equiv.symm_swap, ← MvPowerSeries.renameEquiv_symm]
  exact (MvPowerSeries.renameEquiv W (Equiv.swap (0 : Fin 2) 1)).symm_apply_apply F

theorem isPrecomplete_span_pow (ϖ : W) (e : ℕ) (he : 1 ≤ e) [IsPrecomplete (Ideal.span {ϖ}) W] :
    IsPrecomplete (Ideal.span {ϖ ^ e}) W := by
  have key : ∀ k, (Ideal.span {ϖ ^ e}) ^ k = (Ideal.span {ϖ}) ^ (e * k) := by
    intro k
    rw [Ideal.span_singleton_pow, ← pow_mul, ← Ideal.span_singleton_pow]
  constructor
  intro f hf
  have hf' : ∀ {m n}, m ≤ n → f m ≡ f n [SMOD (Ideal.span {ϖ}) ^ m • (⊤ : Submodule W W)] := by
    intro m n hmn
    refine SModEq.mono ?_ (hf hmn)
    rw [key]
    exact Submodule.smul_mono_left (Ideal.pow_le_pow_right (by nlinarith))
  obtain ⟨L, hL⟩ := IsPrecomplete.prec' f hf'
  refine ⟨L, fun n => ?_⟩
  have h1 : f n ≡ f (e * n) [SMOD (Ideal.span {ϖ ^ e}) ^ n • (⊤ : Submodule W W)] := hf (by nlinarith)
  have h2 : f (e * n) ≡ L [SMOD (Ideal.span {ϖ ^ e}) ^ n • (⊤ : Submodule W W)] := by
    rw [key]; exact hL (e * n)
  exact h1.trans h2

end Rside

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

variable [IsAdicComplete (maximalIdeal W) W]

end P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete UVCrossingModel.range_chartHom_eq_fixedSubring UVCrossingModel.exists_mem_fixedSubring_eq_add_mul_U UVCrossingModel.chartHom_C UVCrossingModel.isNoetherianRing UVCrossingModel.free_finite_finrank_quotient_span_of_isUnit_coeff UVCrossingModel.sInf_dominantIndices_mul_and_sSup_dominantIndices_mul"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V const constHom constHom_apply mk_surjective crossingSwap crossingSwap_mk S D fixedSubring mem_fixedSubring_iff inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop chartHom isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete range_chartHom_eq_fixedSubring exists_mem_fixedSubring_eq_add_mul_U chartHom_C isNoetherianRing free_finite_finrank_quotient_span_of_isUnit_coeff gaussOrder_mul gaussOrder_mul_scale exists_forall_factorial_dvd_sInf_dominantIndices_mem_succ gaussOrder_succ_sub_eq_sInf_dominantIndices gaussOrder_sub_pred_eq_sSup_dominantIndices sInf_dominantIndices_mul_and_sSup_dominantIndices_mul setOf_horizontal_mem_finite exists_sInf_sSup_dominantIndices_charpoly_eq_add"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale"

open AnnulusNF AnnulusStepA

variable {W : Type u} [CommRing W]

@[scoped simp] theorem nfCoeff_negSucc (ab : PowerSeries W × PowerSeries W) (j : ℕ) :
    nfCoeff ab (Int.negSucc j) = PowerSeries.coeff (j + 1) ab.2 := rfl
@[scoped simp] theorem nfCoeff_natCast (ab : PowerSeries W × PowerSeries W) (i : ℕ) :
    nfCoeff ab (i : ℤ) = PowerSeries.coeff i ab.1 := rfl
omit [CommRing W] in
@[scoped simp] theorem nfExponent_negSucc (j : ℕ) : nfExponent (Int.negSucc j) = Finsupp.single 1 (j + 1) := rfl
omit [CommRing W] in
@[scoped simp] theorem nfExponent_natCast (i : ℕ) : nfExponent (i : ℤ) = Finsupp.single 0 i := rfl

theorem coeff_inU_add_inV (a b : PowerSeries W) (d : Fin 2 →₀ ℕ) :
    MvPowerSeries.coeff d (inU a + inV b) =
      (if d 1 = 0 then PowerSeries.coeff (d 0) a else 0) + (if d 0 = 0 then PowerSeries.coeff (d 1) b else 0) := by
  rw [map_add, coeff_inU, coeff_inV]

theorem coeff_nfExponent (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0) (n : ℤ) :
    MvPowerSeries.coeff (nfExponent n) (inU ab.1 + inV ab.2) = nfCoeff ab n := by
  cases n with
  | ofNat i =>
    rw [Int.ofNat_eq_natCast, nfExponent_natCast, nfCoeff_natCast, coeff_inU_add_inV]
    simp only [Finsupp.single_apply, Fin.one_eq_zero_iff, OfNat.ofNat_ne_one, if_false, if_true]
    by_cases hi : i = 0
    · subst hi; simp [hb]
    · simp [hi]
  | negSucc j =>
    rw [nfExponent_negSucc, nfCoeff_negSucc, coeff_inU_add_inV]
    simp [Finsupp.single_apply]

theorem termOrder_natCast (v : W → ℕ∞) (E t : ℕ) (ab : PowerSeries W × PowerSeries W) (i : ℕ) :
    termOrder v E t ab (i : ℤ) = v (PowerSeries.coeff i ab.1) + ((i * t : ℕ) : ℕ∞) := by
  simp [termOrder, annulusWeight]

theorem termOrder_negSucc (v : W → ℕ∞) (E t : ℕ) (ab : PowerSeries W × PowerSeries W) (j : ℕ) :
    termOrder v E t ab (Int.negSucc j) = v (PowerSeries.coeff (j + 1) ab.2) + (((j + 1) * (E - t) : ℕ) : ℕ∞) := by
  simp [termOrder, annulusWeight]

theorem repGaussOrder_normalForm_eq_iInf_termOrder
    (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) :
    repGaussOrder v E t (inU ab.1 + inV ab.2) = ⨅ n : ℤ, termOrder v E t ab n := by
  apply le_antisymm
  · refine le_iInf fun n => ?_
    have := repGaussOrder_le v E t (inU ab.1 + inV ab.2) (nfExponent n)
    rwa [coeff_nfExponent ab hb n] at this
  · rw [le_repGaussOrder_iff]
    intro d
    by_cases h0 : d 0 = 0 <;> by_cases h1 : d 1 = 0
    · have hd : d = nfExponent ((0 : ℕ) : ℤ) := by
        rw [nfExponent_natCast]; ext k; fin_cases k <;> simp [h0, h1]
      rw [hd, coeff_nfExponent ab hb]
      exact iInf_le _ _
    · obtain ⟨j, hj⟩ : ∃ j, d 1 = j + 1 := Nat.exists_eq_succ_of_ne_zero h1
      have hd : d = nfExponent (Int.negSucc j) := by
        rw [nfExponent_negSucc]; ext k; fin_cases k <;> simp [h0, hj]
      rw [hd, coeff_nfExponent ab hb]
      exact iInf_le _ _
    · obtain ⟨i, hi⟩ : ∃ i, d 0 = i + 1 := Nat.exists_eq_succ_of_ne_zero h0
      have hd : d = nfExponent ((i + 1 : ℕ) : ℤ) := by
        rw [nfExponent_natCast]; ext k; fin_cases k <;> simp [h1, hi]
      rw [hd, coeff_nfExponent ab hb]
      exact iInf_le _ _
    · rw [coeff_inU_add_inV, if_neg h1, if_neg h0, add_zero, hv0, top_add]
      exact le_top

private theorem _root_.ModularCurve.UVCrossingModel.mem_dominantIndices_iff (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) (n : ℤ) :
    n ∈ dominantIndices v E t ab ↔ termOrder v E t ab n = ⨅ m : ℤ, termOrder v E t ab m := by
  rw [dominantIndices, Set.mem_setOf_eq, repGaussOrder_normalForm_eq_iInf_termOrder v hv0 E t ab hb]

p2m_export "ModularCurve.UVCrossingModel" "mem_dominantIndices_iff"
private theorem _root_.ModularCurve.UVCrossingModel.dominantIndices_nonempty (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) : (dominantIndices v E t ab).Nonempty := by
  obtain ⟨n, hn⟩ := ciInf_mem (fun n : ℤ => termOrder v E t ab n)
  exact ⟨n, (mem_dominantIndices_iff v hv0 E t ab hb n).mpr hn⟩

p2m_export "ModularCurve.UVCrossingModel" "dominantIndices_nonempty"
private theorem _root_.ModularCurve.UVCrossingModel.dominantIndices_bddBelow (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (hte : t < E)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (hfin : (⨅ m : ℤ, termOrder v E t ab m) < ⊤) : BddBelow (dominantIndices v E t ab) := by
  obtain ⟨g, hg⟩ := ENat.ne_top_iff_exists.mp hfin.ne
  refine ⟨-(g : ℤ) - 1, fun n hn => ?_⟩
  rw [mem_dominantIndices_iff v hv0 E t ab hb] at hn
  by_contra hlt
  push Not at hlt
  obtain ⟨j, rfl⟩ : ∃ j : ℕ, n = Int.negSucc j := Int.eq_negSucc_of_lt_zero (by omega)
  have hj : g + 1 ≤ j + 1 := by
    have : (Int.negSucc j : ℤ) = -(j : ℤ) - 1 := by rw [Int.negSucc_eq]; ring
    omega
  have h1 : (((j + 1) * (E - t) : ℕ) : ℕ∞) ≤ termOrder v E t ab (Int.negSucc j) := by
    rw [termOrder_negSucc]; exact le_add_self
  rw [hn, ← hg] at h1
  have : (j + 1) * (E - t) ≤ g := by exact_mod_cast h1
  have het : 1 ≤ E - t := by omega
  nlinarith

p2m_export "ModularCurve.UVCrossingModel" "dominantIndices_bddBelow"
private theorem _root_.ModularCurve.UVCrossingModel.dominantIndices_bddAbove (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (ht0 : 0 < t)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (hfin : (⨅ m : ℤ, termOrder v E t ab m) < ⊤) : BddAbove (dominantIndices v E t ab) := by
  obtain ⟨g, hg⟩ := ENat.ne_top_iff_exists.mp hfin.ne
  refine ⟨(g : ℤ), fun n hn => ?_⟩
  rw [mem_dominantIndices_iff v hv0 E t ab hb] at hn
  by_contra hlt
  push Not at hlt
  obtain ⟨i, rfl⟩ : ∃ i : ℕ, n = (i : ℤ) := ⟨n.toNat, (Int.toNat_of_nonneg (by omega)).symm⟩
  have hi : g + 1 ≤ i := by omega
  have h1 : ((i * t : ℕ) : ℕ∞) ≤ termOrder v E t ab i := by rw [termOrder_natCast]; exact le_add_self
  rw [hn, ← hg] at h1
  have : i * t ≤ g := by exact_mod_cast h1
  nlinarith

p2m_export "ModularCurve.UVCrossingModel" "dominantIndices_bddAbove"
private theorem _root_.ModularCurve.UVCrossingModel.iInf_termOrder_lt_top (v : W → ℕ∞) (hv : ∀ c, v c = ⊤ → c = 0) (π : W) (E t : ℕ)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (hx : mk π (inU ab.1 + inV ab.2) ≠ 0) : (⨅ n : ℤ, termOrder v E t ab n) < ⊤ := by
  rw [lt_top_iff_ne_top]
  intro htop
  apply hx
  have hall : ∀ n, termOrder v E t ab n = ⊤ := fun n => top_le_iff.mp (htop ▸ iInf_le _ n)
  have hcoef : ∀ n, nfCoeff ab n = 0 := fun n => by
    apply hv
    have := hall n
    rw [termOrder] at this
    exact (WithTop.add_eq_top.mp this).resolve_right (ENat.coe_ne_top _)
  have ha : ab.1 = 0 := by
    ext i; simpa using hcoef (i : ℤ)
  have hb' : ab.2 = 0 := by
    ext j
    cases j with
    | zero => simpa using hb
    | succ j => simpa using hcoef (Int.negSucc j)
  have h0 : inU ab.1 + inV ab.2 = 0 := by
    ext d; rw [coeff_inU_add_inV, ha, hb']; simp
  rw [h0, map_zero]

p2m_export "ModularCurve.UVCrossingModel" "iInf_termOrder_lt_top"
end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve"

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"

namespace P1Branch

variable {W : Type u} [CommRing W]

variable [IsLocalRing W]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"

namespace P1Branch

variable {W : Type u} [CommRing W]

variable [IsLocalRing W]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"

namespace P1Branch

open AnnulusNF

variable {W : Type u} [CommRing W]

private theorem _root_.P1Branch.inU_C_mul (w : W) (a : PowerSeries W) : inU (PowerSeries.C w * a) = MvPowerSeries.C w * inU a := by
  ext d; rw [coeff_inU, MvPowerSeries.coeff_C_mul, coeff_inU]; split_ifs <;> simp [PowerSeries.coeff_C_mul]

p2m_export "P1Branch" "inU_C_mul"
private theorem _root_.P1Branch.inV_C_mul (w : W) (b : PowerSeries W) : inV (PowerSeries.C w * b) = MvPowerSeries.C w * inV b := by
  ext d; rw [coeff_inV, MvPowerSeries.coeff_C_mul, coeff_inV]; split_ifs <;> simp [PowerSeries.coeff_C_mul]

p2m_export "P1Branch" "inV_C_mul"
private theorem _root_.P1Branch.mk_C_mul (π w : W) (F : MvPowerSeries (Fin 2) W) : mk π (MvPowerSeries.C w * F) = const π w * mk π F := by
  rw [map_mul]; rfl

p2m_export "P1Branch" "mk_C_mul"
variable [IsDomain W] [IsDiscreteValuationRing W]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"

namespace P1Branch

open AnnulusNF

variable {W : Type u} [CommRing W]

variable [IsDomain W] [IsDiscreteValuationRing W]

variable [IsAdicComplete (maximalIdeal W) W]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete UVCrossingModel.range_chartHom_eq_fixedSubring UVCrossingModel.exists_mem_fixedSubring_eq_add_mul_U UVCrossingModel.chartHom_C UVCrossingModel.isNoetherianRing UVCrossingModel.free_finite_finrank_quotient_span_of_isUnit_coeff UVCrossingModel.sInf_dominantIndices_mul_and_sSup_dominantIndices_mul"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V const constHom constHom_apply mk_surjective crossingSwap crossingSwap_mk S D fixedSubring mem_fixedSubring_iff inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop chartHom isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete range_chartHom_eq_fixedSubring exists_mem_fixedSubring_eq_add_mul_U chartHom_C isNoetherianRing free_finite_finrank_quotient_span_of_isUnit_coeff gaussOrder_mul gaussOrder_mul_scale exists_forall_factorial_dvd_sInf_dominantIndices_mem_succ gaussOrder_succ_sub_eq_sInf_dominantIndices gaussOrder_sub_pred_eq_sSup_dominantIndices sInf_dominantIndices_mul_and_sSup_dominantIndices_mul setOf_horizontal_mem_finite exists_sInf_sSup_dominantIndices_charpoly_eq_add"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale"

section KinkGeneral
variable {W : Type u} [CommRing W]

end KinkGeneral
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"

section Monotone
variable {W : Type u} [CommRing W]

end Monotone
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"

end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"

namespace P1Branch

open AnnulusNF

variable {W : Type u} [CommRing W]

variable [IsDomain W] [IsDiscreteValuationRing W]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"

namespace P1Branch

open AnnulusNF

variable {W : Type u} [CommRing W]

noncomputable def shift (p : PowerSeries W) : PowerSeries W := PowerSeries.mk fun i => PowerSeries.coeff (i + 1) p

@[scoped simp] theorem coeff_shift (p : PowerSeries W) (i : ℕ) : PowerSeries.coeff i (shift p) = PowerSeries.coeff (i + 1) p := by
  simp [shift]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

namespace P1Branch

open AnnulusNF

variable {W : Type u} [CommRing W]

variable [IsDomain W] [IsDiscreteValuationRing W]

variable [IsAdicComplete (maximalIdeal W) W]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

namespace P1Branch

open AnnulusNF

section coeffSums

variable {K : Type*} [CommSemiring K] {N : ℕ}

end coeffSums
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

variable {W : Type u} [CommRing W]

section red

variable [IsLocalRing W]

end red
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

variable [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

namespace P1Branch

open AnnulusNF

variable {W : Type u} [CommRing W]

variable [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

namespace P1Branch
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

namespace P1Branch

open AnnulusNF

section generic

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

end generic
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

variable {W : Type u} [CommRing W]

variable [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

theorem noZeroSMulDivisors_of_isSMulRegular (ϖ : W) (hϖ : Irreducible ϖ)
    (M : Type u) [AddCommGroup M] [Module W M] (hreg : IsSMulRegular M ϖ) : NoZeroSMulDivisors W M := by
  refine ⟨fun {c m} h => ?_⟩
  by_cases hc : c = 0
  · exact Or.inl hc
  right
  obtain ⟨n, u, rfl⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hc hϖ
  have h1 : ϖ ^ n • m = 0 := by
    have := congrArg (fun z => (↑u⁻¹ : W) • z) h
    beta_reduce at this
    rw [smul_zero, smul_smul, ← mul_assoc, Units.inv_mul, one_mul] at this
    exact this
  have h2 : ϖ ^ n • m = ϖ ^ n • (0 : M) := by rw [h1, smul_zero]
  exact (hreg.pow n) h2

variable [IsAdicComplete (maximalIdeal W) W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

theorem free_finite_finrank_quotient_of_good (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (hgood0 : ∃ i, IsUnit (PowerSeries.coeff i ab.1))
    (hgoodE : IsUnit (PowerSeries.constantCoeff ab.1) ∨ ∃ j, 1 ≤ j ∧ IsUnit (PowerSeries.coeff j ab.2)) :
    Module.Free W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x}) ∧
    Module.Finite W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x}) ∧
    ((Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x}) : ℤ) =
      sInf (dominantIndices addv e 0 ab) - sSup (dominantIndices addv e e ab)) :=
  ModularCurve.UVCrossingModel.free_finite_finrank_quotient_span_of_isUnit_coeff ϖ hϖ e he x hx ab hb habx hgood0 hgoodE

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]

set_option synthInstance.maxHeartbeats 400000

theorem moduleFinite_quotient_of_mem_of_isSMulRegular (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0) (J : Ideal (UVCrossingModel W (ϖ ^ e))) (hxJ : x ∈ J)
    (hϖreg : IsSMulRegular (UVCrossingModel W (ϖ ^ e) ⧸ J) ϖ) :
    Module.Finite W (UVCrossingModel W (ϖ ^ e) ⧸ J) := by
  classical
  obtain ⟨hdom, hloc, -⟩ :=
    ModularCurve.UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete ϖ hϖ e he
  haveI := hdom
  haveI := hloc
  haveI : IsNoetherianRing (UVCrossingModel W (ϖ ^ e)) := UVCrossingModel.isNoetherianRing (ϖ ^ e)
  have hmax : maximalIdeal W = Ideal.span {ϖ} := (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ
  haveI : IsAdicComplete (Ideal.span {ϖ}) W := hmax ▸ (inferInstance : IsAdicComplete (maximalIdeal W) W)
  haveI : IsPrecomplete (Ideal.span {ϖ ^ e}) W := isPrecomplete_span_pow ϖ e he

  have hreg : ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 - MvPowerSeries.C (ϖ ^ e)) ∈
      nonZeroDivisors (MvPowerSeries (Fin 2) W) := by
    apply mem_nonZeroDivisors_of_ne_zero
    intro h
    have h0 := congrArg MvPowerSeries.constantCoeff h
    simp only [map_sub, map_mul, MvPowerSeries.constantCoeff_X, MvPowerSeries.constantCoeff_C, map_zero,
      mul_zero, zero_sub, neg_eq_zero] at h0
    exact pow_ne_zero e hϖ.ne_zero h0
  have hsep : ∀ y : UVCrossingModel W (ϖ ^ e), (∀ B : ℕ, y ∈ Ideal.span {const (ϖ ^ e) (ϖ ^ e)} ^ B) → y = 0 := by
    intro y hy
    have hne : Ideal.span {const (ϖ ^ e) (ϖ ^ e)} ≠ ⊤ := by
      apply Ideal.span_singleton_ne_top
      intro hu
      exact hϖ.1 ((isUnit_pow_iff (by omega)).mp (isUnit_of_isUnit_const_self _ hu))
    have hbot := Ideal.iInf_pow_eq_bot_of_isLocalRing _ hne
    have hmem : y ∈ (⨅ i : ℕ, Ideal.span {const (ϖ ^ e) (ϖ ^ e)} ^ i) := Ideal.mem_iInf.mpr hy
    rw [hbot] at hmem
    exact Ideal.mem_bot.mp hmem
  have hrange := ModularCurve.UVCrossingModel.range_chartHom_eq_fixedSubring (π := ϖ ^ e) hreg hsep

  have hn_fixed : x * crossingSwap (ϖ ^ e) x ∈ fixedSubring (ϖ ^ e) := by
    rw [mem_fixedSubring_iff, map_mul, crossingSwap_crossingSwap, mul_comm]
  have hn_range : x * crossingSwap (ϖ ^ e) x ∈ (chartHom (ϖ ^ e)).range := hrange ▸ hn_fixed
  obtain ⟨n, hn⟩ := RingHom.mem_range.mp hn_range
  have hn0 : n ≠ 0 := by
    rintro rfl
    rw [map_zero] at hn
    exact mul_ne_zero hx ((RingEquiv.map_ne_zero_iff (crossingSwap (ϖ ^ e))).mpr hx) hn.symm

  obtain ⟨m, n', hn'u, hnn'⟩ := exists_eq_mul_C_pow_of_ne_zero ϖ hϖ n hn0
  haveI : Module.Finite W (PowerSeries W ⧸ Ideal.span {n'}) := moduleFinite_quotient_of_isUnit_coeff n' hn'u

  let χ : PowerSeries W →ₐ[W] UVCrossingModel W (ϖ ^ e) := AlgHom.mk (chartHom (ϖ ^ e)) (fun w => by
    change chartHom (ϖ ^ e) (algebraMap W (PowerSeries W) w) = algebraMap W _ w
    rw [algebraMap_powerSeries_apply, ModularCurve.UVCrossingModel.chartHom_C, algebraMap_eq_const])

  have hn'x : chartHom (ϖ ^ e) n' ∈ J := by
    have hsm : (ϖ ^ m) • chartHom (ϖ ^ e) n' = chartHom (ϖ ^ e) n := by
      change (ϖ ^ m) • χ n' = χ n
      rw [← map_smul, PowerSeries.smul_eq_C_mul, mul_comm, ← hnn']
    rw [← Ideal.Quotient.eq_zero_iff_mem]
    have hpow : (ϖ ^ m) • Ideal.Quotient.mk J (chartHom (ϖ ^ e) n') =
        (ϖ ^ m) • (0 : UVCrossingModel W (ϖ ^ e) ⧸ J) := by
      rw [smul_zero, ← Ideal.Quotient.mkₐ_eq_mk W, ← map_smul, Ideal.Quotient.mkₐ_eq_mk, Ideal.Quotient.eq_zero_iff_mem,
        hsm, hn]
      exact J.mul_mem_right _ hxJ
    exact (hϖreg.pow m) hpow
  let ψ : UVCrossingModel W (ϖ ^ e) → (PowerSeries W →ₗ[W] (UVCrossingModel W (ϖ ^ e) ⧸ J)) :=
    fun r₀ => (Ideal.Quotient.mkₐ W (J)).toLinearMap ∘ₗ (LinearMap.mulRight W r₀) ∘ₗ χ.toLinearMap
  have hψ : ∀ r₀ f, ψ r₀ f = Ideal.Quotient.mk (J) (chartHom (ϖ ^ e) f * r₀) := fun _ _ => rfl
  have hker : ∀ r₀, (Ideal.span {n'}).restrictScalars W ≤ LinearMap.ker (ψ r₀) := by
    intro r₀ z hz
    rw [Submodule.restrictScalars_mem] at hz
    obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp hz
    rw [LinearMap.mem_ker, hψ, (chartHom (ϖ ^ e)).map_mul, Ideal.Quotient.eq_zero_iff_mem]
    exact J.mul_mem_right _ (J.mul_mem_left _ hn'x)
  let P : Submodule W (PowerSeries W) := (Ideal.span {n'}).restrictScalars W
  let Φ : ((PowerSeries W ⧸ P) × (PowerSeries W ⧸ P)) →ₗ[W] (UVCrossingModel W (ϖ ^ e) ⧸ J) :=
    (P.liftQ (ψ 1) (hker 1)).coprod (P.liftQ (ψ (U (ϖ ^ e))) (hker _))
  have hΦ : Function.Surjective Φ := by
    intro q
    obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective q
    obtain ⟨a, b, ha, hb, rfl⟩ := ModularCurve.UVCrossingModel.exists_mem_fixedSubring_eq_add_mul_U (ϖ ^ e) r
    rw [← hrange] at ha hb
    obtain ⟨f, rfl⟩ := RingHom.mem_range.mp ha
    obtain ⟨g, rfl⟩ := RingHom.mem_range.mp hb
    refine ⟨(Submodule.Quotient.mk f, Submodule.Quotient.mk g), ?_⟩
    rw [LinearMap.coprod_apply, Submodule.liftQ_apply, Submodule.liftQ_apply, hψ, hψ, ← map_add, mul_one]

  let eQ : (PowerSeries W ⧸ P) ≃ₗ[W] (PowerSeries W ⧸ Ideal.span {n'}) :=
    Submodule.Quotient.restrictScalarsEquiv W (Ideal.span {n'})
  haveI : Module.Finite W (PowerSeries W ⧸ P) := Module.Finite.equiv eQ.symm
  exact Module.Finite.of_surjective Φ hΦ

omit [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W] in

theorem isSMulRegular_quotient_of_const_not_mem (ϖ : W) (e : ℕ) (P : Ideal (UVCrossingModel W (ϖ ^ e))) [P.IsPrime]
    (hPϖ : const (ϖ ^ e) ϖ ∉ P) : IsSMulRegular (UVCrossingModel W (ϖ ^ e) ⧸ P) ϖ := by
  intro p₁ p₂ hpq
  simp only at hpq
  obtain ⟨y₁, rfl⟩ := Ideal.Quotient.mk_surjective p₁
  obtain ⟨y₂, rfl⟩ := Ideal.Quotient.mk_surjective p₂
  rw [Ideal.Quotient.eq]
  have h' : Ideal.Quotient.mk P (const (ϖ ^ e) ϖ * (y₁ - y₂)) = 0 := by
    rw [← algebraMap_eq_const, map_mul, Ideal.Quotient.mk_algebraMap, ← Algebra.smul_def, map_sub, smul_sub]
    exact sub_eq_zero.mpr hpq
  rw [Ideal.Quotient.eq_zero_iff_mem] at h'
  exact ((Ideal.IsPrime.mem_or_mem ‹P.IsPrime› h').resolve_left hPϖ)

theorem free_finite_quotient_prime (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0) (P : Ideal (UVCrossingModel W (ϖ ^ e))) [P.IsPrime]
    (hxP : x ∈ P) (hPϖ : const (ϖ ^ e) ϖ ∉ P) :
    Module.Finite W (UVCrossingModel W (ϖ ^ e) ⧸ P) ∧ Module.Free W (UVCrossingModel W (ϖ ^ e) ⧸ P) := by
  have hreg := isSMulRegular_quotient_of_const_not_mem ϖ e P hPϖ
  haveI := moduleFinite_quotient_of_mem_of_isSMulRegular ϖ hϖ e he x hx P hxP hreg
  haveI := noZeroSMulDivisors_of_isSMulRegular ϖ hϖ (UVCrossingModel W (ϖ ^ e) ⧸ P) hreg
  have hTF : Module.IsTorsionFree W (UVCrossingModel W (ϖ ^ e) ⧸ P) :=
    ⟨fun r hr => smul_right_injective (UVCrossingModel W (ϖ ^ e) ⧸ P) (IsRegular.ne_zero hr)⟩
  exact ⟨inferInstance, @Module.free_of_finite_type_torsion_free' W _ (UVCrossingModel W (ϖ ^ e) ⧸ P) _ _ _ _ _ hTF⟩

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

universe v w

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

attribute [local instance] Algebra.TensorProduct.rightAlgebra

attribute [local instance] Algebra.TensorProduct.rightAlgebra

section Inputs

open IsLocalRing

theorem length_eq_of_orderIso {R : Type*} {R' : Type*} [Ring R] [Ring R'] {M : Type*} {M' : Type*}
    [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R' M'] (e : Submodule R M ≃o Submodule R' M') :
    Module.length R M = Module.length R' M' := by
  apply WithBot.coe_injective
  rw [Module.coe_length, Module.coe_length]
  exact Order.krullDim_eq_of_orderIso e

theorem length_self_eq_of_ringEquiv {R : Type*} {R' : Type*} [CommRing R] [CommRing R'] (e : R ≃+* R') :
    Module.length R R = Module.length R' R' :=
  (length_eq_of_orderIso (Ideal.relIsoOfBijective e e.bijective)).symm

noncomputable def restrictScalarsOrderIsoOfSurjective (S T : Type*) [CommRing S] [CommRing T] [Algebra S T]
    (N : Type*) [AddCommGroup N] [Module T N] [Module S N] [IsScalarTower S T N]
    (h : Function.Surjective (algebraMap S T)) : Submodule T N ≃o Submodule S N where
  toFun p := p.restrictScalars S
  invFun p :=
    { carrier := p
      add_mem' := p.add_mem
      zero_mem' := p.zero_mem
      smul_mem' := fun t n hn => by
        obtain ⟨s, rfl⟩ := h t
        rw [algebraMap_smul]
        exact p.smul_mem s hn }
  left_inv p := by ext; rfl
  right_inv p := by ext; rfl
  map_rel_iff' := Iff.rfl

theorem length_eq_of_surjective_algebraMap (S T : Type*) [CommRing S] [CommRing T] [Algebra S T]
    (N : Type*) [AddCommGroup N] [Module T N] [Module S N] [IsScalarTower S T N]
    (h : Function.Surjective (algebraMap S T)) : Module.length S N = Module.length T N :=
  (length_eq_of_orderIso (restrictScalarsOrderIsoOfSurjective S T N h)).symm

theorem length_localization_atPrime_eq_of_isLocalization
    (B : Type u) [CommRing B] (S : Submonoid B) (A : Type v) [CommRing A] [Algebra B A] [IsLocalization S A]
    (𝔪 : Ideal A) [𝔪.IsPrime] :
    Module.length (Localization.AtPrime 𝔪) (Localization.AtPrime 𝔪) =
      Module.length (Localization.AtPrime (𝔪.comap (algebraMap B A))) (Localization.AtPrime (𝔪.comap (algebraMap B A))) := by
  haveI : IsLocalization.AtPrime (Localization.AtPrime 𝔪) (𝔪.comap (algebraMap B A)) :=
    IsLocalization.isLocalization_isLocalization_atPrime_isLocalization S (Localization.AtPrime 𝔪) 𝔪
  exact length_self_eq_of_ringEquiv
    (IsLocalization.algEquiv (𝔪.comap (algebraMap B A)).primeCompl (Localization.AtPrime 𝔪)
      (Localization.AtPrime (𝔪.comap (algebraMap B A)))).toRingEquiv

theorem length_localizedModule_quotient_eq_length_localization
    (R : Type u) [CommRing R] (I : Ideal R) (Q : Ideal (R ⧸ I)) [Q.IsPrime] :
    Module.length (Localization.AtPrime (Q.comap (Ideal.Quotient.mk I)))
        (LocalizedModule (Q.comap (Ideal.Quotient.mk I)).primeCompl (R ⧸ I)) =
      Module.length (Localization.AtPrime Q) (Localization.AtPrime Q) := by
  set P : Ideal R := Q.comap (Ideal.Quotient.mk I) with hP

  have hS : Algebra.algebraMapSubmonoid (R ⧸ I) P.primeCompl = Q.primeCompl := by
    ext z
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact hs
    · intro hz
      obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective z
      exact ⟨s, hz, rfl⟩

  haveI : IsLocalization (Algebra.algebraMapSubmonoid (R ⧸ I) P.primeCompl) (Localization.AtPrime Q) := by
    rw [hS]; infer_instance
  haveI hloc : IsLocalizedModule P.primeCompl
      (IsScalarTower.toAlgHom R (R ⧸ I) (Localization.AtPrime Q)).toLinearMap :=
    isLocalizedModule_iff_isLocalization.mpr inferInstance
  let e₀ : LocalizedModule P.primeCompl (R ⧸ I) ≃ₗ[R] Localization.AtPrime Q :=
    IsLocalizedModule.iso P.primeCompl (IsScalarTower.toAlgHom R (R ⧸ I) (Localization.AtPrime Q)).toLinearMap

  let φ : Localization.AtPrime P →+* Localization.AtPrime Q :=
    Localization.localRingHom P Q (Ideal.Quotient.mk I) hP
  letI : Algebra (Localization.AtPrime P) (Localization.AtPrime Q) := φ.toAlgebra
  haveI : IsScalarTower R (Localization.AtPrime P) (Localization.AtPrime Q) :=
    IsScalarTower.of_algebraMap_eq (fun r => by
      rw [RingHom.algebraMap_toAlgebra]
      change algebraMap (R ⧸ I) (Localization.AtPrime Q) (Ideal.Quotient.mk I r) = φ (algebraMap R _ r)
      rw [Localization.localRingHom_to_map])
  have hφ : Function.Surjective (algebraMap (Localization.AtPrime P) (Localization.AtPrime Q)) := by
    intro z
    obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective Q.primeCompl z
    obtain ⟨a', ha'⟩ := Ideal.Quotient.mk_surjective a
    obtain ⟨s', hs'⟩ := Ideal.Quotient.mk_surjective (s : R ⧸ I)
    have hs'P : s' ∈ P.primeCompl := by
      change Ideal.Quotient.mk I s' ∉ Q
      rw [hs']; exact s.2
    refine ⟨IsLocalization.mk' _ a' ⟨s', hs'P⟩, ?_⟩
    rw [RingHom.algebraMap_toAlgebra, Localization.localRingHom_mk']
    congr 1
    · exact Subtype.ext hs'
  let e : LocalizedModule P.primeCompl (R ⧸ I) ≃ₗ[Localization.AtPrime P] Localization.AtPrime Q :=
    LinearEquiv.extendScalarsOfIsLocalization P.primeCompl (Localization.AtPrime P) e₀
  rw [e.length_eq]
  exact length_eq_of_surjective_algebraMap _ _ _ hφ

end Inputs
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

section GenericH1
variable {W : Type u} [CommRing W] [IsDomain W]
variable (R : Type u) [CommRing R] [Algebra W R] (I : Ideal R)

noncomputable def primeOfMax (𝔪 : MaximalSpectrum ((FractionRing W) ⊗[W] (R ⧸ I))) : PrimeSpectrum R :=
  ⟨(𝔪.asIdeal.comap (algebraMap (R ⧸ I) ((FractionRing W) ⊗[W] (R ⧸ I)))).comap (Ideal.Quotient.mk I), by
    haveI := 𝔪.isMaximal.isPrime
    exact inferInstance⟩

theorem primeOfMax_asIdeal (𝔪 : MaximalSpectrum ((FractionRing W) ⊗[W] (R ⧸ I))) :
    (primeOfMax R I 𝔪).asIdeal =
      (𝔪.asIdeal.comap (algebraMap (R ⧸ I) ((FractionRing W) ⊗[W] (R ⧸ I)))).comap (Ideal.Quotient.mk I) := rfl

theorem mem_range_primeOfMax [Module.Finite (FractionRing W) ((FractionRing W) ⊗[W] (R ⧸ I))]
    (P : PrimeSpectrum R) (hIP : I ≤ P.asIdeal)
    (hdisj : Disjoint (↑(Algebra.algebraMapSubmonoid R (nonZeroDivisors W)) : Set R) ↑P.asIdeal) :
    P ∈ Set.range (primeOfMax (W := W) R I) := by
  classical
  haveI : IsLocalization (Algebra.algebraMapSubmonoid (R ⧸ I) (nonZeroDivisors W)) ((FractionRing W) ⊗[W] (R ⧸ I)) :=
    IsLocalization.tensorRight (FractionRing W) (nonZeroDivisors W)
  haveI : IsArtinianRing ((FractionRing W) ⊗[W] (R ⧸ I)) := IsArtinianRing.of_finite (FractionRing W) _
  have hker : RingHom.ker (Ideal.Quotient.mk I) ≤ P.asIdeal := by rw [Ideal.mk_ker]; exact hIP
  haveI hPbar : (P.asIdeal.map (Ideal.Quotient.mk I)).IsPrime :=
    Ideal.map_isPrime_of_surjective Ideal.Quotient.mk_surjective hker
  have hback : (P.asIdeal.map (Ideal.Quotient.mk I)).comap (Ideal.Quotient.mk I) = P.asIdeal := by
    rw [Ideal.comap_map_of_surjective _ Ideal.Quotient.mk_surjective, ← RingHom.ker_eq_comap_bot, Ideal.mk_ker]
    exact sup_eq_left.mpr hIP
  have hdisj' : Disjoint (↑(Algebra.algebraMapSubmonoid (R ⧸ I) (nonZeroDivisors W)) : Set (R ⧸ I))
      ↑(P.asIdeal.map (Ideal.Quotient.mk I)) := by
    rw [Set.disjoint_left]
    intro b hb hbP
    obtain ⟨w, hw, rfl⟩ := Submonoid.mem_map.mp hb
    rw [SetLike.mem_coe, ← Ideal.Quotient.mk_algebraMap, ← Ideal.mem_comap, hback] at hbP
    exact Set.disjoint_left.mp hdisj (Algebra.mem_algebraMapSubmonoid_of_mem ⟨w, hw⟩) hbP
  set 𝔪 : Ideal ((FractionRing W) ⊗[W] (R ⧸ I)) :=
    (P.asIdeal.map (Ideal.Quotient.mk I)).map (algebraMap (R ⧸ I) ((FractionRing W) ⊗[W] (R ⧸ I))) with h𝔪
  haveI h𝔪p : 𝔪.IsPrime := IsLocalization.isPrime_of_isPrime_disjoint _ _ _ hPbar hdisj'
  haveI h𝔪m : 𝔪.IsMaximal := IsArtinianRing.isMaximal_of_isPrime 𝔪
  refine ⟨⟨𝔪, h𝔪m⟩, ?_⟩
  ext1
  rw [primeOfMax_asIdeal]
  change (Ideal.comap (algebraMap (R ⧸ I) _) 𝔪).comap _ = _
  have hunder : Ideal.comap (algebraMap (R ⧸ I) ((FractionRing W) ⊗[W] (R ⧸ I))) 𝔪 = P.asIdeal.map (Ideal.Quotient.mk I) :=
    IsLocalization.under_map_of_isPrime_disjoint (Algebra.algebraMapSubmonoid (R ⧸ I) (nonZeroDivisors W)) _ hPbar hdisj'
  rw [hunder, hback]

end GenericH1
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

section CrossingH1
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]

theorem disjoint_iff_const_not_mem (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (P : PrimeSpectrum (UVCrossingModel W (ϖ ^ e))) :
    Disjoint (↑(Algebra.algebraMapSubmonoid (UVCrossingModel W (ϖ ^ e)) (nonZeroDivisors W)) :
      Set (UVCrossingModel W (ϖ ^ e))) ↑P.asIdeal ↔ const (ϖ ^ e) ϖ ∉ P.asIdeal := by
  constructor
  · intro h hmem
    refine Set.disjoint_left.mp h ?_ hmem
    rw [SetLike.mem_coe, ← algebraMap_eq_const]
    exact Algebra.mem_algebraMapSubmonoid_of_mem ⟨ϖ, mem_nonZeroDivisors_of_ne_zero hϖ.ne_zero⟩
  · intro hPϖ
    rw [Set.disjoint_left]
    intro r hr hrP
    obtain ⟨w, hw, rfl⟩ := Submonoid.mem_map.mp hr
    rw [SetLike.mem_coe, algebraMap_eq_const] at hrP
    have hw0 : (w : W) ≠ 0 := nonZeroDivisors.ne_zero hw
    obtain ⟨n, u, hwu⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hw0 hϖ
    have hmem' : const (ϖ ^ e) ϖ ^ n ∈ P.asIdeal := by
      have h1 : const (ϖ ^ e) w = const (ϖ ^ e) (u : W) * const (ϖ ^ e) ϖ ^ n := by
        rw [hwu, ← constHom_apply, ← constHom_apply, ← constHom_apply, map_mul, map_pow]
      rw [h1] at hrP
      have hu : IsUnit (const (ϖ ^ e) (u : W)) := by
        rw [← constHom_apply]; exact (Units.isUnit u).map _
      exact (Ideal.unit_mul_mem_iff_mem _ hu).mp hrP
    rcases Nat.eq_zero_or_pos n with hn | hn
    · rw [hn, pow_zero] at hmem'
      exact P.isPrime.ne_top ((Ideal.eq_top_iff_one _).mpr hmem')
    · exact hPϖ (P.isPrime.mem_of_pow_mem n hmem')

end CrossingH1
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

namespace SlopeLawSol
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"

open AnnulusNF AnnulusStepA

variable {W : Type u} [CommRing W]

@[scoped simp] theorem nfCoeff_negSucc (ab : PowerSeries W × PowerSeries W) (j : ℕ) :
    nfCoeff ab (Int.negSucc j) = PowerSeries.coeff (j + 1) ab.2 := rfl
@[scoped simp] theorem nfCoeff_natCast (ab : PowerSeries W × PowerSeries W) (i : ℕ) :
    nfCoeff ab (i : ℤ) = PowerSeries.coeff i ab.1 := rfl
omit [CommRing W] in
@[scoped simp] theorem nfExponent_negSucc (j : ℕ) : nfExponent (Int.negSucc j) = Finsupp.single 1 (j + 1) := rfl
omit [CommRing W] in
@[scoped simp] theorem nfExponent_natCast (i : ℕ) : nfExponent (i : ℤ) = Finsupp.single 0 i := rfl

theorem coeff_inU_add_inV (a b : PowerSeries W) (d : Fin 2 →₀ ℕ) :
    MvPowerSeries.coeff d (inU a + inV b) =
      (if d 1 = 0 then PowerSeries.coeff (d 0) a else 0) + (if d 0 = 0 then PowerSeries.coeff (d 1) b else 0) := by
  rw [map_add, coeff_inU, coeff_inV]

theorem coeff_nfExponent (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0) (n : ℤ) :
    MvPowerSeries.coeff (nfExponent n) (inU ab.1 + inV ab.2) = nfCoeff ab n := by
  cases n with
  | ofNat i =>
    rw [Int.ofNat_eq_natCast, nfExponent_natCast, nfCoeff_natCast, coeff_inU_add_inV]
    simp only [Finsupp.single_apply, Fin.one_eq_zero_iff, OfNat.ofNat_ne_one, if_false, if_true]
    by_cases hi : i = 0
    · subst hi; simp [hb]
    · simp [hi]
  | negSucc j =>
    rw [nfExponent_negSucc, nfCoeff_negSucc, coeff_inU_add_inV]
    simp [Finsupp.single_apply]

theorem termOrder_natCast (v : W → ℕ∞) (E t : ℕ) (ab : PowerSeries W × PowerSeries W) (i : ℕ) :
    termOrder v E t ab (i : ℤ) = v (PowerSeries.coeff i ab.1) + ((i * t : ℕ) : ℕ∞) := by
  simp [termOrder, annulusWeight]

theorem termOrder_negSucc (v : W → ℕ∞) (E t : ℕ) (ab : PowerSeries W × PowerSeries W) (j : ℕ) :
    termOrder v E t ab (Int.negSucc j) = v (PowerSeries.coeff (j + 1) ab.2) + (((j + 1) * (E - t) : ℕ) : ℕ∞) := by
  simp [termOrder, annulusWeight]

theorem repGaussOrder_normalForm_eq_iInf_termOrder
    (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) :
    repGaussOrder v E t (inU ab.1 + inV ab.2) = ⨅ n : ℤ, termOrder v E t ab n := by
  apply le_antisymm
  · refine le_iInf fun n => ?_
    have := repGaussOrder_le v E t (inU ab.1 + inV ab.2) (nfExponent n)
    rwa [coeff_nfExponent ab hb n] at this
  · rw [le_repGaussOrder_iff]
    intro d
    by_cases h0 : d 0 = 0 <;> by_cases h1 : d 1 = 0
    · have hd : d = nfExponent ((0 : ℕ) : ℤ) := by
        rw [nfExponent_natCast]; ext k; fin_cases k <;> simp [h0, h1]
      rw [hd, coeff_nfExponent ab hb]
      exact iInf_le _ _
    · obtain ⟨j, hj⟩ : ∃ j, d 1 = j + 1 := Nat.exists_eq_succ_of_ne_zero h1
      have hd : d = nfExponent (Int.negSucc j) := by
        rw [nfExponent_negSucc]; ext k; fin_cases k <;> simp [h0, hj]
      rw [hd, coeff_nfExponent ab hb]
      exact iInf_le _ _
    · obtain ⟨i, hi⟩ : ∃ i, d 0 = i + 1 := Nat.exists_eq_succ_of_ne_zero h0
      have hd : d = nfExponent ((i + 1 : ℕ) : ℤ) := by
        rw [nfExponent_natCast]; ext k; fin_cases k <;> simp [h1, hi]
      rw [hd, coeff_nfExponent ab hb]
      exact iInf_le _ _
    · rw [coeff_inU_add_inV, if_neg h1, if_neg h0, add_zero, hv0, top_add]
      exact le_top

theorem mem_dominantIndices_iff (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) (n : ℤ) :
    n ∈ dominantIndices v E t ab ↔ termOrder v E t ab n = ⨅ m : ℤ, termOrder v E t ab m := by
  rw [dominantIndices, Set.mem_setOf_eq, repGaussOrder_normalForm_eq_iInf_termOrder v hv0 E t ab hb]

theorem dominantIndices_nonempty (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) : (dominantIndices v E t ab).Nonempty := by
  obtain ⟨n, hn⟩ := ciInf_mem (fun n : ℤ => termOrder v E t ab n)
  exact ⟨n, (mem_dominantIndices_iff v hv0 E t ab hb n).mpr hn⟩

theorem dominantIndices_bddBelow (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (hte : t < E)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (hfin : (⨅ m : ℤ, termOrder v E t ab m) < ⊤) : BddBelow (dominantIndices v E t ab) := by
  obtain ⟨g, hg⟩ := ENat.ne_top_iff_exists.mp hfin.ne
  refine ⟨-(g : ℤ) - 1, fun n hn => ?_⟩
  rw [mem_dominantIndices_iff v hv0 E t ab hb] at hn
  by_contra hlt
  push Not at hlt
  obtain ⟨j, rfl⟩ : ∃ j : ℕ, n = Int.negSucc j := Int.eq_negSucc_of_lt_zero (by omega)
  have hj : g + 1 ≤ j + 1 := by
    have : (Int.negSucc j : ℤ) = -(j : ℤ) - 1 := by rw [Int.negSucc_eq]; ring
    omega
  have h1 : (((j + 1) * (E - t) : ℕ) : ℕ∞) ≤ termOrder v E t ab (Int.negSucc j) := by
    rw [termOrder_negSucc]; exact le_add_self
  rw [hn, ← hg] at h1
  have : (j + 1) * (E - t) ≤ g := by exact_mod_cast h1
  have het : 1 ≤ E - t := by omega
  nlinarith

theorem dominantIndices_bddAbove (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (ht0 : 0 < t)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (hfin : (⨅ m : ℤ, termOrder v E t ab m) < ⊤) : BddAbove (dominantIndices v E t ab) := by
  obtain ⟨g, hg⟩ := ENat.ne_top_iff_exists.mp hfin.ne
  refine ⟨(g : ℤ), fun n hn => ?_⟩
  rw [mem_dominantIndices_iff v hv0 E t ab hb] at hn
  by_contra hlt
  push Not at hlt
  obtain ⟨i, rfl⟩ : ∃ i : ℕ, n = (i : ℤ) := ⟨n.toNat, (Int.toNat_of_nonneg (by omega)).symm⟩
  have hi : g + 1 ≤ i := by omega
  have h1 : ((i * t : ℕ) : ℕ∞) ≤ termOrder v E t ab i := by rw [termOrder_natCast]; exact le_add_self
  rw [hn, ← hg] at h1
  have : i * t ≤ g := by exact_mod_cast h1
  nlinarith

theorem iInf_termOrder_lt_top (v : W → ℕ∞) (hv : ∀ c, v c = ⊤ → c = 0) (π : W) (E t : ℕ)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (hx : mk π (inU ab.1 + inV ab.2) ≠ 0) : (⨅ n : ℤ, termOrder v E t ab n) < ⊤ := by
  rw [lt_top_iff_ne_top]
  intro htop
  apply hx
  have hall : ∀ n, termOrder v E t ab n = ⊤ := fun n => top_le_iff.mp (htop ▸ iInf_le _ n)
  have hcoef : ∀ n, nfCoeff ab n = 0 := fun n => by
    apply hv
    have := hall n
    rw [termOrder] at this
    exact (WithTop.add_eq_top.mp this).resolve_right (ENat.coe_ne_top _)
  have ha : ab.1 = 0 := by
    ext i; simpa using hcoef (i : ℤ)
  have hb' : ab.2 = 0 := by
    ext j
    cases j with
    | zero => simpa using hb
    | succ j => simpa using hcoef (Int.negSucc j)
  have h0 : inU ab.1 + inV ab.2 = 0 := by
    ext d; rw [coeff_inU_add_inV, ha, hb']; simp
  rw [h0, map_zero]

section Scaled
variable [IsDomain W] [IsDiscreteValuationRing W]

noncomputable abbrev vq (W : Type u) [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] (q : ℕ) : W → ℕ∞ :=
  fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w

theorem vq_zero (q : ℕ) (hq : 1 ≤ q) : vq W q 0 = ⊤ := by
  simp only [vq, AddValuation.map_zero]
  exact WithTop.mul_top (Nat.cast_ne_zero.mpr (by omega))

theorem vq_eq_top (q : ℕ) (c : W) (h : vq W q c = ⊤) : c = 0 := by
  simp only [vq] at h
  rcases WithTop.mul_eq_top_iff.mp h with ⟨-, h2⟩ | ⟨h1, -⟩
  · exact IsDiscreteValuationRing.addVal_eq_top_iff.mp h2
  · exact absurd h1 (ENat.coe_ne_top q)

noncomputable def vqAddVal (W : Type u) [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] (q : ℕ) (hq : 1 ≤ q) :
    AddValuation W ℕ∞ :=
  AddValuation.of (vq W q) (vq_zero q hq) (by simp [vq])
    (fun x y => by
      simp only [vq]
      rw [← mul_min]
      exact mul_le_mul_right (AddValuation.map_add _ x y) _)
    (fun x y => by simp only [vq, AddValuation.map_mul, mul_add])

theorem gaussOrder_scaled_eq_repGaussOrder_normalForm [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e))
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x) (p : ℕ) (hp : p ≤ q * e) :
    gaussOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (ϖ ^ e) (q * e) p x =
      repGaussOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p (inU ab.1 + inV ab.2) := by
  classical
  have hmax : IsLocalRing.maximalIdeal W = Ideal.span {ϖ} :=
    (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ
  haveI : IsAdicComplete (Ideal.span {ϖ}) W := hmax ▸ (inferInstance : IsAdicComplete (IsLocalRing.maximalIdeal W) W)
  set v : AddValuation W ℕ∞ := vqAddVal W q hq with hvdef
  have hv : (v : W → ℕ∞) = fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w := rfl
  rw [← hv]
  have hqe : 1 ≤ q * e := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
  have hπ : (((q * e : ℕ) : ℕ∞)) ≤ v (ϖ ^ e) := by
    change ((q * e : ℕ) : ℕ∞) ≤ (q : ℕ∞) * IsDiscreteValuationRing.addVal W (ϖ ^ e)
    rw [IsDiscreteValuationRing.addVal_pow, IsDiscreteValuationRing.addVal_uniformizer hϖ, nsmul_eq_mul, mul_one,
      Nat.cast_mul]
  subst habx
  refine le_antisymm ?_ (repGaussOrder_le_gaussOrder v (ϖ ^ e) (q * e) p _)
  rw [gaussOrder_le_iff]
  intro F hF
  obtain ⟨H', hH', hmk'⟩ := exists_normalForm_rec ϖ e he F
  have huniq := normalForm_unique ϖ e he (PowerSeries.mk fun i => H' i 0)
    (PowerSeries.mk fun j => if j = 0 then 0 else H' 0 j) ab.1 ab.2 (by simp) hb (by rw [hmk', hF])
  have hle := repGaussOrder_le_normalForm v (ϖ ^ e) (q * e) p hqe hp hπ F hH'
  rw [huniq.1, huniq.2] at hle
  exact hle

theorem gaussOrder_scaled_eq_iInf_termOrder [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e))
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x) (p : ℕ) (hp : p ≤ q * e) :
    gaussOrder (vq W q) (ϖ ^ e) (q * e) p x = ⨅ n : ℤ, termOrder (vq W q) (q * e) p ab n := by
  rw [show vq W q = fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w from rfl,
    gaussOrder_scaled_eq_repGaussOrder_normalForm ϖ hϖ e he q hq x ab hb habx p hp,
    repGaussOrder_normalForm_eq_iInf_termOrder _ (vq_zero q hq) _ p ab hb]

end Scaled
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch"

end SlopeLawSol
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

section H3general
variable {W : Type u} [CommRing W] [IsDomain W]
variable {R : Type u} [CommRing R] [Algebra W R]

end H3general
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

variable [IsAdicComplete (maximalIdeal W) W]

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

section H3primeGeneral
variable {W : Type u} [CommRing W]

end H3primeGeneral
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

variable [IsAdicComplete (maximalIdeal W) W]

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"

section NFmul
variable {W : Type u} [CommRing W]

noncomputable abbrev ij (i j : ℕ) : Fin 2 →₀ ℕ := Finsupp.single 0 i + Finsupp.single 1 j

theorem ij_apply_zero (i j : ℕ) : ij i j 0 = i := by simp [ij]
theorem ij_apply_one (i j : ℕ) : ij i j 1 = j := by simp [ij]

theorem eq_ij (d : Fin 2 →₀ ℕ) : d = ij (d 0) (d 1) := by
  ext k
  fin_cases k <;> simp [ij]

theorem coeff_X_mul_X_mul (G : MvPowerSeries (Fin 2) W) (d : Fin 2 →₀ ℕ) :
    MvPowerSeries.coeff d ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 * G) =
      if 1 ≤ d 0 ∧ 1 ≤ d 1 then MvPowerSeries.coeff (ij (d 0 - 1) (d 1 - 1)) G else 0 := by
  have hXX : (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 =
      MvPowerSeries.monomial (ij 1 1) 1 := by
    rw [MvPowerSeries.X, MvPowerSeries.X, MvPowerSeries.monomial_mul_monomial, one_mul]
  rw [hXX, MvPowerSeries.coeff_monomial_mul]
  have hle : ij 1 1 ≤ d ↔ 1 ≤ d 0 ∧ 1 ≤ d 1 := by
    constructor
    · intro h; exact ⟨by simpa [ij] using h 0, by simpa [ij] using h 1⟩
    · rintro ⟨h0, h1⟩ k; fin_cases k <;> simp [ij, h0, h1]
  by_cases h : 1 ≤ d 0 ∧ 1 ≤ d 1
  · rw [if_pos (hle.2 h), if_pos h, one_mul]
    congr 1
    rw [eq_ij (d - ij 1 1)]
    simp [ij]
  · rw [if_neg (fun h' => h (hle.1 h')), if_neg h]

theorem coeff_X_zero_mul (F : MvPowerSeries (Fin 2) W) (d : Fin 2 →₀ ℕ) :
    MvPowerSeries.coeff d ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * F) =
      if 1 ≤ d 0 then MvPowerSeries.coeff (ij (d 0 - 1) (d 1)) F else 0 := by
  have hX : (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) = MvPowerSeries.monomial (ij 1 0) 1 := by
    rw [MvPowerSeries.X]; congr 1; simp [ij]
  rw [hX, MvPowerSeries.coeff_monomial_mul]
  have hle : ij 1 0 ≤ d ↔ 1 ≤ d 0 := by
    constructor
    · intro h; simpa [ij] using h 0
    · intro h0 k; fin_cases k <;> simp [ij, h0]
  by_cases h : 1 ≤ d 0
  · rw [if_pos (hle.2 h), if_pos h, one_mul]
    congr 1
    rw [eq_ij (d - ij 1 0)]
    simp [ij]
  · rw [if_neg (fun h' => h (hle.1 h')), if_neg h]

theorem coeff_ij_inU_add_inV (a b : PowerSeries W) (i j : ℕ) :
    MvPowerSeries.coeff (ij i j) (inU a + inV b) =
      (if j = 0 then PowerSeries.coeff i a else 0) + (if i = 0 then PowerSeries.coeff j b else 0) := by
  rw [coeff_inU_add_inV, ij_apply_zero, ij_apply_one]

theorem X_zero_mul_normalForm_sub (π : W) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) :
    (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * (inU ab.1 + inV ab.2) -
      (inU (PowerSeries.mk fun i => if i = 0 then π * PowerSeries.coeff 1 ab.2 else PowerSeries.coeff (i - 1) ab.1) +
        inV (PowerSeries.mk fun j => if j = 0 then 0 else π * PowerSeries.coeff (j + 1) ab.2)) =
      inV (PowerSeries.mk fun j => PowerSeries.coeff (j + 1) ab.2) *
        ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 - MvPowerSeries.C π) := by
  have hb0 : PowerSeries.coeff 0 ab.2 = 0 := by rw [PowerSeries.coeff_zero_eq_constantCoeff]; exact hb
  rw [mul_comm (inV _), sub_mul, mul_comm (MvPowerSeries.C π), eq_comm]
  ext d
  rw [map_sub, map_sub, coeff_X_mul_X_mul, MvPowerSeries.coeff_mul_C, coeff_X_zero_mul,
    eq_ij d, coeff_ij_inU_add_inV, coeff_ij_inU_add_inV, coeff_inV, ij_apply_zero, ij_apply_one, ij_apply_zero,
    ij_apply_one]
  simp only [PowerSeries.coeff_mk, coeff_inV, ij_apply_zero, ij_apply_one]
  rcases Nat.lt_trichotomy (d 0) 1 with h0 | h0 | h0
  · have h0' : d 0 = 0 := by omega
    by_cases h1 : d 1 = 0
    · simp [h0', h1, mul_comm]
    · simp [h0', h1, mul_comm]
  · by_cases h1 : d 1 = 0
    · simp [h0, h1, hb0]
    · have : 1 ≤ d 1 := Nat.one_le_iff_ne_zero.mpr h1
      simp [h0, h1, this, Nat.sub_add_cancel this]
  · have h0a : 1 ≤ d 0 := by omega
    have h0b : d 0 ≠ 0 := by omega
    have h0c : d 0 - 1 ≠ 0 := by omega
    by_cases h1 : d 1 = 0
    · simp [h0a, h0b, h0c, h1]
    · have : 1 ≤ d 1 := Nat.one_le_iff_ne_zero.mpr h1
      simp [h0a, h0b, h0c, h1, this]

end NFmul
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

section NFmulV
variable {W : Type u} [CommRing W]

theorem coeff_X_one_mul (F : MvPowerSeries (Fin 2) W) (d : Fin 2 →₀ ℕ) :
    MvPowerSeries.coeff d ((MvPowerSeries.X 1 : MvPowerSeries (Fin 2) W) * F) =
      if 1 ≤ d 1 then MvPowerSeries.coeff (ij (d 0) (d 1 - 1)) F else 0 := by
  have hX : (MvPowerSeries.X 1 : MvPowerSeries (Fin 2) W) = MvPowerSeries.monomial (ij 0 1) 1 := by
    rw [MvPowerSeries.X]; congr 1; simp [ij]
  rw [hX, MvPowerSeries.coeff_monomial_mul]
  have hle : ij 0 1 ≤ d ↔ 1 ≤ d 1 := by
    constructor
    · intro h; simpa [ij] using h 1
    · intro h1 k; fin_cases k <;> simp [ij, h1]
  by_cases h : 1 ≤ d 1
  · rw [if_pos (hle.2 h), if_pos h, one_mul]
    congr 1
    rw [eq_ij (d - ij 0 1)]
    simp [ij]
  · rw [if_neg (fun h' => h (hle.1 h')), if_neg h]

theorem X_one_mul_normalForm_sub (π : W) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) :
    (MvPowerSeries.X 1 : MvPowerSeries (Fin 2) W) * (inU ab.1 + inV ab.2) -
      (inU (PowerSeries.mk fun i => π * PowerSeries.coeff (i + 1) ab.1) +
        inV (PowerSeries.mk fun j => if j = 0 then 0 else if j = 1 then PowerSeries.constantCoeff ab.1
          else PowerSeries.coeff (j - 1) ab.2)) =
      inU (PowerSeries.mk fun i => PowerSeries.coeff (i + 1) ab.1) *
        ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 - MvPowerSeries.C π) := by
  have hb0 : PowerSeries.coeff 0 ab.2 = 0 := by rw [PowerSeries.coeff_zero_eq_constantCoeff]; exact hb
  have ha0 : PowerSeries.constantCoeff ab.1 = PowerSeries.coeff 0 ab.1 := by
    rw [PowerSeries.coeff_zero_eq_constantCoeff]
  rw [mul_comm (inU _), sub_mul, mul_comm (MvPowerSeries.C π), eq_comm]
  ext d
  rw [map_sub, map_sub, coeff_X_mul_X_mul, MvPowerSeries.coeff_mul_C, coeff_X_one_mul,
    eq_ij d, coeff_ij_inU_add_inV, coeff_ij_inU_add_inV, coeff_inU, ij_apply_zero, ij_apply_one, ij_apply_zero,
    ij_apply_one]
  simp only [PowerSeries.coeff_mk, coeff_inU, ij_apply_zero, ij_apply_one]
  rcases Nat.lt_trichotomy (d 1) 1 with h1 | h1 | h1
  · have h1' : d 1 = 0 := by omega
    by_cases h0 : d 0 = 0
    · simp [h0, h1', mul_comm]
    · simp [h0, h1', mul_comm]
  · by_cases h0 : d 0 = 0
    · simp [h0, h1, hb, hb0]
    · have : 1 ≤ d 0 := Nat.one_le_iff_ne_zero.mpr h0
      simp [h0, h1, this, Nat.sub_add_cancel this]
  · have h1a : 1 ≤ d 1 := by omega
    have h1b : d 1 ≠ 0 := by omega
    have h1c : d 1 - 1 ≠ 0 := by omega
    have h1d : d 1 ≠ 1 := by omega
    by_cases h0 : d 0 = 0
    · simp [h1a, h1b, h1c, h1d, h0]
    · have : 1 ≤ d 0 := Nat.one_le_iff_ne_zero.mpr h0
      simp [h1a, h1b, h1c, h1d, h0, this]

end NFmulV
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

theorem addVal_uniformizer_pow_mul (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (c : W) :
    addv (ϖ ^ e * c) = (e : ℕ∞) + addv c := by
  rw [IsDiscreteValuationRing.addVal_mul, IsDiscreteValuationRing.addVal_pow,
    IsDiscreteValuationRing.addVal_uniformizer hϖ]
  simp

theorem termOrder_U_mul_shift (ϖ : W) (hϖ : Irreducible ϖ) (e t : ℕ) (ht : t ≤ e)
    (ab : PowerSeries W × PowerSeries W) (n : ℤ) :
    termOrder addv e t
        (PowerSeries.mk fun i => if i = 0 then ϖ ^ e * PowerSeries.coeff 1 ab.2 else PowerSeries.coeff (i - 1) ab.1,
          PowerSeries.mk fun j => if j = 0 then 0 else ϖ ^ e * PowerSeries.coeff (j + 1) ab.2) n =
      termOrder addv e t ab (n - 1) + (t : ℕ∞) := by
  rcases n with (_ | i) | j
  ·
    have h : ((0 : ℕ) : ℤ) - 1 = Int.negSucc 0 := by decide
    rw [Int.ofNat_eq_natCast, termOrder_natCast, h, termOrder_negSucc]
    simp only [PowerSeries.coeff_mk, if_true, zero_mul, Nat.cast_zero, add_zero, zero_add, one_mul]
    rw [addVal_uniformizer_pow_mul ϖ hϖ, add_comm (e : ℕ∞), add_assoc, ← Nat.cast_add, Nat.sub_add_cancel ht]
  ·
    have h : ((i + 1 : ℕ) : ℤ) - 1 = (i : ℕ) := by push_cast; ring
    rw [Int.ofNat_eq_natCast, termOrder_natCast, h, termOrder_natCast]
    simp only [PowerSeries.coeff_mk, Nat.add_one_ne_zero, if_false, Nat.add_sub_cancel]
    rw [add_assoc, ← Nat.cast_add, Nat.succ_mul]
  ·
    have h : Int.negSucc j - 1 = Int.negSucc (j + 1) := by rfl
    rw [h, termOrder_negSucc, termOrder_negSucc]
    simp only [PowerSeries.coeff_mk, Nat.add_one_ne_zero, if_false]
    have key : (e : ℕ∞) + (((j + 1) * (e - t) : ℕ) : ℕ∞) = (((j + 1 + 1) * (e - t) : ℕ) : ℕ∞) + (t : ℕ∞) := by
      rw [← Nat.cast_add, ← Nat.cast_add]
      congr 1
      obtain ⟨s, rfl⟩ : ∃ s, e = t + s := ⟨e - t, by omega⟩
      rw [Nat.add_sub_cancel_left]
      ring
    rw [addVal_uniformizer_pow_mul ϖ hϖ, add_comm (e : ℕ∞), add_assoc, key, ← add_assoc]

theorem termOrder_V_mul_shift (ϖ : W) (hϖ : Irreducible ϖ) (e t : ℕ) (ht : t ≤ e)
    (ab : PowerSeries W × PowerSeries W) (n : ℤ) :
    termOrder addv e t
        (PowerSeries.mk fun i => ϖ ^ e * PowerSeries.coeff (i + 1) ab.1,
          PowerSeries.mk fun j => if j = 0 then 0 else if j = 1 then PowerSeries.constantCoeff ab.1
            else PowerSeries.coeff (j - 1) ab.2) n =
      termOrder addv e t ab (n + 1) + ((e - t : ℕ) : ℕ∞) := by
  rcases n with i | (_ | k)
  ·
    have h : ((i : ℕ) : ℤ) + 1 = ((i + 1 : ℕ) : ℤ) := by push_cast; ring
    rw [Int.ofNat_eq_natCast, h, termOrder_natCast, termOrder_natCast]
    simp only [PowerSeries.coeff_mk]
    have key : (e : ℕ∞) + ((i * t : ℕ) : ℕ∞) = (((i + 1) * t : ℕ) : ℕ∞) + ((e - t : ℕ) : ℕ∞) := by
      rw [← Nat.cast_add, ← Nat.cast_add]
      congr 1
      obtain ⟨s, rfl⟩ : ∃ s, e = t + s := ⟨e - t, by omega⟩
      rw [Nat.add_sub_cancel_left]
      ring
    rw [addVal_uniformizer_pow_mul ϖ hϖ, add_comm (e : ℕ∞), add_assoc, key, ← add_assoc]
  ·
    have h : Int.negSucc 0 + 1 = ((0 : ℕ) : ℤ) := by decide
    rw [h, termOrder_negSucc, termOrder_natCast]
    simp [PowerSeries.coeff_mk, PowerSeries.coeff_zero_eq_constantCoeff]
  ·
    have h : Int.negSucc (k + 1) + 1 = Int.negSucc k := by rfl
    rw [h, termOrder_negSucc, termOrder_negSucc]
    simp only [PowerSeries.coeff_mk, Nat.add_one_ne_zero, if_false, Nat.add_sub_cancel,
      show k + 1 + 1 ≠ 1 by omega]
    conv_rhs => rw [add_assoc, ← Nat.cast_add]
    congr 3
    ring

theorem enat_map_iInf_eq_of_monotone' {ι : Type*} [Nonempty ι] (g : ℕ∞ → ℕ∞) (hg : Monotone g) (f : ι → ℕ∞) :
    g (⨅ i, f i) = ⨅ i, g (f i) := by
  apply le_antisymm
  · exact le_iInf fun i => hg (iInf_le f i)
  · obtain ⟨i, hi⟩ := ciInf_mem f
    rw [← hi]
    exact iInf_le (fun i => g (f i)) i

theorem exists_normalForm_U_mul' (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) :
    ∃ ab' : PowerSeries W × PowerSeries W, PowerSeries.constantCoeff ab'.2 = 0 ∧
      mk (ϖ ^ e) (inU ab'.1 + inV ab'.2) = U (ϖ ^ e) * mk (ϖ ^ e) (inU ab.1 + inV ab.2) ∧
      ∀ t, t ≤ e → ∀ n, termOrder addv e t ab' n = termOrder addv e t ab (n - 1) + (t : ℕ∞) := by
  refine ⟨(PowerSeries.mk fun i => if i = 0 then ϖ ^ e * PowerSeries.coeff 1 ab.2 else PowerSeries.coeff (i - 1) ab.1,
    PowerSeries.mk fun j => if j = 0 then 0 else ϖ ^ e * PowerSeries.coeff (j + 1) ab.2), ?_, ?_,
    fun t ht n => termOrder_U_mul_shift ϖ hϖ e t ht ab n⟩
  · simp [PowerSeries.constantCoeff_mk]
  · show Ideal.Quotient.mk _ _ = Ideal.Quotient.mk _ (MvPowerSeries.X 0) * Ideal.Quotient.mk _ _
    rw [← map_mul, eq_comm, Ideal.Quotient.eq, Ideal.mem_span_singleton']
    exact ⟨_, (X_zero_mul_normalForm_sub (ϖ ^ e) ab hb).symm⟩

theorem exists_normalForm_V_mul' (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) :
    ∃ ab' : PowerSeries W × PowerSeries W, PowerSeries.constantCoeff ab'.2 = 0 ∧
      mk (ϖ ^ e) (inU ab'.1 + inV ab'.2) = V (ϖ ^ e) * mk (ϖ ^ e) (inU ab.1 + inV ab.2) ∧
      ∀ t, t ≤ e → ∀ n, termOrder addv e t ab' n = termOrder addv e t ab (n + 1) + ((e - t : ℕ) : ℕ∞) := by
  refine ⟨(PowerSeries.mk fun i => ϖ ^ e * PowerSeries.coeff (i + 1) ab.1,
    PowerSeries.mk fun j => if j = 0 then 0 else if j = 1 then PowerSeries.constantCoeff ab.1
      else PowerSeries.coeff (j - 1) ab.2), ?_, ?_, fun t ht n => termOrder_V_mul_shift ϖ hϖ e t ht ab n⟩
  · simp [PowerSeries.constantCoeff_mk]
  · show Ideal.Quotient.mk _ _ = Ideal.Quotient.mk _ (MvPowerSeries.X 1) * Ideal.Quotient.mk _ _
    rw [← map_mul, eq_comm, Ideal.Quotient.eq, Ideal.mem_span_singleton']
    exact ⟨_, (X_one_mul_normalForm_sub (ϖ ^ e) ab hb).symm⟩

private theorem _root_.P1Arch.exists_normalForm_U_pow_mul (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) (A : ℕ) :
    ∃ ab' : PowerSeries W × PowerSeries W, PowerSeries.constantCoeff ab'.2 = 0 ∧
      mk (ϖ ^ e) (inU ab'.1 + inV ab'.2) = U (ϖ ^ e) ^ A * mk (ϖ ^ e) (inU ab.1 + inV ab.2) ∧
      ∀ t, t ≤ e → ∀ n, termOrder addv e t ab' n = termOrder addv e t ab (n - A) + ((A * t : ℕ) : ℕ∞) := by
  induction A with
  | zero => exact ⟨ab, hb, by simp, fun t ht n => by simp⟩
  | succ A ih =>
    obtain ⟨ab₁, hb₁, h₁, hT₁⟩ := ih
    obtain ⟨ab₂, hb₂, h₂, hT₂⟩ := exists_normalForm_U_mul' ϖ hϖ e ab₁ hb₁
    refine ⟨ab₂, hb₂, ?_, fun t ht n => ?_⟩
    · rw [h₂, h₁, ← mul_assoc, pow_succ, mul_comm (U (ϖ ^ e) ^ A)]
    · rw [hT₂ t ht n, hT₁ t ht (n - 1), add_assoc, ← Nat.cast_add]
      have hi : n - 1 - (A : ℤ) = n - ((A + 1 : ℕ) : ℤ) := by push_cast; ring
      have hc : A * t + t = (A + 1) * t := by ring
      rw [hi, hc]

p2m_export "P1Arch" "exists_normalForm_U_pow_mul"
private theorem _root_.P1Arch.exists_normalForm_V_pow_mul (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) (B : ℕ) :
    ∃ ab' : PowerSeries W × PowerSeries W, PowerSeries.constantCoeff ab'.2 = 0 ∧
      mk (ϖ ^ e) (inU ab'.1 + inV ab'.2) = V (ϖ ^ e) ^ B * mk (ϖ ^ e) (inU ab.1 + inV ab.2) ∧
      ∀ t, t ≤ e → ∀ n, termOrder addv e t ab' n = termOrder addv e t ab (n + B) + ((B * (e - t) : ℕ) : ℕ∞) := by
  induction B with
  | zero => exact ⟨ab, hb, by simp, fun t ht n => by simp⟩
  | succ B ih =>
    obtain ⟨ab₁, hb₁, h₁, hT₁⟩ := ih
    obtain ⟨ab₂, hb₂, h₂, hT₂⟩ := exists_normalForm_V_mul' ϖ hϖ e ab₁ hb₁
    refine ⟨ab₂, hb₂, ?_, fun t ht n => ?_⟩
    · rw [h₂, h₁, ← mul_assoc, pow_succ, mul_comm (V (ϖ ^ e) ^ B)]
    · rw [hT₂ t ht n, hT₁ t ht (n + 1), add_assoc, ← Nat.cast_add]
      have hi : n + 1 + (B : ℤ) = n + ((B + 1 : ℕ) : ℤ) := by push_cast; ring
      have hc : B * (e - t) + (e - t) = (B + 1) * (e - t) := by ring
      rw [hi, hc]

p2m_export "P1Arch" "exists_normalForm_V_pow_mul"
variable [IsAdicComplete (maximalIdeal W) W]

theorem exists_monomial_mul_eq_const_pow_mul_good (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (hδ : (e : ℤ) ∣ ((gaussOrder addv (ϖ ^ e) e e x).toNat : ℤ) - (gaussOrder addv (ϖ ^ e) e 0 x).toNat) :
    ∃ (A B c : ℕ) (ab' : PowerSeries W × PowerSeries W),
      PowerSeries.constantCoeff ab'.2 = 0 ∧
      U (ϖ ^ e) ^ A * V (ϖ ^ e) ^ B * x = const (ϖ ^ e) ϖ ^ c * mk (ϖ ^ e) (inU ab'.1 + inV ab'.2) ∧
      (∃ i, IsUnit (PowerSeries.coeff i ab'.1)) ∧
      (IsUnit (PowerSeries.constantCoeff ab'.1) ∨ ∃ j, 1 ≤ j ∧ IsUnit (PowerSeries.coeff j ab'.2)) ∧
      ∀ t, t ≤ e → dominantIndices addv e t ab' = (· + ((A : ℤ) - B)) '' dominantIndices addv e t ab := by
  classical
  have hv0 : addv 0 = ⊤ := (IsDiscreteValuationRing.addVal W).map_zero
  have hvtop : ∀ c, addv c = ⊤ → c = 0 := fun c hc => IsDiscreteValuationRing.addVal_eq_top_iff.mp hc

  have hvq : SlopeLawSol.vq W 1 = addv := by funext w; simp [SlopeLawSol.vq]
  have hG : ∀ p, p ≤ e → gaussOrder addv (ϖ ^ e) e p x = ⨅ n : ℤ, termOrder addv e p ab n := by
    intro p hp
    have h := SlopeLawSol.gaussOrder_scaled_eq_iInf_termOrder ϖ hϖ e he 1 le_rfl x ab hb habx p (by simpa using hp)
    rw [hvq, one_mul] at h
    exact h
  have hx' : mk (ϖ ^ e) (inU ab.1 + inV ab.2) ≠ 0 := by rw [habx]; exact hx
  obtain ⟨g0, hg0⟩ := ENat.ne_top_iff_exists.mp (iInf_termOrder_lt_top addv hvtop (ϖ ^ e) e 0 ab hb hx').ne
  obtain ⟨ge, hge⟩ := ENat.ne_top_iff_exists.mp (iInf_termOrder_lt_top addv hvtop (ϖ ^ e) e e ab hb hx').ne
  rw [hG e le_rfl, hG 0 (Nat.zero_le e), ← hg0, ← hge] at hδ
  simp only [ENat.toNat_coe] at hδ
  obtain ⟨D, hD⟩ := hδ

  obtain ⟨A, hA⟩ : ∃ A : ℕ, A = (-D).toNat := ⟨_, rfl⟩
  obtain ⟨B, hB⟩ : ∃ B : ℕ, B = D.toNat := ⟨_, rfl⟩
  have hAB : (B : ℤ) - A = D := by rw [hA, hB]; exact Int.toNat_sub_toNat_neg D
  have hbal : g0 + B * e = ge + A * e := by
    have : (g0 : ℤ) + B * e = ge + A * e := by linear_combination -hD + (e : ℤ) * hAB
    exact_mod_cast this
  obtain ⟨c, hc⟩ : ∃ c : ℕ, c = g0 + B * e := ⟨_, rfl⟩

  obtain ⟨ab₁, hb₁, h₁, hT₁⟩ := exists_normalForm_V_pow_mul ϖ hϖ e ab hb B
  obtain ⟨ab₂, hb₂, h₂, hT₂⟩ := exists_normalForm_U_pow_mul ϖ hϖ e ab₁ hb₁ A
  have hT : ∀ t, t ≤ e → ∀ n, termOrder addv e t ab₂ n =
      termOrder addv e t ab (n + ((B : ℤ) - A)) + ((A * t + B * (e - t) : ℕ) : ℕ∞) := by
    intro t ht n
    rw [hT₂ t ht n, hT₁ t ht (n - A), add_assoc, ← Nat.cast_add, add_comm (B * (e - t))]
    congr 2
    ring
  have hinf : ∀ t, t ≤ e → (⨅ n : ℤ, termOrder addv e t ab₂ n) =
      (⨅ m : ℤ, termOrder addv e t ab m) + ((A * t + B * (e - t) : ℕ) : ℕ∞) := by
    intro t ht
    simp_rw [hT t ht]
    rw [enat_map_iInf_eq_of_monotone' (· + ((A * t + B * (e - t) : ℕ) : ℕ∞)) (monotone_id.add_const _)]
    exact (Equiv.addRight ((B : ℤ) - A)).iInf_comp
      (g := fun m => termOrder addv e t ab m + ((A * t + B * (e - t) : ℕ) : ℕ∞))
  have hc0 : (⨅ n : ℤ, termOrder addv e 0 ab₂ n) = (c : ℕ∞) := by
    rw [hinf 0 (Nat.zero_le _), ← hg0, hc]
    push_cast
    simp
  have hce : (⨅ n : ℤ, termOrder addv e e ab₂ n) = (c : ℕ∞) := by
    rw [hinf e le_rfl, ← hge, hc, hbal]
    push_cast
    simp

  have ha₂ : ∀ i, (c : ℕ∞) ≤ addv (PowerSeries.coeff i ab₂.1) := by
    intro i
    have h := iInf_le (fun n : ℤ => termOrder addv e 0 ab₂ n) (i : ℤ)
    rw [hc0] at h
    simpa [termOrder_natCast] using h
  have hb₂' : ∀ j, (c : ℕ∞) ≤ addv (PowerSeries.coeff (j + 1) ab₂.2) := by
    intro j
    have h := iInf_le (fun n : ℤ => termOrder addv e e ab₂ n) (Int.negSucc j)
    rw [hce] at h
    simpa [termOrder_negSucc] using h
  have hdvd : ∀ w, (c : ℕ∞) ≤ addv w → ϖ ^ c ∣ w := by
    intro w hw
    rw [← IsDiscreteValuationRing.addVal_le_iff_dvd, IsDiscreteValuationRing.addVal_pow,
      IsDiscreteValuationRing.addVal_uniformizer hϖ]
    simpa using hw
  choose qa hqa using fun i => hdvd _ (ha₂ i)
  choose qb hqb using fun j => hdvd _ (hb₂' j)
  have hb₂0 : PowerSeries.coeff 0 ab₂.2 = 0 := by rw [PowerSeries.coeff_zero_eq_constantCoeff]; exact hb₂
  let a' : PowerSeries W := PowerSeries.mk qa
  let b' : PowerSeries W := PowerSeries.mk fun j => match j with | 0 => 0 | k + 1 => qb k
  have hb' : PowerSeries.constantCoeff b' = 0 := by
    show PowerSeries.constantCoeff (PowerSeries.mk _) = 0
    rw [PowerSeries.constantCoeff_mk]
  have ha'c : ∀ i, PowerSeries.coeff i a' = qa i := fun i => PowerSeries.coeff_mk _ _
  have hb'c : ∀ k, PowerSeries.coeff (k + 1) b' = qb k := fun k => PowerSeries.coeff_mk _ _
  have hb'0 : PowerSeries.coeff 0 b' = 0 := PowerSeries.coeff_mk _ _

  have hrep : inU ab₂.1 + inV ab₂.2 = MvPowerSeries.C (ϖ ^ c) * (inU a' + inV b') := by
    ext d
    rw [MvPowerSeries.coeff_C_mul, coeff_inU_add_inV, coeff_inU_add_inV]
    by_cases h1 : d 1 = 0 <;> by_cases h0 : d 0 = 0
    · rw [if_pos h1, if_pos h0, if_pos h1, if_pos h0, h0, h1, hqa, hb₂0, ha'c, hb'0]; ring
    · rw [if_pos h1, if_neg h0, if_pos h1, if_neg h0, hqa, ha'c]; ring
    · obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h1
      rw [if_neg h1, if_pos h0, if_neg h1, if_pos h0, hk, hqb, hb'c]; ring
    · rw [if_neg h1, if_neg h0, if_neg h1, if_neg h0]; ring
  have hx₂ : mk (ϖ ^ e) (inU ab₂.1 + inV ab₂.2) = const (ϖ ^ e) ϖ ^ c * mk (ϖ ^ e) (inU a' + inV b') := by
    rw [hrep, map_mul]
    congr 1
    show constHom (ϖ ^ e) (ϖ ^ c) = constHom (ϖ ^ e) ϖ ^ c
    exact map_pow _ _ _

  have hT' : ∀ t n, termOrder addv e t (a', b') n + (c : ℕ∞) = termOrder addv e t ab₂ n := by
    intro t n
    rcases n with i | j
    · rw [Int.ofNat_eq_natCast, termOrder_natCast, termOrder_natCast, hqa i]
      dsimp only
      rw [ha'c i, addVal_uniformizer_pow_mul ϖ hϖ]
      ring
    · rw [termOrder_negSucc, termOrder_negSucc, hqb j]
      dsimp only
      rw [hb'c j, addVal_uniformizer_pow_mul ϖ hϖ]
      ring
  have hinf' : ∀ t, (⨅ n : ℤ, termOrder addv e t (a', b') n) + (c : ℕ∞) = ⨅ n : ℤ, termOrder addv e t ab₂ n := by
    intro t
    rw [enat_map_iInf_eq_of_monotone' (· + (c : ℕ∞)) (monotone_id.add_const _)]
    exact iInf_congr (hT' t)
  have hinjc := ENat.add_left_injective_of_ne_top (n := (c : ℕ∞)) (ENat.coe_ne_top c)
  have hzero : ∀ t, (⨅ n : ℤ, termOrder addv e t ab₂ n) = (c : ℕ∞) → (⨅ n : ℤ, termOrder addv e t (a', b') n) = 0 := by
    intro t ht
    apply hinjc
    change (⨅ n : ℤ, termOrder addv e t (a', b') n) + (c : ℕ∞) = 0 + (c : ℕ∞)
    rw [hinf' t, ht, zero_add]
  refine ⟨A, B, c, (a', b'), hb', ?_, ?_, ?_, ?_⟩
  ·
    rw [← hx₂, h₂, h₁, habx, mul_assoc]
  ·
    obtain ⟨n, hn⟩ := ciInf_mem (fun n : ℤ => termOrder addv e 0 (a', b') n)
    rw [hzero 0 hc0] at hn
    beta_reduce at hn
    rcases n with i | j
    · refine ⟨i, IsDiscreteValuationRing.addVal_eq_zero_iff.mp ?_⟩
      rw [Int.ofNat_eq_natCast, termOrder_natCast] at hn
      simpa using hn
    · exfalso
      rw [termOrder_negSucc] at hn
      have h1 : (((j + 1) * (e - 0) : ℕ) : ℕ∞) = 0 := le_antisymm (hn ▸ le_add_self) bot_le
      have h2 : (j + 1) * (e - 0) = 0 := by exact_mod_cast h1
      rw [Nat.sub_zero] at h2
      exact absurd h2 (Nat.mul_ne_zero (by omega) (by omega))
  ·
    obtain ⟨n, hn⟩ := ciInf_mem (fun n : ℤ => termOrder addv e e (a', b') n)
    rw [hzero e hce] at hn
    beta_reduce at hn
    rcases n with i | j
    · left
      rw [Int.ofNat_eq_natCast, termOrder_natCast] at hn
      have h1 : ((i * e : ℕ) : ℕ∞) = 0 := le_antisymm (hn ▸ le_add_self) bot_le
      have h2 : i * e = 0 := by exact_mod_cast h1
      have hi : i = 0 := by
        rcases Nat.mul_eq_zero.mp h2 with h | h
        · exact h
        · omega
      subst hi
      have h3 : addv (PowerSeries.coeff 0 (a', b').1) = 0 := le_antisymm (hn ▸ le_self_add) bot_le
      rw [PowerSeries.coeff_zero_eq_constantCoeff] at h3
      exact IsDiscreteValuationRing.addVal_eq_zero_iff.mp h3
    · right
      refine ⟨j + 1, by omega, IsDiscreteValuationRing.addVal_eq_zero_iff.mp ?_⟩
      rw [termOrder_negSucc] at hn
      simpa using hn
  ·
    intro t ht
    have hinjK := ENat.add_left_injective_of_ne_top (n := ((A * t + B * (e - t) : ℕ) : ℕ∞)) (ENat.coe_ne_top _)
    ext n
    rw [mem_dominantIndices_iff _ hv0 e t (a', b') hb', Set.mem_image]
    constructor
    · intro h
      refine ⟨n + ((B : ℤ) - A), (mem_dominantIndices_iff _ hv0 e t ab hb _).mpr (hinjK ?_), by ring⟩
      change termOrder addv e t ab (n + ((B : ℤ) - A)) + _ = (⨅ m : ℤ, termOrder addv e t ab m) + _
      rw [← hT t ht n, ← hinf t ht, ← hT' t n, h, hinf' t]
    · rintro ⟨m, hm, rfl⟩
      have hm' := (mem_dominantIndices_iff _ hv0 e t ab hb m).mp hm
      apply hinjc
      change termOrder addv e t (a', b') (m + ((A : ℤ) - B)) + (c : ℕ∞) = (⨅ n : ℤ, termOrder addv e t (a', b') n) + (c : ℕ∞)
      rw [hT' t, hinf' t, hT t ht, hinf t ht]
      have hidx : m + ((A : ℤ) - B) + ((B : ℤ) - A) = m := by ring
      rw [hidx, hm']

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace P1Arch
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.AnnulusNF"
open scoped TensorProduct

section Asm
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

variable [IsAdicComplete (maximalIdeal W) W]

omit [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W] in
theorem inU_X_eq : inU (PowerSeries.X : PowerSeries W) = (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) := by
  ext d
  rw [coeff_inU, PowerSeries.coeff_X, MvPowerSeries.coeff_X]
  by_cases h1 : d 1 = 0
  · rw [if_pos h1]
    by_cases h0 : d 0 = 1
    · rw [if_pos h0, if_pos]; ext k; fin_cases k <;> simp [h0, h1]
    · rw [if_neg h0, if_neg]; intro h; exact h0 (by rw [h]; simp)
  · rw [if_neg h1, if_neg]; intro h; exact h1 (by rw [h]; simp)

omit [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W] in
theorem inV_X_eq : inV (PowerSeries.X : PowerSeries W) = (MvPowerSeries.X 1 : MvPowerSeries (Fin 2) W) := by
  ext d
  rw [coeff_inV, PowerSeries.coeff_X, MvPowerSeries.coeff_X]
  by_cases h0 : d 0 = 0
  · rw [if_pos h0]
    by_cases h1 : d 1 = 1
    · rw [if_pos h1, if_pos]; ext k; fin_cases k <;> simp [h0, h1]
    · rw [if_neg h1, if_neg]; intro h; exact h1 (by rw [h]; simp)
  · rw [if_neg h0, if_neg]; intro h; exact h0 (by rw [h]; simp)

omit [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W] in
theorem inU_C_eq (w : W) : inU (PowerSeries.C w) = (MvPowerSeries.C w : MvPowerSeries (Fin 2) W) := by
  ext d
  rw [coeff_inU, PowerSeries.coeff_C, MvPowerSeries.coeff_C]
  by_cases h1 : d 1 = 0
  · rw [if_pos h1]
    by_cases h0 : d 0 = 0
    · rw [if_pos h0, if_pos]; ext k; fin_cases k <;> simp [h0, h1]
    · rw [if_neg h0, if_neg]; intro h; exact h0 (by rw [h]; simp)
  · rw [if_neg h1, if_neg]; intro h; exact h1 (by rw [h]; simp)

omit [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W] in
theorem inU_zero : inU (0 : PowerSeries W) = 0 := by ext d; simp [coeff_inU]
omit [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W] in
theorem inV_zero : inV (0 : PowerSeries W) = 0 := by ext d; simp [coeff_inV]

theorem U_ne_zero_V_ne_zero_const_ne_zero (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) :
    U (ϖ ^ e) ≠ 0 ∧ V (ϖ ^ e) ≠ 0 ∧ const (ϖ ^ e) ϖ ≠ 0 := by
  have hmax : maximalIdeal W = Ideal.span {ϖ} := (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ
  haveI : IsAdicComplete (Ideal.span {ϖ}) W := hmax ▸ (inferInstance : IsAdicComplete (maximalIdeal W) W)
  have h0 : mk (ϖ ^ e) (inU 0 + inV 0) = (0 : UVCrossingModel W (ϖ ^ e)) := by rw [inU_zero, inV_zero, add_zero, map_zero]
  have hX0 : (PowerSeries.X : PowerSeries W) ≠ 0 := PowerSeries.X_ne_zero
  refine ⟨?_, ?_, ?_⟩
  · intro h
    have h' : mk (ϖ ^ e) (inU PowerSeries.X + inV 0) = mk (ϖ ^ e) (inU 0 + inV 0) := by
      rw [h0, inU_X_eq, inV_zero, add_zero]; exact h
    exact hX0 (normalForm_unique ϖ e he _ _ _ _ (map_zero _) (map_zero _) h').1
  · intro h
    have h' : mk (ϖ ^ e) (inU 0 + inV PowerSeries.X) = mk (ϖ ^ e) (inU 0 + inV 0) := by
      rw [h0, inV_X_eq, inU_zero, zero_add]; exact h
    exact hX0 (normalForm_unique ϖ e he _ _ _ _ PowerSeries.constantCoeff_X (map_zero _) h').2
  · intro h
    have h' : mk (ϖ ^ e) (inU (PowerSeries.C ϖ) + inV 0) = mk (ϖ ^ e) (inU 0 + inV 0) := by
      rw [h0, inU_C_eq, inV_zero, add_zero]; exact h
    have := (normalForm_unique ϖ e he _ _ _ _ (map_zero _) (map_zero _) h').1
    exact hϖ.ne_zero (by simpa using congrArg PowerSeries.constantCoeff this)

theorem gaussOrder_pow_eq (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (t : ℕ) (ht : t ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (k : ℕ) (hk : 1 ≤ k) :
    gaussOrder addv (ϖ ^ e) e t (x ^ k) = k • gaussOrder addv (ϖ ^ e) e t x := by
  induction k, hk using Nat.le_induction with
  | base => rw [pow_one, one_smul]
  | succ k hk ih => rw [pow_succ, gaussOrder_mul ϖ hϖ e t he ht, ih, succ_nsmul]

end Asm
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"
end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete UVCrossingModel.range_chartHom_eq_fixedSubring UVCrossingModel.exists_mem_fixedSubring_eq_add_mul_U UVCrossingModel.chartHom_C UVCrossingModel.isNoetherianRing UVCrossingModel.free_finite_finrank_quotient_span_of_isUnit_coeff UVCrossingModel.sInf_dominantIndices_mul_and_sSup_dominantIndices_mul"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V const constHom constHom_apply mk_surjective crossingSwap crossingSwap_mk S D fixedSubring mem_fixedSubring_iff inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop chartHom isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete range_chartHom_eq_fixedSubring exists_mem_fixedSubring_eq_add_mul_U chartHom_C isNoetherianRing free_finite_finrank_quotient_span_of_isUnit_coeff gaussOrder_mul gaussOrder_mul_scale exists_forall_factorial_dvd_sInf_dominantIndices_mem_succ gaussOrder_succ_sub_eq_sInf_dominantIndices gaussOrder_sub_pred_eq_sSup_dominantIndices sInf_dominantIndices_mul_and_sSup_dominantIndices_mul setOf_horizontal_mem_finite exists_sInf_sSup_dominantIndices_charpoly_eq_add"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale"

section DominantIndicesScale
variable {W : Type u} [CommRing W]

theorem enat_map_iInf_eq_of_monotone {ι : Type*} [Nonempty ι] (g : ℕ∞ → ℕ∞) (hg : Monotone g) (f : ι → ℕ∞) :
    g (⨅ i, f i) = ⨅ i, g (f i) := by
  apply le_antisymm
  · exact le_iInf fun i => hg (iInf_le f i)
  · obtain ⟨i, hi⟩ := ciInf_mem f
    rw [← hi]
    exact iInf_le (fun i => g (f i)) i

theorem enat_natCast_mul_left_cancel (q : ℕ) (hq : 1 ≤ q) {a b : ℕ∞} (h : (q : ℕ∞) * a = (q : ℕ∞) * b) :
    a = b := by
  have hq0 : (q : ℕ∞) ≠ 0 := by exact_mod_cast (show q ≠ 0 by omega)
  induction a using ENat.recTopCoe with
  | top =>
    induction b using ENat.recTopCoe with
    | top => rfl
    | coe b =>
      exfalso
      rw [ENat.mul_top hq0, ← Nat.cast_mul] at h
      exact ENat.coe_ne_top _ h.symm
  | coe a =>
    induction b using ENat.recTopCoe with
    | top =>
      exfalso
      rw [ENat.mul_top hq0, ← Nat.cast_mul] at h
      exact ENat.coe_ne_top _ h
    | coe b =>
      rw [← Nat.cast_mul, ← Nat.cast_mul] at h
      have h' : q * a = q * b := by exact_mod_cast h
      exact_mod_cast Nat.eq_of_mul_eq_mul_left (by omega) h'

theorem annulusWeight_scale (q E t : ℕ) (d : Fin 2 →₀ ℕ) :
    annulusWeight (q * E) (q * t) d = q * annulusWeight E t d := by
  simp only [annulusWeight, ← mul_tsub]; ring

theorem repGaussOrder_scale (v : W → ℕ∞) (E t q : ℕ) (F : MvPowerSeries (Fin 2) W) :
    repGaussOrder (fun w => (q : ℕ∞) * v w) (q * E) (q * t) F = (q : ℕ∞) * repGaussOrder v E t F := by
  simp only [repGaussOrder, annulusWeight_scale, Nat.cast_mul, ← mul_add]
  exact (enat_map_iInf_eq_of_monotone (fun x => (q : ℕ∞) * x) (fun a b h => mul_le_mul_right h _) _).symm

theorem termOrder_scale (v : W → ℕ∞) (E t q : ℕ) (ab : PowerSeries W × PowerSeries W) (n : ℤ) :
    termOrder (fun w => (q : ℕ∞) * v w) (q * E) (q * t) ab n = (q : ℕ∞) * termOrder v E t ab n := by
  simp only [termOrder, annulusWeight_scale, Nat.cast_mul, mul_add]

theorem dominantIndices_scale (v : W → ℕ∞) (E t q : ℕ) (hq : 1 ≤ q) (ab : PowerSeries W × PowerSeries W) :
    dominantIndices (fun w => (q : ℕ∞) * v w) (q * E) (q * t) ab = dominantIndices v E t ab := by
  ext n
  simp only [dominantIndices, Set.mem_setOf_eq, termOrder_scale, repGaussOrder_scale]
  exact ⟨enat_natCast_mul_left_cancel q hq, fun h => by rw [h]⟩

end DominantIndicesScale
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace P1Arch
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"
section Scaled
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]
local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)
variable [IsAdicComplete (maximalIdeal W) W]

end Scaled
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"
end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace P1Win
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"

section GaussPow
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]

theorem gaussOrder_scale_pow (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e)) (p : ℕ) (hp : p ≤ q * e) (k : ℕ) (hk : 1 ≤ k) :
    gaussOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (ϖ ^ e) (q * e) p (x ^ k) =
      k • gaussOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (ϖ ^ e) (q * e) p x := by
  induction k, hk using Nat.le_induction with
  | base => rw [pow_one, one_smul]
  | succ k hk ih => rw [pow_succ, gaussOrder_mul_scale ϖ hϖ e he q hq _ _ p hp, ih, succ_nsmul]

theorem gaussOrder_scale_lt_top (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (z : UVCrossingModel W (ϖ ^ e)) (abz : PowerSeries W × PowerSeries W)
    (hbz : PowerSeries.constantCoeff abz.2 = 0) (habz : mk (ϖ ^ e) (inU abz.1 + inV abz.2) = z) (hz : z ≠ 0)
    (p : ℕ) (hp : p ≤ q * e) :
    gaussOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (ϖ ^ e) (q * e) p z < ⊤ := by
  have h := SlopeLawSol.gaussOrder_scaled_eq_iInf_termOrder ϖ hϖ e he q hq z abz hbz habz p hp
  change gaussOrder (SlopeLawSol.vq W q) (ϖ ^ e) (q * e) p z < ⊤
  rw [h]
  exact SlopeLawSol.iInf_termOrder_lt_top (SlopeLawSol.vq W q) (SlopeLawSol.vq_eq_top q) (ϖ ^ e) (q * e) p abz hbz
    (by rw [habz]; exact hz)

omit [IsAdicComplete (maximalIdeal W) W] in
theorem toNat_nsmul_of_lt_top {G : ℕ∞} (hG : G < ⊤) (k : ℕ) : ((k • G).toNat : ℤ) = k * (G.toNat : ℤ) := by
  obtain ⟨g, rfl⟩ := ENat.ne_top_iff_exists.mp hG.ne
  rw [nsmul_eq_mul, ← Nat.cast_mul, ENat.toNat_coe, ENat.toNat_coe]
  push_cast
  ring

omit [IsAdicComplete (maximalIdeal W) W] in

theorem scale_scale_fun (q r : ℕ) :
    (fun w : W => (r : ℕ∞) * ((fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) w)) =
      fun w => ((r * q : ℕ) : ℕ∞) * IsDiscreteValuationRing.addVal W w := by
  funext w
  simp only [Nat.cast_mul, mul_assoc]

theorem sInf_sSup_dominantIndices_normalForm_pow
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (k : ℕ) (hk : 1 ≤ k)
    (abk : PowerSeries W × PowerSeries W) (hbk : PowerSeries.constantCoeff abk.2 = 0)
    (habxk : mk (ϖ ^ e) (inU abk.1 + inV abk.2) = x ^ k)
    (p : ℕ) (hp1 : 1 ≤ p) (hpe : p + 1 ≤ q * e) :
    sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p abk) =
        k * sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab) ∧
      sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p abk) =
        k * sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab) := by
  classical
  set v : W → ℕ∞ := fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w with hvdef
  have hv0 : v 0 = ⊤ := by
    simp only [hvdef, AddValuation.map_zero]
    exact WithTop.mul_top (Nat.cast_ne_zero.mpr (by omega))
  haveI : IsDomain (UVCrossingModel W (ϖ ^ e)) :=
    (ModularCurve.UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete ϖ hϖ e he).1
  have hxk : x ^ k ≠ 0 := pow_ne_zero k hx
  have hqe : 1 ≤ q * e := by omega

  have hne : ∀ (z : UVCrossingModel W (ϖ ^ e)) (abz : PowerSeries W × PowerSeries W),
      PowerSeries.constantCoeff abz.2 = 0 → mk (ϖ ^ e) (inU abz.1 + inV abz.2) = z → z ≠ 0 →
      ∃ n : ℤ, v (nfCoeff abz n) ≠ ⊤ := by
    intro z abz hbz habz hz
    have h := SlopeLawSol.iInf_termOrder_lt_top (SlopeLawSol.vq W q) (SlopeLawSol.vq_eq_top q) (ϖ ^ e) (q * e) 0 abz
      hbz (by rw [habz]; exact hz)
    by_contra hall
    push Not at hall
    apply h.ne
    rw [iInf_eq_top]
    intro n
    rw [termOrder]
    change v (nfCoeff abz n) + _ = ⊤
    rw [hall n, top_add]

  obtain ⟨N₁, K₁⟩ := exists_forall_factorial_dvd_sInf_dominantIndices_mem_succ v hv0 (q * e) hqe ab hb
    (hne x ab hb habx hx)
  obtain ⟨N₂, K₂⟩ := exists_forall_factorial_dvd_sInf_dominantIndices_mem_succ v hv0 (q * e) hqe abk hbk
    (hne (x ^ k) abk hbk habxk hxk)
  set r := Nat.factorial (N₁ + N₂) with hrdef
  have hr : 1 ≤ r := Nat.factorial_pos _
  obtain ⟨K₁b, K₁t⟩ := K₁ r hr (Nat.factorial_dvd_factorial (by omega))
  obtain ⟨K₂b, K₂t⟩ := K₂ r hr (Nat.factorial_dvd_factorial (by omega))

  have hfun : (fun w : W => (r : ℕ∞) * v w) = fun w => ((r * q : ℕ) : ℕ∞) * IsDiscreteValuationRing.addVal W w :=
    scale_scale_fun q r
  have hE : r * (q * e) = (r * q) * e := by ring
  have hQ : 1 ≤ r * q := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
  have hS1 : 1 ≤ r * p := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
  have hSE : r * p + 1 ≤ (r * q) * e := by nlinarith
  have hSE' : r * p ≤ (r * q) * e := by omega

  have P₁b := K₁b (r * p) (by rw [hE]; exact hSE)
  have P₂b := K₂b (r * p) (by rw [hE]; exact hSE)
  have P₁t := K₁t (r * p) hS1 (by rw [hE]; exact hSE')
  have P₂t := K₂t (r * p) hS1 (by rw [hE]; exact hSE')
  rw [hfun, hE] at P₁b P₂b P₁t P₂t

  have Dx := gaussOrder_succ_sub_eq_sInf_dominantIndices ϖ hϖ e he (r * q) hQ x hx ab hb habx (r * p) hSE P₁b
  have Dk := gaussOrder_succ_sub_eq_sInf_dominantIndices ϖ hϖ e he (r * q) hQ (x ^ k) hxk abk hbk habxk (r * p) hSE P₂b
  have Ux := gaussOrder_sub_pred_eq_sSup_dominantIndices ϖ hϖ e he (r * q) hQ x hx ab hb habx (r * p) hS1 hSE' P₁t
  have Uk := gaussOrder_sub_pred_eq_sSup_dominantIndices ϖ hϖ e he (r * q) hQ (x ^ k) hxk abk hbk habxk (r * p) hS1 hSE' P₂t

  have Gs := gaussOrder_scale_pow ϖ hϖ e he (r * q) hQ x (r * p) hSE' k hk
  have Gs1 := gaussOrder_scale_pow ϖ hϖ e he (r * q) hQ x (r * p + 1) hSE k hk
  have Gp := gaussOrder_scale_pow ϖ hϖ e he (r * q) hQ x (r * p - 1) (by omega) k hk
  have fx := fun t ht => gaussOrder_scale_lt_top ϖ hϖ e he (r * q) hQ x ab hb habx hx t ht
  rw [Gs1, Gs, toNat_nsmul_of_lt_top (fx _ hSE), toNat_nsmul_of_lt_top (fx _ hSE')] at Dk
  rw [Gs, Gp, toNat_nsmul_of_lt_top (fx _ hSE'), toNat_nsmul_of_lt_top (fx _ (by omega))] at Uk

  have Sc : ∀ ab₀ : PowerSeries W × PowerSeries W,
      dominantIndices (fun w => ((r * q : ℕ) : ℕ∞) * IsDiscreteValuationRing.addVal W w) ((r * q) * e) (r * p) ab₀ =
        dominantIndices v (q * e) p ab₀ := by
    intro ab₀
    rw [← hfun, ← hE]
    exact dominantIndices_scale v (q * e) p r hr ab₀
  rw [Sc] at Dx Dk Ux Uk
  refine ⟨?_, ?_⟩
  · rw [← Dk, ← Dx]; ring
  · rw [← Uk, ← Ux]; ring

theorem circleIndexDrop_normalForm_pow
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (k : ℕ) (hk : 1 ≤ k)
    (abk : PowerSeries W × PowerSeries W) (hbk : PowerSeries.constantCoeff abk.2 = 0)
    (habxk : mk (ϖ ^ e) (inU abk.1 + inV abk.2) = x ^ k)
    (p : ℕ) (hp1 : 1 ≤ p) (hpe : p + 1 ≤ q * e) :
    circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p abk =
      k * circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab := by
  obtain ⟨h1, h2⟩ := sInf_sSup_dominantIndices_normalForm_pow ϖ hϖ e he q hq x hx ab hb habx k hk abk hbk habxk p hp1 hpe
  unfold circleIndexDrop
  rw [h1, h2, ← mul_sub]
  rcases le_or_gt 0 (sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab) -
      sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab)) with h | h
  · obtain ⟨d, hd⟩ := Int.eq_ofNat_of_zero_le h
    rw [hd, ← Nat.cast_mul, Int.toNat_natCast, Int.toNat_natCast]
  · rw [Int.toNat_of_nonpos (le_of_lt h), mul_zero, Int.toNat_of_nonpos]
    exact mul_nonpos_of_nonneg_of_nonpos (Int.natCast_nonneg k) (le_of_lt h)

end GaussPow
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"
end P1Win
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace P1Win
section GaussProd
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

variable [IsAdicComplete (maximalIdeal W) W]

theorem sInf_dominantIndices_normalForm_mul
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (y : UVCrossingModel W (ϖ ^ e)) (hy : y ≠ 0)
    (ab' : PowerSeries W × PowerSeries W) (hb' : PowerSeries.constantCoeff ab'.2 = 0)
    (haby : mk (ϖ ^ e) (inU ab'.1 + inV ab'.2) = y)
    (ab'' : PowerSeries W × PowerSeries W) (hb'' : PowerSeries.constantCoeff ab''.2 = 0)
    (habxy : mk (ϖ ^ e) (inU ab''.1 + inV ab''.2) = x * y)
    (p : ℕ) (hpe : p + 1 ≤ q * e) :
    sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab'') =
      sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab) +
        sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab') :=
  (ModularCurve.UVCrossingModel.sInf_dominantIndices_mul_and_sSup_dominantIndices_mul ϖ hϖ e he q hq x hx ab hb habx y hy ab' hb' haby ab'' hb'' habxy p).1 hpe

theorem sSup_dominantIndices_normalForm_mul
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (y : UVCrossingModel W (ϖ ^ e)) (hy : y ≠ 0)
    (ab' : PowerSeries W × PowerSeries W) (hb' : PowerSeries.constantCoeff ab'.2 = 0)
    (haby : mk (ϖ ^ e) (inU ab'.1 + inV ab'.2) = y)
    (ab'' : PowerSeries W × PowerSeries W) (hb'' : PowerSeries.constantCoeff ab''.2 = 0)
    (habxy : mk (ϖ ^ e) (inU ab''.1 + inV ab''.2) = x * y)
    (p : ℕ) (hp1 : 1 ≤ p) (hpe : p ≤ q * e) :
    sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab'') =
      sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab) +
        sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab') :=
  (ModularCurve.UVCrossingModel.sInf_dominantIndices_mul_and_sSup_dominantIndices_mul ϖ hϖ e he q hq x hx ab hb habx y hy ab' hb' haby ab'' hb'' habxy p).2 hp1 hpe

theorem circleIndexDrop_normalForm_mul
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (y : UVCrossingModel W (ϖ ^ e)) (hy : y ≠ 0)
    (ab' : PowerSeries W × PowerSeries W) (hb' : PowerSeries.constantCoeff ab'.2 = 0)
    (haby : mk (ϖ ^ e) (inU ab'.1 + inV ab'.2) = y)
    (ab'' : PowerSeries W × PowerSeries W) (hb'' : PowerSeries.constantCoeff ab''.2 = 0)
    (habxy : mk (ϖ ^ e) (inU ab''.1 + inV ab''.2) = x * y)
    (p : ℕ) (hp1 : 1 ≤ p) (hpe : p + 1 ≤ q * e) :
    circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab'' =
      circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab +
        circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab' := by
  have hI := sInf_dominantIndices_normalForm_mul ϖ hϖ e he q hq x hx ab hb habx y hy ab' hb' haby ab'' hb'' habxy p hpe
  have hS := sSup_dominantIndices_normalForm_mul ϖ hϖ e he q hq x hx ab hb habx y hy ab' hb' haby ab'' hb'' habxy p hp1
    (by omega)

  have hle : ∀ (z : UVCrossingModel W (ϖ ^ e)) (abz : PowerSeries W × PowerSeries W),
      PowerSeries.constantCoeff abz.2 = 0 → mk (ϖ ^ e) (inU abz.1 + inV abz.2) = z → z ≠ 0 →
      sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p abz) ≤
        sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p abz) := by
    intro z abz hbz habz hz
    have hfin := SlopeLawSol.iInf_termOrder_lt_top (SlopeLawSol.vq W q) (SlopeLawSol.vq_eq_top q) (ϖ ^ e) (q * e) p
      abz hbz (by rw [habz]; exact hz)
    exact le_csSup
      (SlopeLawSol.dominantIndices_bddAbove (SlopeLawSol.vq W q) (SlopeLawSol.vq_zero q hq) (q * e) p (by omega) abz
        hbz hfin)
      (Int.csInf_mem
        (SlopeLawSol.dominantIndices_nonempty (SlopeLawSol.vq W q) (SlopeLawSol.vq_zero q hq) (q * e) p abz hbz)
        (SlopeLawSol.dominantIndices_bddBelow (SlopeLawSol.vq W q) (SlopeLawSol.vq_zero q hq) (q * e) p (by omega) abz
          hbz hfin))
  have hx' := hle x ab hb habx hx
  have hy' := hle y ab' hb' haby hy
  unfold circleIndexDrop
  rw [hI, hS]
  obtain ⟨dx, hdx⟩ := Int.eq_ofNat_of_zero_le (sub_nonneg.mpr hx')
  obtain ⟨dy, hdy⟩ := Int.eq_ofNat_of_zero_le (sub_nonneg.mpr hy')
  have hsum : sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab) +
        sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab') -
      (sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab) +
        sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab')) =
      ((dx + dy : ℕ) : ℤ) := by
    push_cast
    linear_combination hdx + hdy
  rw [hsum, hdx, hdy, Int.toNat_natCast, Int.toNat_natCast, Int.toNat_natCast]

end GaussProd
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"
end P1Win
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

open scoped TensorProduct

namespace P1Win

section General
variable {R : Type u} [CommRing R]

noncomputable def mulQuot (x y : R) : (R ⧸ Ideal.span {y}) →ₗ[R] (R ⧸ Ideal.span {x * y}) :=
  Submodule.mapQ (Ideal.span {y}) (Ideal.span {x * y}) (LinearMap.mulLeft R x) (by
    intro z hz
    rw [Submodule.mem_comap, LinearMap.mulLeft_apply]
    obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp hz
    exact Ideal.mem_span_singleton'.mpr ⟨c, by ring⟩)

theorem mulQuot_mk (x y r : R) :
    mulQuot x y (Ideal.Quotient.mk _ r) = Ideal.Quotient.mk _ (x * r) := rfl

noncomputable def projQuot (x y : R) : (R ⧸ Ideal.span {x * y}) →ₗ[R] (R ⧸ Ideal.span {x}) :=
  Submodule.mapQ (Ideal.span {x * y}) (Ideal.span {x}) LinearMap.id (by
    intro z hz
    rw [Submodule.mem_comap, LinearMap.id_apply]
    obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp hz
    exact Ideal.mem_span_singleton'.mpr ⟨c * y, by ring⟩)

theorem projQuot_mk (x y r : R) :
    projQuot x y (Ideal.Quotient.mk _ r) = Ideal.Quotient.mk _ r := rfl

theorem projQuot_surjective (x y : R) : Function.Surjective (projQuot x y) := by
  intro m
  obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective m
  exact ⟨Ideal.Quotient.mk _ r, rfl⟩

theorem mulQuot_injective [IsDomain R] (x y : R) (hx : x ≠ 0) : Function.Injective (mulQuot x y) := by
  rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
  intro m hm
  obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective m
  rw [LinearMap.mem_ker, mulQuot_mk, Ideal.Quotient.eq_zero_iff_mem] at hm
  obtain ⟨s, hs⟩ := Ideal.mem_span_singleton'.mp hm
  rw [Ideal.Quotient.eq_zero_iff_mem]
  refine Ideal.mem_span_singleton'.mpr ⟨s, mul_left_cancel₀ hx ?_⟩
  rw [← hs]; ring

theorem exact_mulQuot_projQuot (x y : R) : Function.Exact (mulQuot x y) (projQuot x y) := by
  intro m
  obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective m
  rw [projQuot_mk, Ideal.Quotient.eq_zero_iff_mem]
  constructor
  · intro hr
    obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp hr
    exact ⟨Ideal.Quotient.mk _ c, by rw [mulQuot_mk, mul_comm x c]⟩
  · rintro ⟨m', hm'⟩
    obtain ⟨r', rfl⟩ := Ideal.Quotient.mk_surjective m'
    rw [mulQuot_mk, Ideal.Quotient.mk_eq_mk_iff_sub_mem] at hm'
    obtain ⟨s, hs⟩ := Ideal.mem_span_singleton'.mp hm'
    refine Ideal.mem_span_singleton'.mpr ⟨r' - s * y, ?_⟩
    have : r = x * r' - s * (x * y) := by rw [hs]; ring
    rw [this]; ring

theorem length_localized_quotient_mul [IsDomain R] (S : Submonoid R) (x y : R) (hx : x ≠ 0) :
    Module.length (Localization S) (LocalizedModule S (R ⧸ Ideal.span {x * y})) =
      Module.length (Localization S) (LocalizedModule S (R ⧸ Ideal.span {y})) +
        Module.length (Localization S) (LocalizedModule S (R ⧸ Ideal.span {x})) := by
  refine Module.length_eq_add_of_exact (LocalizedModule.map S (mulQuot x y)) (LocalizedModule.map S (projQuot x y))
    (LocalizedModule.map_injective S _ (mulQuot_injective x y hx))
    (LocalizedModule.map_surjective S _ (projQuot_surjective x y)) ?_
  exact LocalizedModule.map_exact S (mulQuot x y) (projQuot x y) (exact_mulQuot_projQuot x y)

theorem subsingleton_localized_quotient (P : Ideal R) [P.IsPrime] (x : R) (hx : x ∉ P) :
    Subsingleton (LocalizedModule P.primeCompl (R ⧸ Ideal.span {x})) := by
  rw [LocalizedModule.subsingleton_iff]
  intro m
  refine ⟨x, hx, ?_⟩
  obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective m
  rw [← Ideal.Quotient.mkₐ_eq_mk R, ← map_smul, Ideal.Quotient.mkₐ_eq_mk, Ideal.Quotient.eq_zero_iff_mem, smul_eq_mul]
  exact Ideal.mem_span_singleton'.mpr ⟨r, mul_comm r x⟩

theorem length_localized_quotient_eq_zero (P : Ideal R) [P.IsPrime] (x : R) (hx : x ∉ P) :
    Module.length (Localization.AtPrime P) (LocalizedModule P.primeCompl (R ⧸ Ideal.span {x})) = 0 :=
  Module.length_eq_zero_iff.mpr (subsingleton_localized_quotient P x hx)

noncomputable def primeCount (C : PrimeSpectrum R → Prop) (rk : PrimeSpectrum R → ℕ∞) (x : R) : ℕ∞ :=
  ∑ᶠ (P : PrimeSpectrum R) (_ : C P),
    rk P * Module.length (Localization.AtPrime P.asIdeal) (LocalizedModule P.asIdeal.primeCompl (R ⧸ Ideal.span {x}))

theorem primeCount_eq_finsum_mem (C : PrimeSpectrum R → Prop) (rk : PrimeSpectrum R → ℕ∞) (z : R)
    (S : Set (PrimeSpectrum R)) (hS : ∀ P, C P → z ∈ P.asIdeal → P ∈ S) (hS' : ∀ P ∈ S, C P) :
    primeCount C rk z = ∑ᶠ (P : PrimeSpectrum R) (_ : P ∈ S),
      rk P * Module.length (Localization.AtPrime P.asIdeal)
        (LocalizedModule P.asIdeal.primeCompl (R ⧸ Ideal.span {z})) := by
  classical
  unfold primeCount
  apply finsum_congr
  intro P
  rw [finsum_eq_if, finsum_eq_if]
  by_cases hC : C P
  · by_cases hzP : z ∈ P.asIdeal
    · rw [if_pos hC, if_pos (hS P hC hzP)]
    · rw [if_pos hC, length_localized_quotient_eq_zero P.asIdeal z hzP, mul_zero]
      split_ifs <;> rfl
  · rw [if_neg hC, if_neg (fun h => hC (hS' P h))]

theorem primeCount_eq_zero_of_forall_not_mem (C : PrimeSpectrum R → Prop) (rk : PrimeSpectrum R → ℕ∞) (x : R)
    (h : ∀ P : PrimeSpectrum R, C P → x ∉ P.asIdeal) : primeCount C rk x = 0 := by
  rw [primeCount_eq_finsum_mem C rk x ∅ (fun P hC hx => (h P hC hx).elim) (fun P hP => hP.elim), finsum_mem_empty]

theorem primeCount_mul [IsDomain R] (C : PrimeSpectrum R → Prop) (rk : PrimeSpectrum R → ℕ∞) (x y : R)
    (hx : x ≠ 0) (hfin : {P : PrimeSpectrum R | C P ∧ x * y ∈ P.asIdeal}.Finite) :
    primeCount C rk (x * y) = primeCount C rk x + primeCount C rk y := by
  classical
  set S : Set (PrimeSpectrum R) := {P | C P ∧ x * y ∈ P.asIdeal} with hSdef
  have hS' : ∀ P ∈ S, C P := fun P hP => hP.1
  rw [primeCount_eq_finsum_mem C rk (x * y) S (fun P hC h => ⟨hC, h⟩) hS',
    primeCount_eq_finsum_mem C rk x S (fun P hC h => ⟨hC, P.asIdeal.mul_mem_right y h⟩) hS',
    primeCount_eq_finsum_mem C rk y S (fun P hC h => ⟨hC, P.asIdeal.mul_mem_left x h⟩) hS',
    ← finsum_mem_add_distrib hfin]
  apply finsum_mem_congr rfl
  intro P _
  rw [length_localized_quotient_mul P.asIdeal.primeCompl x y hx, mul_add, add_comm]

theorem primeCount_pow [IsDomain R] (C : PrimeSpectrum R → Prop) (rk : PrimeSpectrum R → ℕ∞) (x : R)
    (hx : x ≠ 0) (hfin : ∀ k : ℕ, {P : PrimeSpectrum R | C P ∧ x ^ k ∈ P.asIdeal}.Finite) (k : ℕ) (hk : 1 ≤ k) :
    primeCount C rk (x ^ k) = k * primeCount C rk x := by
  induction k, hk using Nat.le_induction with
  | base => rw [pow_one, Nat.cast_one, one_mul]
  | succ k hk ih =>
    rw [pow_succ', primeCount_mul C rk x (x ^ k) hx (by rw [← pow_succ']; exact hfin (k + 1)), ih]
    push_cast
    ring

end General
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

section Crossing
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel"

variable {W : Type u} [CommRing W]

variable [IsDomain W] [IsDiscreteValuationRing W]

theorem primeCount_eq_of_monomial_mul_eq {e : ℕ} (ϖ : W) [IsDomain (UVCrossingModel W (ϖ ^ e))]
    (C : PrimeSpectrum (UVCrossingModel W (ϖ ^ e)) → Prop) (rk : PrimeSpectrum (UVCrossingModel W (ϖ ^ e)) → ℕ∞)
    (hCU : ∀ P, C P → U (ϖ ^ e) ∉ P.asIdeal) (hCV : ∀ P, C P → V (ϖ ^ e) ∉ P.asIdeal)
    (hCc : ∀ P, C P → const (ϖ ^ e) ϖ ∉ P.asIdeal)
    (hfin : ∀ z : UVCrossingModel W (ϖ ^ e), z ≠ 0 → {P | C P ∧ z ∈ P.asIdeal}.Finite)
    (hU : U (ϖ ^ e) ≠ 0) (hV : V (ϖ ^ e) ≠ 0) (hc : const (ϖ ^ e) ϖ ≠ 0)
    (A B c : ℕ) (y x' : UVCrossingModel W (ϖ ^ e)) (hy : y ≠ 0) (hx' : x' ≠ 0)
    (hprod : U (ϖ ^ e) ^ A * V (ϖ ^ e) ^ B * y = const (ϖ ^ e) ϖ ^ c * x') :
    primeCount C rk x' = primeCount C rk y := by
  have hmon : ∀ (z : UVCrossingModel W (ϖ ^ e)) (k : ℕ), z ≠ 0 → (∀ P, C P → z ∉ P.asIdeal) →
      ∀ w, w ≠ 0 → primeCount C rk (z ^ k * w) = primeCount C rk w := by
    intro z k hz hzC w hw
    induction k with
    | zero => rw [pow_zero, one_mul]
    | succ k ih =>
      rw [pow_succ', mul_assoc, primeCount_mul C rk z _ hz (hfin _ (mul_ne_zero hz (mul_ne_zero (pow_ne_zero k hz) hw))),
        primeCount_eq_zero_of_forall_not_mem C rk z hzC, zero_add, ih]
  have h1 : primeCount C rk (U (ϖ ^ e) ^ A * V (ϖ ^ e) ^ B * y) = primeCount C rk y := by
    rw [mul_assoc, hmon _ A hU hCU _ (mul_ne_zero (pow_ne_zero B hV) hy), hmon _ B hV hCV _ hy]
  have h2 : primeCount C rk (const (ϖ ^ e) ϖ ^ c * x') = primeCount C rk x' := hmon _ c hc hCc _ hx'
  rw [← h2, ← hprod, h1]

end Crossing
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

end P1Win
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

section CharpolyCorollary
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"

namespace ModularCurve p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete UVCrossingModel.range_chartHom_eq_fixedSubring UVCrossingModel.exists_mem_fixedSubring_eq_add_mul_U UVCrossingModel.chartHom_C UVCrossingModel.isNoetherianRing UVCrossingModel.free_finite_finrank_quotient_span_of_isUnit_coeff UVCrossingModel.sInf_dominantIndices_mul_and_sSup_dominantIndices_mul" namespace UVCrossingModel p2m_export "ModularCurve.UVCrossingModel" "mk U V const constHom constHom_apply mk_surjective crossingSwap crossingSwap_mk S D fixedSubring mem_fixedSubring_iff inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop chartHom isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete range_chartHom_eq_fixedSubring exists_mem_fixedSubring_eq_add_mul_U chartHom_C isNoetherianRing free_finite_finrank_quotient_span_of_isUnit_coeff gaussOrder_mul gaussOrder_mul_scale exists_forall_factorial_dvd_sInf_dominantIndices_mem_succ gaussOrder_succ_sub_eq_sInf_dominantIndices gaussOrder_sub_pred_eq_sSup_dominantIndices sInf_dominantIndices_mul_and_sSup_dominantIndices_mul setOf_horizontal_mem_finite exists_sInf_sSup_dominantIndices_charpoly_eq_add" end ModularCurve.UVCrossingModel
p2m_open_scoped "ModularCurve ModularCurve.UVCrossingModel" in

theorem ModularCurve.UVCrossingModel.circleIndexDrop_charpoly_eq
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    [Module.Free W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})]
    [Module.Finite W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})]
    (hΔ : (Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x}) : ℤ) =
      sInf (dominantIndices (IsDiscreteValuationRing.addVal W) e 0 ab) -
        sSup (dominantIndices (IsDiscreteValuationRing.addVal W) e e ab))
    (p : ℕ) (hp1 : 1 ≤ p) (hpe : p + 1 ≤ q * e) :
    circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p
        (((LinearMap.mulLeft W (Ideal.Quotient.mk (Ideal.span {x}) (U (ϖ ^ e)))).charpoly : PowerSeries W), 0) =
      circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab := by
  obtain ⟨n₀, h⟩ := exists_sInf_sSup_dominantIndices_charpoly_eq_add ϖ hϖ e he x hx ab hb habx hΔ
  obtain ⟨hI, hS⟩ := h q hq
  rw [circleIndexDrop, circleIndexDrop, hI p hpe, hS p hp1 (by omega)]
  congr 1
  ring

end CharpolyCorollary
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace P1Depth
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.AnnulusNF"

section NF
variable {W : Type u} [CommRing W]

theorem coeff_X_zero_mul (F : MvPowerSeries (Fin 2) W) (d : Fin 2 →₀ ℕ) :
    MvPowerSeries.coeff d ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * F) =
      if 1 ≤ d 0 then MvPowerSeries.coeff (ij (d 0 - 1) (d 1)) F else 0 := by
  have hX : (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) = MvPowerSeries.monomial (ij 1 0) 1 := by
    rw [MvPowerSeries.X]; congr 1; simp [ij]
  rw [hX, MvPowerSeries.coeff_monomial_mul]
  have hle : ij 1 0 ≤ d ↔ 1 ≤ d 0 := by
    constructor
    · intro h; simpa [ij] using h 0
    · intro h0 k; fin_cases k <;> simp [ij, h0]
  by_cases h : 1 ≤ d 0
  · rw [if_pos (hle.2 h), if_pos h, one_mul]
    congr 1
    rw [eq_ij (d - ij 1 0)]
    simp [ij]
  · rw [if_neg (fun h' => h (hle.1 h')), if_neg h]

theorem coeff_ij_inU_add_inV (a b : PowerSeries W) (i j : ℕ) :
    MvPowerSeries.coeff (ij i j) (inU a + inV b) =
      (if j = 0 then PowerSeries.coeff i a else 0) + (if i = 0 then PowerSeries.coeff j b else 0) := by
  rw [coeff_inU_add_inV, ij_apply_zero, ij_apply_one]

theorem X_zero_mul_normalForm_sub (π : W) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) :
    (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * (inU ab.1 + inV ab.2) -
      (inU (PowerSeries.mk fun i => if i = 0 then π * PowerSeries.coeff 1 ab.2 else PowerSeries.coeff (i - 1) ab.1) +
        inV (PowerSeries.mk fun j => if j = 0 then 0 else π * PowerSeries.coeff (j + 1) ab.2)) =
      inV (PowerSeries.mk fun j => PowerSeries.coeff (j + 1) ab.2) *
        ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 - MvPowerSeries.C π) := by
  have hb0 : PowerSeries.coeff 0 ab.2 = 0 := by rw [PowerSeries.coeff_zero_eq_constantCoeff]; exact hb
  rw [mul_comm (inV _), sub_mul, mul_comm (MvPowerSeries.C π), eq_comm]
  ext d
  rw [map_sub, map_sub, coeff_X_mul_X_mul, MvPowerSeries.coeff_mul_C, coeff_X_zero_mul,
    eq_ij d, coeff_ij_inU_add_inV, coeff_ij_inU_add_inV, coeff_inV, ij_apply_zero, ij_apply_one, ij_apply_zero,
    ij_apply_one]
  simp only [PowerSeries.coeff_mk, coeff_inV, ij_apply_zero, ij_apply_one]
  rcases Nat.lt_trichotomy (d 0) 1 with h0 | h0 | h0
  · have h0' : d 0 = 0 := by omega
    by_cases h1 : d 1 = 0
    · simp [h0', h1, mul_comm]
    · simp [h0', h1, mul_comm]
  · by_cases h1 : d 1 = 0
    · simp [h0, h1, hb0]
    · have : 1 ≤ d 1 := Nat.one_le_iff_ne_zero.mpr h1
      simp [h0, h1, this, Nat.sub_add_cancel this]
  · have h0a : 1 ≤ d 0 := by omega
    have h0b : d 0 ≠ 0 := by omega
    have h0c : d 0 - 1 ≠ 0 := by omega
    by_cases h1 : d 1 = 0
    · simp [h0a, h0b, h0c, h1]
    · have : 1 ≤ d 1 := Nat.one_le_iff_ne_zero.mpr h1
      simp [h0a, h0b, h0c, h1, this]

theorem coeff_X_one_mul (F : MvPowerSeries (Fin 2) W) (d : Fin 2 →₀ ℕ) :
    MvPowerSeries.coeff d ((MvPowerSeries.X 1 : MvPowerSeries (Fin 2) W) * F) =
      if 1 ≤ d 1 then MvPowerSeries.coeff (ij (d 0) (d 1 - 1)) F else 0 := by
  have hX : (MvPowerSeries.X 1 : MvPowerSeries (Fin 2) W) = MvPowerSeries.monomial (ij 0 1) 1 := by
    rw [MvPowerSeries.X]; congr 1; simp [ij]
  rw [hX, MvPowerSeries.coeff_monomial_mul]
  have hle : ij 0 1 ≤ d ↔ 1 ≤ d 1 := by
    constructor
    · intro h; simpa [ij] using h 1
    · intro h1 k; fin_cases k <;> simp [ij, h1]
  by_cases h : 1 ≤ d 1
  · rw [if_pos (hle.2 h), if_pos h, one_mul]
    congr 1
    rw [eq_ij (d - ij 0 1)]
    simp [ij]
  · rw [if_neg (fun h' => h (hle.1 h')), if_neg h]

theorem X_one_mul_normalForm_sub (π : W) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) :
    (MvPowerSeries.X 1 : MvPowerSeries (Fin 2) W) * (inU ab.1 + inV ab.2) -
      (inU (PowerSeries.mk fun i => π * PowerSeries.coeff (i + 1) ab.1) +
        inV (PowerSeries.mk fun j => if j = 0 then 0 else if j = 1 then PowerSeries.constantCoeff ab.1
          else PowerSeries.coeff (j - 1) ab.2)) =
      inU (PowerSeries.mk fun i => PowerSeries.coeff (i + 1) ab.1) *
        ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 - MvPowerSeries.C π) := by
  have hb0 : PowerSeries.coeff 0 ab.2 = 0 := by rw [PowerSeries.coeff_zero_eq_constantCoeff]; exact hb
  have ha0 : PowerSeries.constantCoeff ab.1 = PowerSeries.coeff 0 ab.1 := by
    rw [PowerSeries.coeff_zero_eq_constantCoeff]
  rw [mul_comm (inU _), sub_mul, mul_comm (MvPowerSeries.C π), eq_comm]
  ext d
  rw [map_sub, map_sub, coeff_X_mul_X_mul, MvPowerSeries.coeff_mul_C, coeff_X_one_mul,
    eq_ij d, coeff_ij_inU_add_inV, coeff_ij_inU_add_inV, coeff_inU, ij_apply_zero, ij_apply_one, ij_apply_zero,
    ij_apply_one]
  simp only [PowerSeries.coeff_mk, coeff_inU, ij_apply_zero, ij_apply_one]
  rcases Nat.lt_trichotomy (d 1) 1 with h1 | h1 | h1
  · have h1' : d 1 = 0 := by omega
    by_cases h0 : d 0 = 0
    · simp [h0, h1', mul_comm]
    · simp [h0, h1', mul_comm]
  · by_cases h0 : d 0 = 0
    · simp [h0, h1, hb, hb0]
    · have : 1 ≤ d 0 := Nat.one_le_iff_ne_zero.mpr h0
      simp [h0, h1, this, Nat.sub_add_cancel this]
  · have h1a : 1 ≤ d 1 := by omega
    have h1b : d 1 ≠ 0 := by omega
    have h1c : d 1 - 1 ≠ 0 := by omega
    have h1d : d 1 ≠ 1 := by omega
    by_cases h0 : d 0 = 0
    · simp [h1a, h1b, h1c, h1d, h0]
    · have : 1 ≤ d 0 := Nat.one_le_iff_ne_zero.mpr h0
      simp [h1a, h1b, h1c, h1d, h0, this]

theorem inU_C_mul (w : W) (a : PowerSeries W) : inU (PowerSeries.C w * a) = MvPowerSeries.C w * inU a := by
  ext d; rw [coeff_inU, MvPowerSeries.coeff_C_mul, coeff_inU]; split_ifs <;> simp [PowerSeries.coeff_C_mul]

theorem inV_C_mul (w : W) (b : PowerSeries W) : inV (PowerSeries.C w * b) = MvPowerSeries.C w * inV b := by
  ext d; rw [coeff_inV, MvPowerSeries.coeff_C_mul, coeff_inV]; split_ifs <;> simp [PowerSeries.coeff_C_mul]

theorem mk_C_mul (π w : W) (F : MvPowerSeries (Fin 2) W) : mk π (MvPowerSeries.C w * F) = const π w * mk π F := by
  rw [map_mul]; rfl

theorem termOrder_U_mul_shift (v : W → ℕ∞) (E t : ℕ) (ht : t ≤ E) (π : W) (hπ : ∀ c, v (π * c) = (E : ℕ∞) + v c)
    (ab : PowerSeries W × PowerSeries W) (n : ℤ) :
    termOrder v E t
        (PowerSeries.mk fun i => if i = 0 then π * PowerSeries.coeff 1 ab.2 else PowerSeries.coeff (i - 1) ab.1,
          PowerSeries.mk fun j => if j = 0 then 0 else π * PowerSeries.coeff (j + 1) ab.2) n =
      termOrder v E t ab (n - 1) + (t : ℕ∞) := by
  rcases n with (_ | i) | j
  · have h : ((0 : ℕ) : ℤ) - 1 = Int.negSucc 0 := by decide
    rw [Int.ofNat_eq_natCast, termOrder_natCast, h, termOrder_negSucc]
    simp only [PowerSeries.coeff_mk, if_true, zero_mul, Nat.cast_zero, add_zero, zero_add, one_mul]
    rw [hπ, add_comm (E : ℕ∞), add_assoc, ← Nat.cast_add, Nat.sub_add_cancel ht]
  · have h : ((i + 1 : ℕ) : ℤ) - 1 = (i : ℕ) := by push_cast; ring
    rw [Int.ofNat_eq_natCast, termOrder_natCast, h, termOrder_natCast]
    simp only [PowerSeries.coeff_mk, Nat.add_one_ne_zero, if_false, Nat.add_sub_cancel]
    rw [add_assoc, ← Nat.cast_add, Nat.succ_mul]
  · have h : Int.negSucc j - 1 = Int.negSucc (j + 1) := by rfl
    rw [h, termOrder_negSucc, termOrder_negSucc]
    simp only [PowerSeries.coeff_mk, Nat.add_one_ne_zero, if_false]
    have key : (E : ℕ∞) + (((j + 1) * (E - t) : ℕ) : ℕ∞) = (((j + 1 + 1) * (E - t) : ℕ) : ℕ∞) + (t : ℕ∞) := by
      rw [← Nat.cast_add, ← Nat.cast_add]
      congr 1
      obtain ⟨s, rfl⟩ : ∃ s, E = t + s := ⟨E - t, by omega⟩
      rw [Nat.add_sub_cancel_left]
      ring
    rw [hπ, add_comm (E : ℕ∞), add_assoc, key, ← add_assoc]

theorem termOrder_V_mul_shift (v : W → ℕ∞) (E t : ℕ) (ht : t ≤ E) (π : W) (hπ : ∀ c, v (π * c) = (E : ℕ∞) + v c)
    (ab : PowerSeries W × PowerSeries W) (n : ℤ) :
    termOrder v E t
        (PowerSeries.mk fun i => π * PowerSeries.coeff (i + 1) ab.1,
          PowerSeries.mk fun j => if j = 0 then 0 else if j = 1 then PowerSeries.constantCoeff ab.1
            else PowerSeries.coeff (j - 1) ab.2) n =
      termOrder v E t ab (n + 1) + ((E - t : ℕ) : ℕ∞) := by
  rcases n with i | (_ | k)
  · have h : ((i : ℕ) : ℤ) + 1 = ((i + 1 : ℕ) : ℤ) := by push_cast; ring
    rw [Int.ofNat_eq_natCast, h, termOrder_natCast, termOrder_natCast]
    simp only [PowerSeries.coeff_mk]
    have key : (E : ℕ∞) + ((i * t : ℕ) : ℕ∞) = (((i + 1) * t : ℕ) : ℕ∞) + ((E - t : ℕ) : ℕ∞) := by
      rw [← Nat.cast_add, ← Nat.cast_add]
      congr 1
      obtain ⟨s, rfl⟩ : ∃ s, E = t + s := ⟨E - t, by omega⟩
      rw [Nat.add_sub_cancel_left]
      ring
    rw [hπ, add_comm (E : ℕ∞), add_assoc, key, ← add_assoc]
  · have h : Int.negSucc 0 + 1 = ((0 : ℕ) : ℤ) := by decide
    rw [h, termOrder_negSucc, termOrder_natCast]
    simp [PowerSeries.coeff_mk, PowerSeries.coeff_zero_eq_constantCoeff]
  · have h : Int.negSucc (k + 1) + 1 = Int.negSucc k := by rfl
    rw [h, termOrder_negSucc, termOrder_negSucc]
    simp only [PowerSeries.coeff_mk, Nat.add_one_ne_zero, if_false, Nat.add_sub_cancel,
      show k + 1 + 1 ≠ 1 by omega]
    conv_rhs => rw [add_assoc, ← Nat.cast_add]
    congr 3
    ring

theorem exists_normalForm_U_mul (v : W → ℕ∞) (E : ℕ) (π : W) (hπ : ∀ c, v (π * c) = (E : ℕ∞) + v c)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0) :
    ∃ ab' : PowerSeries W × PowerSeries W, PowerSeries.constantCoeff ab'.2 = 0 ∧
      mk π (inU ab'.1 + inV ab'.2) = U π * mk π (inU ab.1 + inV ab.2) ∧
      ∀ t, t ≤ E → ∀ n, termOrder v E t ab' n = termOrder v E t ab (n - 1) + (t : ℕ∞) := by
  refine ⟨(PowerSeries.mk fun i => if i = 0 then π * PowerSeries.coeff 1 ab.2 else PowerSeries.coeff (i - 1) ab.1,
    PowerSeries.mk fun j => if j = 0 then 0 else π * PowerSeries.coeff (j + 1) ab.2), ?_, ?_,
    fun t ht n => termOrder_U_mul_shift v E t ht π hπ ab n⟩
  · simp [PowerSeries.constantCoeff_mk]
  · show Ideal.Quotient.mk _ _ = Ideal.Quotient.mk _ (MvPowerSeries.X 0) * Ideal.Quotient.mk _ _
    rw [← map_mul, eq_comm, Ideal.Quotient.eq, Ideal.mem_span_singleton']
    exact ⟨_, (X_zero_mul_normalForm_sub π ab hb).symm⟩

theorem exists_normalForm_V_mul (v : W → ℕ∞) (E : ℕ) (π : W) (hπ : ∀ c, v (π * c) = (E : ℕ∞) + v c)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0) :
    ∃ ab' : PowerSeries W × PowerSeries W, PowerSeries.constantCoeff ab'.2 = 0 ∧
      mk π (inU ab'.1 + inV ab'.2) = V π * mk π (inU ab.1 + inV ab.2) ∧
      ∀ t, t ≤ E → ∀ n, termOrder v E t ab' n = termOrder v E t ab (n + 1) + ((E - t : ℕ) : ℕ∞) := by
  refine ⟨(PowerSeries.mk fun i => π * PowerSeries.coeff (i + 1) ab.1,
    PowerSeries.mk fun j => if j = 0 then 0 else if j = 1 then PowerSeries.constantCoeff ab.1
      else PowerSeries.coeff (j - 1) ab.2), ?_, ?_, fun t ht n => termOrder_V_mul_shift v E t ht π hπ ab n⟩
  · simp [PowerSeries.constantCoeff_mk]
  · show Ideal.Quotient.mk _ _ = Ideal.Quotient.mk _ (MvPowerSeries.X 1) * Ideal.Quotient.mk _ _
    rw [← map_mul, eq_comm, Ideal.Quotient.eq, Ideal.mem_span_singleton']
    exact ⟨_, (X_one_mul_normalForm_sub π ab hb).symm⟩

theorem exists_normalForm_U_pow_mul (v : W → ℕ∞) (E : ℕ) (π : W) (hπ : ∀ c, v (π * c) = (E : ℕ∞) + v c)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0) (A : ℕ) :
    ∃ ab' : PowerSeries W × PowerSeries W, PowerSeries.constantCoeff ab'.2 = 0 ∧
      mk π (inU ab'.1 + inV ab'.2) = U π ^ A * mk π (inU ab.1 + inV ab.2) ∧
      ∀ t, t ≤ E → ∀ n, termOrder v E t ab' n = termOrder v E t ab (n - A) + ((A * t : ℕ) : ℕ∞) := by
  induction A with
  | zero => exact ⟨ab, hb, by simp, fun t ht n => by simp⟩
  | succ A ih =>
    obtain ⟨ab₁, hb₁, h₁, hT₁⟩ := ih
    obtain ⟨ab₂, hb₂, h₂, hT₂⟩ := exists_normalForm_U_mul v E π hπ ab₁ hb₁
    refine ⟨ab₂, hb₂, ?_, fun t ht n => ?_⟩
    · rw [h₂, h₁, ← mul_assoc, pow_succ, mul_comm (U π ^ A)]
    · rw [hT₂ t ht n, hT₁ t ht (n - 1), add_assoc, ← Nat.cast_add]
      have hi : n - 1 - (A : ℤ) = n - ((A + 1 : ℕ) : ℤ) := by push_cast; ring
      have hc : A * t + t = (A + 1) * t := by ring
      rw [hi, hc]

theorem exists_normalForm_V_pow_mul (v : W → ℕ∞) (E : ℕ) (π : W) (hπ : ∀ c, v (π * c) = (E : ℕ∞) + v c)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0) (B : ℕ) :
    ∃ ab' : PowerSeries W × PowerSeries W, PowerSeries.constantCoeff ab'.2 = 0 ∧
      mk π (inU ab'.1 + inV ab'.2) = V π ^ B * mk π (inU ab.1 + inV ab.2) ∧
      ∀ t, t ≤ E → ∀ n, termOrder v E t ab' n = termOrder v E t ab (n + B) + ((B * (E - t) : ℕ) : ℕ∞) := by
  induction B with
  | zero => exact ⟨ab, hb, by simp, fun t ht n => by simp⟩
  | succ B ih =>
    obtain ⟨ab₁, hb₁, h₁, hT₁⟩ := ih
    obtain ⟨ab₂, hb₂, h₂, hT₂⟩ := exists_normalForm_V_mul v E π hπ ab₁ hb₁
    refine ⟨ab₂, hb₂, ?_, fun t ht n => ?_⟩
    · rw [h₂, h₁, ← mul_assoc, pow_succ, mul_comm (V π ^ B)]
    · rw [hT₂ t ht n, hT₁ t ht (n + 1), add_assoc, ← Nat.cast_add]
      have hi : n + 1 + (B : ℤ) = n + ((B + 1 : ℕ) : ℤ) := by push_cast; ring
      have hc : B * (E - t) + (E - t) = (B + 1) * (E - t) := by ring
      rw [hi, hc]

theorem termOrder_C_mul (v : W → ℕ∞) (E t : ℕ) (w : W) (k : ℕ∞) (hw : ∀ c, v (w * c) = k + v c)
    (ab : PowerSeries W × PowerSeries W) (n : ℤ) :
    termOrder v E t (PowerSeries.C w * ab.1, PowerSeries.C w * ab.2) n = termOrder v E t ab n + k := by
  cases n with
  | ofNat i =>
    rw [Int.ofNat_eq_natCast, termOrder_natCast, termOrder_natCast]
    simp only [PowerSeries.coeff_C_mul]
    rw [hw]
    ring
  | negSucc j =>
    rw [termOrder_negSucc, termOrder_negSucc]
    simp only [PowerSeries.coeff_C_mul]
    rw [hw]
    ring

theorem iInf_comp_sub_int (f : ℤ → ℕ∞) (k : ℤ) : (⨅ m : ℤ, f (m - k)) = ⨅ m : ℤ, f m :=
  Equiv.iInf_comp (Equiv.subRight k)

theorem csInf_image_add_int (s : Set ℤ) (hs : s.Nonempty) (hb : BddBelow s) (k : ℤ) :
    sInf ((· + k) '' s) = sInf s + k := by
  have := (OrderIso.addRight k).map_csInf' hs hb
  simpa using this.symm

theorem csSup_image_add_int (s : Set ℤ) (hs : s.Nonempty) (hb : BddAbove s) (k : ℤ) :
    sSup ((· + k) '' s) = sSup s + k := by
  have := (OrderIso.addRight k).map_csSup' hs hb
  simpa using this.symm

theorem enat_add_natCast_right_cancel {a b : ℕ∞} (n : ℕ) (h : a + (n : ℕ∞) = b + (n : ℕ∞)) : a = b := by
  exact ENat.add_left_injective_of_ne_top (ENat.coe_ne_top n) h

end NF
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

end P1Depth
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

section MonomialRescaling
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Depth"

p2m_open_scoped "ModularCurve ModularCurve.UVCrossingModel" in

theorem ModularCurve.UVCrossingModel.dominantIndices_eq_image_add_of_monomial_mul_eq
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (ab' : PowerSeries W × PowerSeries W) (hb' : PowerSeries.constantCoeff ab'.2 = 0)
    (A B c : ℕ)
    (hprod : U (ϖ ^ e) ^ A * V (ϖ ^ e) ^ B * mk (ϖ ^ e) (inU ab.1 + inV ab.2) =
      const (ϖ ^ e) ϖ ^ c * mk (ϖ ^ e) (inU ab'.1 + inV ab'.2))
    (t : ℕ) (ht : t ≤ q * e) :
    dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) t ab' =
      (· + ((A : ℤ) - B)) '' dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) t ab := by
  classical

  have hq0 : (q : ℕ∞) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hv0 : (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) 0 = ⊤ := SlopeLawSol.vq_zero q hq
  have hvmul : ∀ (k : ℕ) (x : W), (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (ϖ ^ k * x) =
      ((q * k : ℕ) : ℕ∞) + (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) x := by
    intro k x
    simp only [IsDiscreteValuationRing.addVal_mul, IsDiscreteValuationRing.addVal_pow,
      IsDiscreteValuationRing.addVal_uniformizer hϖ, nsmul_one, mul_add, Nat.cast_mul]
  have hπ : ∀ x : W, (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (ϖ ^ e * x) =
      ((q * e : ℕ) : ℕ∞) + (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) x := hvmul e

  obtain ⟨ab₁, hb₁, h₁, hT₁⟩ :=
    P1Depth.exists_normalForm_U_pow_mul (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) (ϖ ^ e) hπ ab hb A
  obtain ⟨ab₂, hb₂, h₂, hT₂⟩ :=
    P1Depth.exists_normalForm_V_pow_mul (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) (ϖ ^ e) hπ ab₁ hb₁ B
  have hL : mk (ϖ ^ e) (inU ab₂.1 + inV ab₂.2) =
      mk (ϖ ^ e) (inU (PowerSeries.C (ϖ ^ c) * ab'.1) + inV (PowerSeries.C (ϖ ^ c) * ab'.2)) := by
    rw [h₂, h₁, ← mul_assoc, mul_comm (V (ϖ ^ e) ^ B), hprod, P1Depth.inU_C_mul, P1Depth.inV_C_mul, ← mul_add,
      P1Depth.mk_C_mul, ← constHom_apply, ← constHom_apply, map_pow]

  have hmax : maximalIdeal W = Ideal.span {ϖ} := (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ
  haveI : IsAdicComplete (Ideal.span {ϖ}) W := hmax ▸ (inferInstance : IsAdicComplete (maximalIdeal W) W)
  have hb'' : PowerSeries.constantCoeff (PowerSeries.C (ϖ ^ c) * ab'.2) = 0 := by rw [map_mul, hb', mul_zero]
  obtain ⟨ha₂, hb₂'⟩ := AnnulusNF.normalForm_unique ϖ e he ab₂.1 ab₂.2 _ _ hb₂ hb'' hL

  have hid : ∀ n : ℤ,
      termOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) t ab' n + ((q * c : ℕ) : ℕ∞) =
        termOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) t ab (n - ((A : ℤ) - B)) +
          ((A * t + B * (q * e - t) : ℕ) : ℕ∞) := by
    intro n
    have h := hT₂ t ht n
    rw [hT₁ t ht (n + B), show ab₂ = (PowerSeries.C (ϖ ^ c) * ab'.1, PowerSeries.C (ϖ ^ c) * ab'.2) from Prod.ext ha₂ hb₂',
      P1Depth.termOrder_C_mul _ _ _ (ϖ ^ c) ((q * c : ℕ) : ℕ∞) (hvmul c) ab' n] at h
    rw [h, add_assoc, ← Nat.cast_add, show n + (B : ℤ) - A = n - ((A : ℤ) - B) by ring]

  ext n
  rw [SlopeLawSol.mem_dominantIndices_iff _ hv0 _ _ _ hb', Set.mem_image]
  constructor
  · intro hn
    refine ⟨n - ((A : ℤ) - B), ?_, by show n - ((A : ℤ) - B) + ((A : ℤ) - B) = n; ring⟩
    rw [SlopeLawSol.mem_dominantIndices_iff _ hv0 _ _ _ hb]
    have h1 := congrArg (· + ((q * c : ℕ) : ℕ∞)) hn
    beta_reduce at h1
    rw [hid n, enat_map_iInf_eq_of_monotone (· + ((q * c : ℕ) : ℕ∞)) (fun a b hab => add_le_add hab le_rfl)] at h1
    simp only [hid] at h1
    rw [← enat_map_iInf_eq_of_monotone (· + ((A * t + B * (q * e - t) : ℕ) : ℕ∞)) (fun a b hab => add_le_add hab le_rfl),
      P1Depth.iInf_comp_sub_int (fun m => termOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) t ab m)] at h1
    exact P1Depth.enat_add_natCast_right_cancel _ h1
  · rintro ⟨n', hn', rfl⟩
    rw [SlopeLawSol.mem_dominantIndices_iff _ hv0 _ _ _ hb] at hn'
    refine P1Depth.enat_add_natCast_right_cancel (q * c) ?_
    rw [hid, enat_map_iInf_eq_of_monotone (· + ((q * c : ℕ) : ℕ∞)) (fun a b hab => add_le_add hab le_rfl)]
    simp only [hid]
    rw [← enat_map_iInf_eq_of_monotone (· + ((A * t + B * (q * e - t) : ℕ) : ℕ∞)) (fun a b hab => add_le_add hab le_rfl),
      P1Depth.iInf_comp_sub_int (fun m => termOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) t ab m),
      show n' + ((A : ℤ) - B) - ((A : ℤ) - B) = n' by ring, hn']

p2m_open_scoped "ModularCurve ModularCurve.UVCrossingModel" in

theorem ModularCurve.UVCrossingModel.circleIndexDrop_eq_of_monomial_mul_eq
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (z : UVCrossingModel W (ϖ ^ e)) (hz : z ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habz : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = z)
    (ab' : PowerSeries W × PowerSeries W) (hb' : PowerSeries.constantCoeff ab'.2 = 0)
    (A B c : ℕ)
    (hprod : U (ϖ ^ e) ^ A * V (ϖ ^ e) ^ B * z = const (ϖ ^ e) ϖ ^ c * mk (ϖ ^ e) (inU ab'.1 + inV ab'.2))
    (t : ℕ) (ht1 : 1 ≤ t) (hte : t + 1 ≤ q * e) :
    sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) t ab') =
        sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) t ab) + ((A : ℤ) - B) ∧
      sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) t ab') =
        sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) t ab) + ((A : ℤ) - B) ∧
      circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) t ab' =
        circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) t ab := by
  have hv0 : (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) 0 = ⊤ := SlopeLawSol.vq_zero q hq
  have himg := ModularCurve.UVCrossingModel.dominantIndices_eq_image_add_of_monomial_mul_eq ϖ hϖ e he q hq ab hb ab' hb'
    A B c (habz.symm ▸ hprod) t (by omega)
  have hfin := SlopeLawSol.iInf_termOrder_lt_top (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w)
    (SlopeLawSol.vq_eq_top q) (ϖ ^ e) (q * e) t ab hb (habz.symm ▸ hz)
  have hne := SlopeLawSol.dominantIndices_nonempty (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) hv0 (q * e) t ab hb
  have hbb := SlopeLawSol.dominantIndices_bddBelow (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) hv0 (q * e) t (by omega) ab hb hfin
  have hba := SlopeLawSol.dominantIndices_bddAbove (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) hv0 (q * e) t (by omega) ab hb hfin
  have h1 := P1Depth.csInf_image_add_int _ hne hbb ((A : ℤ) - B)
  have h2 := P1Depth.csSup_image_add_int _ hne hba ((A : ℤ) - B)
  rw [← himg] at h1 h2
  refine ⟨h1, h2, ?_⟩
  simp only [circleIndexDrop, h1, h2]
  congr 1
  ring

end MonomialRescaling
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

open IsLocalRing

namespace P1Arch

section PiLength
variable (R : Type u) [Ring R]

theorem length_pi_fintype (ι : Type v) [Fintype ι] (M : ι → Type u) [∀ i, AddCommGroup (M i)] [∀ i, Module R (M i)] :
    Module.length R (Π i, M i) = ∑ i, Module.length R (M i) := by
  classical
  revert M
  refine Fintype.induction_empty_option (P := fun (α : Type v) [Fintype α] =>
    ∀ (M : α → Type u) [∀ i, AddCommGroup (M i)] [∀ i, Module R (M i)],
      Module.length R (Π i, M i) = ∑ i, Module.length R (M i)) ?_ ?_ ?_ ι
  · intro α β _ e ih M _ _
    letI : Fintype α := Fintype.ofEquiv β e.symm
    have h1 := ih (fun a => M (e a))
    rw [← (LinearEquiv.piCongrLeft R M e).length_eq, h1]
    exact Fintype.sum_equiv e _ _ (fun a => rfl)
  · intro M _ _
    rw [Finset.univ_eq_empty, Finset.sum_empty, Module.length_eq_zero_iff]
    infer_instance
  · intro α _ ih M _ _
    rw [(LinearEquiv.piOptionEquivProd R).length_eq, Module.length_prod, ih (fun a => M (some a)),
      Fintype.sum_option]

end PiLength
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

section DVR
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

theorem length_quotient_uniformizer' (ϖ : W) (hϖ : Irreducible ϖ) :
    Module.length W (W ⧸ (Ideal.span {ϖ} : Ideal W)) = 1 := by
  rw [Module.length_eq_one_iff, isSimpleModule_iff_quot_maximal]
  refine ⟨Ideal.span {ϖ}, ?_, ⟨LinearEquiv.refl W _⟩⟩
  rw [← (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ]
  exact IsLocalRing.maximalIdeal.isMaximal W

noncomputable def mulQuotW (x y : W) : (W ⧸ (Ideal.span {y} : Ideal W)) →ₗ[W] (W ⧸ (Ideal.span {x * y} : Ideal W)) :=
  Submodule.mapQ (Ideal.span {y}) (Ideal.span {x * y}) (LinearMap.mulLeft W x) (by
    intro z hz
    rw [Submodule.mem_comap]
    obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp hz
    exact Ideal.mem_span_singleton'.mpr ⟨c, by simp [LinearMap.mulLeft_apply]; ring⟩)

theorem mulQuotW_mk (x y r : W) :
    mulQuotW x y (Ideal.Quotient.mk _ r) = Ideal.Quotient.mk _ (x * r) := rfl

noncomputable def projQuotW (x y : W) : (W ⧸ (Ideal.span {x * y} : Ideal W)) →ₗ[W] (W ⧸ (Ideal.span {x} : Ideal W)) :=
  Submodule.mapQ (Ideal.span {x * y}) (Ideal.span {x}) LinearMap.id (by
    intro z hz
    rw [Submodule.mem_comap, LinearMap.id_apply]
    obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp hz
    exact Ideal.mem_span_singleton'.mpr ⟨c * y, by ring⟩)

theorem projQuotW_mk (x y r : W) : projQuotW x y (Ideal.Quotient.mk _ r) = Ideal.Quotient.mk _ r := rfl

theorem length_quotient_span_pow_uniformizer (ϖ : W) (hϖ : Irreducible ϖ) (n : ℕ) :
    Module.length W (W ⧸ (Ideal.span {ϖ ^ n} : Ideal W)) = n := by
  induction n with
  | zero =>
    rw [pow_zero, Ideal.span_singleton_one, Nat.cast_zero, Module.length_eq_zero_iff]
    refine ⟨fun a b => ?_⟩
    obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective a
    obtain ⟨y, rfl⟩ := Ideal.Quotient.mk_surjective b
    exact (Ideal.Quotient.eq).mpr (Submodule.mem_top)
  | succ n ih =>

    have hinj : Function.Injective (mulQuotW ϖ (ϖ ^ n)) := by
      rw [injective_iff_map_eq_zero]
      intro z hz
      obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective z
      rw [mulQuotW_mk, Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton] at hz
      rw [Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton]
      exact (mul_dvd_mul_iff_left hϖ.ne_zero).mp hz
    have hsurj : Function.Surjective (projQuotW ϖ (ϖ ^ n)) := by
      intro z
      obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective z
      exact ⟨Ideal.Quotient.mk _ r, rfl⟩
    have hex : Function.Exact (mulQuotW ϖ (ϖ ^ n)) (projQuotW ϖ (ϖ ^ n)) := by
      intro z
      obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective z
      rw [projQuotW_mk, Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton]
      constructor
      · rintro ⟨c, rfl⟩
        exact ⟨Ideal.Quotient.mk _ c, by rw [mulQuotW_mk]⟩
      · rintro ⟨w, hw⟩
        obtain ⟨c, rfl⟩ := Ideal.Quotient.mk_surjective w
        rw [mulQuotW_mk, Ideal.Quotient.mk_eq_mk_iff_sub_mem, Ideal.mem_span_singleton] at hw
        obtain ⟨d, hd⟩ := hw
        exact ⟨c - ϖ ^ n * d, by linear_combination -hd⟩
    have h := Module.length_eq_add_of_exact (mulQuotW ϖ (ϖ ^ n)) (projQuotW ϖ (ϖ ^ n)) hinj hsurj hex
    rw [pow_succ', h, ih, length_quotient_uniformizer' ϖ hϖ, Nat.cast_succ]

theorem length_quotient_span_singleton (ϖ : W) (hϖ : Irreducible ϖ) (a : W) (ha : a ≠ 0) :
    Module.length W (W ⧸ (Ideal.span {a} : Ideal W)) = IsDiscreteValuationRing.addVal W a := by
  obtain ⟨n, u, rfl⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible ha hϖ
  have hspan : (Ideal.span {(u : W) * ϖ ^ n} : Ideal W) = Ideal.span {ϖ ^ n} :=
    Ideal.span_singleton_eq_span_singleton.mpr ⟨u⁻¹, by rw [mul_comm, ← mul_assoc, Units.inv_mul, one_mul]⟩
  rw [hspan, length_quotient_span_pow_uniformizer ϖ hϖ, IsDiscreteValuationRing.addVal_mul,
    IsDiscreteValuationRing.addVal_pow, IsDiscreteValuationRing.addVal_uniformizer hϖ,
    (IsDiscreteValuationRing.addVal_eq_zero_iff).mpr u.isUnit, zero_add, nsmul_eq_mul, mul_one]

omit [IsDomain W] [IsDiscreteValuationRing W] in
theorem addVal_prod' {ι : Type v} (s : Finset ι) (f : ι → W) [IsDomain W] [IsDiscreteValuationRing W] :
    IsDiscreteValuationRing.addVal W (∏ i ∈ s, f i) = ∑ i ∈ s, IsDiscreteValuationRing.addVal W (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => rw [Finset.prod_insert ha, Finset.sum_insert ha, IsDiscreteValuationRing.addVal_mul, ih]

theorem length_quotient_span_singleton_eq_addVal_norm (ϖ : W) (hϖ : Irreducible ϖ)
    (O : Type u) [CommRing O] [IsDomain O] [Algebra W O] [Module.Free W O] [Module.Finite W O]
    (x : O) (hx : x ≠ 0) :
    Module.length W (O ⧸ Ideal.span {x}) = IsDiscreteValuationRing.addVal W (Algebra.norm W x) := by
  classical
  letI := Module.Free.ChooseBasisIndex.fintype W O
  let b := Module.Free.chooseBasis W O
  have hI : (Ideal.span {x} : Ideal O) ≠ ⊥ := by
    rw [Ne, Ideal.span_singleton_eq_bot]; exact hx
  obtain ⟨w, hw⟩ := associated_norm_prod_smith b hx
  have hv : IsDiscreteValuationRing.addVal W (Algebra.norm W x) =
      IsDiscreteValuationRing.addVal W (∏ i, Ideal.smithCoeffs b (Ideal.span {x}) hI i) := by
    rw [← hw, IsDiscreteValuationRing.addVal_mul, (IsDiscreteValuationRing.addVal_eq_zero_iff).mpr w.isUnit, add_zero]
  rw [(Ideal.quotientEquivPiSpan (Ideal.span {x}) b hI).length_eq, length_pi_fintype, hv, addVal_prod']
  exact Finset.sum_congr rfl fun i _ =>
    length_quotient_span_singleton ϖ hϖ _ (Ideal.smithCoeffs_ne_zero b _ hI i)

end DVR
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace P1Arch
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing Polynomial"
open scoped TensorProduct

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

def IsPureSlope (r : ℕ) (n : W) (d : ℕ) (f : Polynomial W) : Prop :=
  f.Monic ∧ f.natDegree = d ∧
    (∀ i : ℕ, i ≤ d → ((d - i : ℕ) : ℕ∞) * IsDiscreteValuationRing.addVal W n ≤
      (r : ℕ∞) * IsDiscreteValuationRing.addVal W (f.coeff i)) ∧
    ((d : ℕ∞) * IsDiscreteValuationRing.addVal W n = (r : ℕ∞) * IsDiscreteValuationRing.addVal W (f.coeff 0))

section HcHead
variable [IsAdicComplete (maximalIdeal W) W]
variable (W)
variable (R : Type u) [CommRing R] [Algebra W R] (x u : R)
noncomputable def rankQuot (P : PrimeSpectrum R) : ℕ := Module.finrank W (R ⧸ P.asIdeal)
noncomputable def normU (P : PrimeSpectrum R) : W := Algebra.norm W (Ideal.Quotient.mk P.asIdeal u)
variable {W}
noncomputable def lenAt (P : PrimeSpectrum R) : ℕ :=
  (Module.length (Localization.AtPrime P.asIdeal) (LocalizedModule P.asIdeal.primeCompl (R ⧸ Ideal.span {x}))).toNat

theorem charpoly_mulLeft_eq_finprod_pureSlope
    [Module.Free W (R ⧸ Ideal.span {x})] [Module.Finite W (R ⧸ Ideal.span {x})]
    [Module.Finite (FractionRing W) (TensorProduct W (FractionRing W) (R ⧸ Ideal.span {x}))]
    (hff : ∀ P : PrimeSpectrum R, Ideal.span {x} ≤ P.asIdeal →
      Disjoint (↑(Algebra.algebraMapSubmonoid R (nonZeroDivisors W)) : Set R) ↑P.asIdeal →
        Module.Finite W (R ⧸ P.asIdeal) ∧ Module.Free W (R ⧸ P.asIdeal)) :
    ∃ χP : PrimeSpectrum R → Polynomial W,
      (∀ P : PrimeSpectrum R, Ideal.span {x} ≤ P.asIdeal →
        Disjoint (↑(Algebra.algebraMapSubmonoid R (nonZeroDivisors W)) : Set R) ↑P.asIdeal →
          IsPureSlope (rankQuot W R P) (normU W R u P) (rankQuot W R P * lenAt R x P) (χP P)) ∧
      (LinearMap.mulLeft W (Ideal.Quotient.mk (Ideal.span {x}) u)).charpoly =
        ∏ᶠ (P : PrimeSpectrum R) (_ : P ∈ {P : PrimeSpectrum R | Ideal.span {x} ≤ P.asIdeal ∧
            Disjoint (↑(Algebra.algebraMapSubmonoid R (nonZeroDivisors W)) : Set R) ↑P.asIdeal}), χP P ∧
      Module.finrank W (R ⧸ Ideal.span {x}) =
        ∑ᶠ (P : PrimeSpectrum R) (_ : P ∈ {P : PrimeSpectrum R | Ideal.span {x} ≤ P.asIdeal ∧
            Disjoint (↑(Algebra.algebraMapSubmonoid R (nonZeroDivisors W)) : Set R) ↑P.asIdeal}),
          rankQuot W R P * lenAt R x P := by
  exact IsDiscreteValuationRing.charpoly_mulLeft_quotient_eq_finprod_single_slope R x u hff

theorem length_localizedModule_quotient_lt_top
    [Module.Finite W (R ⧸ Ideal.span {x})]
    (P : PrimeSpectrum R) (hxP : Ideal.span {x} ≤ P.asIdeal)
    (hdisj : Disjoint (↑(Algebra.algebraMapSubmonoid R (nonZeroDivisors W)) : Set R) ↑P.asIdeal) :
    Module.length (Localization.AtPrime P.asIdeal) (LocalizedModule P.asIdeal.primeCompl (R ⧸ Ideal.span {x})) < ⊤ := by
  haveI : Module.Finite (FractionRing W) ((FractionRing W) ⊗[W] (R ⧸ Ideal.span {x})) :=
    Module.Finite.base_change W (FractionRing W) (R ⧸ Ideal.span {x})
  obtain ⟨𝔪, h𝔪⟩ := mem_range_primeOfMax (W := W) R (Ideal.span {x}) P hxP hdisj
  subst h𝔪
  letI : Algebra (R ⧸ Ideal.span {x}) ((FractionRing W) ⊗[W] (R ⧸ Ideal.span {x})) := Algebra.TensorProduct.rightAlgebra
  haveI : IsLocalization (Algebra.algebraMapSubmonoid (R ⧸ Ideal.span {x}) (nonZeroDivisors W))
      ((FractionRing W) ⊗[W] (R ⧸ Ideal.span {x})) := IsLocalization.tensorRight (FractionRing W) (nonZeroDivisors W)
  haveI := 𝔪.isMaximal.isPrime
  haveI : IsArtinianRing ((FractionRing W) ⊗[W] (R ⧸ Ideal.span {x})) := IsArtinianRing.of_finite (FractionRing W) _
  have h2 : Module.length (Localization.AtPrime (primeOfMax R (Ideal.span {x}) 𝔪).asIdeal)
      (LocalizedModule (primeOfMax R (Ideal.span {x}) 𝔪).asIdeal.primeCompl (R ⧸ Ideal.span {x})) =
      Module.length (Localization.AtPrime 𝔪.asIdeal) (Localization.AtPrime 𝔪.asIdeal) := by
    rw [length_localization_atPrime_eq_of_isLocalization (R ⧸ Ideal.span {x})
      (Algebra.algebraMapSubmonoid (R ⧸ Ideal.span {x}) (nonZeroDivisors W)) ((FractionRing W) ⊗[W] (R ⧸ Ideal.span {x}))
      𝔪.asIdeal]
    exact length_localizedModule_quotient_eq_length_localization R (Ideal.span {x}) _
  rw [h2, lt_top_iff_ne_top]
  exact Module.length_ne_top (R := Localization.AtPrime 𝔪.asIdeal) (M := Localization.AtPrime 𝔪.asIdeal)
end HcHead
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete UVCrossingModel.range_chartHom_eq_fixedSubring UVCrossingModel.exists_mem_fixedSubring_eq_add_mul_U UVCrossingModel.chartHom_C UVCrossingModel.isNoetherianRing UVCrossingModel.free_finite_finrank_quotient_span_of_isUnit_coeff UVCrossingModel.sInf_dominantIndices_mul_and_sSup_dominantIndices_mul"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V const constHom constHom_apply mk_surjective crossingSwap crossingSwap_mk S D fixedSubring mem_fixedSubring_iff inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop chartHom isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete range_chartHom_eq_fixedSubring exists_mem_fixedSubring_eq_add_mul_U chartHom_C isNoetherianRing free_finite_finrank_quotient_span_of_isUnit_coeff gaussOrder_mul gaussOrder_mul_scale exists_forall_factorial_dvd_sInf_dominantIndices_mem_succ gaussOrder_succ_sub_eq_sInf_dominantIndices gaussOrder_sub_pred_eq_sSup_dominantIndices sInf_dominantIndices_mul_and_sSup_dominantIndices_mul setOf_horizontal_mem_finite exists_sInf_sSup_dominantIndices_charpoly_eq_add"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale"

section UPoly

open Polynomial

variable {W : Type u} [CommRing W]

theorem inV_zero : inV (0 : PowerSeries W) = 0 := by
  ext d; rw [coeff_inV]; simp

theorem inU_coe_polynomial (p : W[X]) :
    inU (p : PowerSeries W) = aeval (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) p := by
  classical
  ext d
  rw [coeff_inU, Polynomial.coeff_coe, aeval_eq_sum_range, map_sum]
  simp only [map_smul, MvPowerSeries.coeff_X_pow, smul_eq_mul, mul_ite, mul_one, mul_zero]
  by_cases h1 : d 1 = 0
  · rw [if_pos h1]
    have hd : ∀ i, (d = Finsupp.single 0 i ↔ d 0 = i) := by
      intro i
      constructor
      · rintro rfl; simp
      · intro h; ext k; fin_cases k <;> simp [h, h1]
    simp_rw [hd]
    rw [Finset.sum_ite_eq]
    split_ifs with hmem
    · rfl
    · rw [Finset.mem_range, not_lt] at hmem
      exact coeff_eq_zero_of_natDegree_lt (show p.natDegree < d 0 by omega)
  · rw [if_neg h1]
    symm
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [if_neg]
    rintro rfl
    simp at h1

theorem mk_normalForm_polynomial (π : W) (p : W[X]) :
    mk π (inU (p : PowerSeries W) + inV (0 : PowerSeries W)) = aeval (U π) p := by
  rw [inV_zero, add_zero, inU_coe_polynomial]
  change Ideal.Quotient.mkₐ W _ (aeval (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) p) =
    aeval (Ideal.Quotient.mkₐ W _ (MvPowerSeries.X 0)) p
  rw [aeval_algHom_apply]

theorem termOrder_polynomial_natCast (v : W → ℕ∞) (E t : ℕ) (p : W[X]) (i : ℕ) :
    termOrder v E t ((p : PowerSeries W), 0) (i : ℤ) = v (p.coeff i) + ((i * t : ℕ) : ℕ∞) := by
  rw [termOrder_natCast, Polynomial.coeff_coe]

theorem termOrder_polynomial_negSucc (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (p : W[X]) (j : ℕ) :
    termOrder v E t ((p : PowerSeries W), 0) (Int.negSucc j) = ⊤ := by
  rw [termOrder_negSucc]
  simp [hv0]

theorem termOrder_polynomial_of_natDegree_lt (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (p : W[X]) (i : ℕ)
    (hi : p.natDegree < i) : termOrder v E t ((p : PowerSeries W), 0) (i : ℤ) = ⊤ := by
  rw [termOrder_polynomial_natCast, coeff_eq_zero_of_natDegree_lt hi, hv0, top_add]

variable [IsDomain W] [IsDiscreteValuationRing W]

end UPoly
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

section PureSlope

open Polynomial IsDiscreteValuationRing

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]
variable {r : ℕ} {N : W} {d : ℕ} {p : W[X]}

theorem termOrder_vq_polynomial (q E t : ℕ) (p : W[X]) (i : ℕ) :
    termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) (i : ℤ) = (q : ℕ∞) * addVal W (p.coeff i) + ((i * t : ℕ) : ℕ∞) :=
  termOrder_polynomial_natCast _ E t p i

theorem termOrder_pure_natDegree (hp : P1Arch.IsPureSlope r N d p) (q E t : ℕ) :
    termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) (d : ℤ) = ((d * t : ℕ) : ℕ∞) := by
  rw [termOrder_vq_polynomial]
  have : p.coeff d = 1 := by rw [← hp.2.1]; exact hp.1
  rw [this, addVal_one, mul_zero, zero_add]

theorem termOrder_pure_cases (hp : P1Arch.IsPureSlope r N d p) {ν : ℕ} (hν : addVal W N = ν)
    (q : ℕ) (hq : 1 ≤ q) (E t i : ℕ) (hi : i ≤ d) :
    termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) (i : ℤ) = ⊤ ∨
      ∃ w : ℕ, termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) (i : ℤ) = ((q * w + i * t : ℕ) : ℕ∞) ∧
        (d - i) * ν ≤ r * w := by
  rw [termOrder_vq_polynomial]
  by_cases hc : p.coeff i = 0
  · left
    have hq0 : (q : ℕ∞) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    have hqtop : (q : ℕ∞) * ⊤ = ⊤ := WithTop.mul_top hq0
    rw [hc, addVal_zero, hqtop, top_add]
  · right
    obtain ⟨w, hw⟩ := ENat.ne_top_iff_exists.mp (fun h => hc (addVal_eq_top_iff.mp h))
    refine ⟨w, by rw [← hw]; push_cast; ring, ?_⟩
    have := hp.2.2.1 i hi
    rw [hν, ← hw] at this
    exact_mod_cast this

theorem termOrder_pure_zero (hp : P1Arch.IsPureSlope r N d p) {ν : ℕ} (hν : addVal W N = ν) (hr : 1 ≤ r)
    (q E t : ℕ) :
    ∃ w₀ : ℕ, termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) ((0 : ℕ) : ℤ) = ((q * w₀ : ℕ) : ℕ∞) ∧ r * w₀ = d * ν := by
  rw [termOrder_vq_polynomial]
  have h0 := hp.2.2.2
  rw [hν] at h0
  have hfin : addVal W (p.coeff 0) ≠ ⊤ := by
    intro htop
    have hr0 : (r : ℕ∞) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    have hrtop : (r : ℕ∞) * ⊤ = ⊤ := WithTop.mul_top hr0
    rw [htop, hrtop] at h0
    exact WithTop.natCast_ne_top (d * ν) (by exact_mod_cast h0)
  obtain ⟨w₀, hw⟩ := ENat.ne_top_iff_exists.mp hfin
  refine ⟨w₀, by rw [← hw]; push_cast; ring, ?_⟩
  rw [← hw] at h0
  have : ((d * ν : ℕ) : ℕ∞) = ((r * w₀ : ℕ) : ℕ∞) := by push_cast; exact h0
  exact_mod_cast this.symm

theorem min_termOrder_le_of_pure (hp : P1Arch.IsPureSlope r N d p) (hN : N ≠ 0) (hr : 1 ≤ r)
    (q : ℕ) (hq : 1 ≤ q) (E t : ℕ) (n : ℤ) :
    min (termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) ((0 : ℕ) : ℤ))
        (termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) (d : ℤ)) ≤
      termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) n := by
  obtain ⟨ν, hν⟩ := ENat.ne_top_iff_exists.mp (fun h => hN (addVal_eq_top_iff.mp h))
  have hν' : addVal W N = ν := hν.symm
  obtain ⟨w₀, h0, hw₀⟩ := termOrder_pure_zero hp hν' hr q E t
  have hd := termOrder_pure_natDegree hp q E t
  cases n with
  | negSucc j => rw [termOrder_polynomial_negSucc _ (SlopeLawSol.vq_zero q hq)]; exact le_top
  | ofNat i =>
    rw [Int.ofNat_eq_natCast]
    by_cases hi : i ≤ d
    · rcases termOrder_pure_cases hp hν' q hq E t i hi with htop | ⟨w, hw, hpur⟩
      · rw [htop]; exact le_top
      · rw [h0, hd, hw]
        obtain ⟨k, rfl⟩ : ∃ k, d = i + k := ⟨d - i, by omega⟩
        rw [Nat.add_sub_cancel_left] at hpur
        by_cases hcase : q * ν ≤ r * t
        · apply min_le_of_left_le
          have h1 : q * (k * ν) ≤ q * (r * w) := Nat.mul_le_mul_left q hpur
          have h2 : i * (q * ν) ≤ i * (r * t) := Nat.mul_le_mul_left i hcase
          have : r * (q * w₀) ≤ r * (q * w + i * t) := by nlinarith
          exact_mod_cast Nat.le_of_mul_le_mul_left this (by omega)
        · apply min_le_of_right_le
          push Not at hcase
          have h1 : q * (k * ν) ≤ q * (r * w) := Nat.mul_le_mul_left q hpur
          have h2 : k * (r * t) ≤ k * (q * ν) := Nat.mul_le_mul_left k hcase.le
          have : r * ((i + k) * t) ≤ r * (q * w + i * t) := by nlinarith
          exact_mod_cast Nat.le_of_mul_le_mul_left this (by omega)
    · rw [termOrder_polynomial_of_natDegree_lt _ (SlopeLawSol.vq_zero q hq) E t p i (by rw [hp.2.1]; omega)]
      exact le_top

theorem iInf_termOrder_pure (hp : P1Arch.IsPureSlope r N d p) (hN : N ≠ 0) (hr : 1 ≤ r)
    (q : ℕ) (hq : 1 ≤ q) (E t : ℕ) :
    (⨅ n : ℤ, termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) n) =
      min (termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) ((0 : ℕ) : ℤ))
        (termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) (d : ℤ)) :=
  le_antisymm (le_min (iInf_le _ _) (iInf_le _ _)) (le_iInf (min_termOrder_le_of_pure hp hN hr q hq E t))

theorem mem_dominantIndices_pure_iff (hp : P1Arch.IsPureSlope r N d p) (hN : N ≠ 0) (hr : 1 ≤ r)
    (q : ℕ) (hq : 1 ≤ q) (E t : ℕ) (n : ℤ) :
    n ∈ dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) ↔
      termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) n =
        min (termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) ((0 : ℕ) : ℤ))
          (termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) (d : ℤ)) := by
  rw [mem_dominantIndices_iff _ (SlopeLawSol.vq_zero q hq) E t _ (map_zero _), iInf_termOrder_pure hp hN hr q hq E t]

theorem mem_Icc_of_mem_dominantIndices_pure (hp : P1Arch.IsPureSlope r N d p) (hN : N ≠ 0) (hr : 1 ≤ r)
    (q : ℕ) (hq : 1 ≤ q) (E t : ℕ) (n : ℤ) (hn : n ∈ dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0)) :
    0 ≤ n ∧ n ≤ d := by
  rw [mem_dominantIndices_pure_iff hp hN hr q hq E t] at hn
  have hfin : termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) n < ⊤ := by
    rw [hn]
    exact lt_of_le_of_lt (min_le_right _ _) (by rw [termOrder_pure_natDegree hp]; exact WithTop.coe_lt_top _)
  cases n with
  | negSucc j => rw [termOrder_polynomial_negSucc _ (SlopeLawSol.vq_zero q hq)] at hfin; exact absurd hfin (lt_irrefl _)
  | ofNat i =>
    rw [Int.ofNat_eq_natCast] at hfin ⊢
    refine ⟨by omega, ?_⟩
    by_contra h
    rw [termOrder_polynomial_of_natDegree_lt _ (SlopeLawSol.vq_zero q hq) E t p i (by rw [hp.2.1]; omega)] at hfin
    exact lt_irrefl _ hfin

theorem dominantIndices_polynomial_pure (hp : P1Arch.IsPureSlope r N d p) (hN : N ≠ 0) (hr : 1 ≤ r)
    (q : ℕ) (hq : 1 ≤ q) (E t : ℕ) :
    ((((t * r : ℕ) : ℕ∞) = (q : ℕ∞) * addVal W N) →
        ((0 : ℕ) : ℤ) ∈ dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) ∧
          (d : ℤ) ∈ dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0)) ∧
    ((((t * r : ℕ) : ℕ∞) < (q : ℕ∞) * addVal W N) →
        dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) = {(d : ℤ)}) ∧
    (((q : ℕ∞) * addVal W N < ((t * r : ℕ) : ℕ∞)) →
        dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) = {((0 : ℕ) : ℤ)}) := by
  obtain ⟨ν, hν⟩ := ENat.ne_top_iff_exists.mp (fun h => hN (addVal_eq_top_iff.mp h))
  have hν' : addVal W N = ν := hν.symm
  obtain ⟨w₀, h0, hw₀⟩ := termOrder_pure_zero hp hν' hr q E t
  have hd := termOrder_pure_natDegree hp q E t
  set D := dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) with hD
  have hmem := mem_dominantIndices_pure_iff hp hN hr q hq E t
  have hIcc := mem_Icc_of_mem_dominantIndices_pure hp hN hr q hq E t

  have hdom : ∀ n ∈ D, ∃ i : ℕ, n = (i : ℤ) ∧ i ≤ d ∧ ∃ w : ℕ, (d - i) * ν ≤ r * w ∧
      q * w + i * t ≤ q * w₀ ∧ q * w + i * t ≤ d * t := by
    intro n hn
    obtain ⟨h0n, hnd⟩ := hIcc n hn
    rw [hD, hmem] at hn
    obtain ⟨i, rfl⟩ : ∃ i : ℕ, n = (i : ℤ) := ⟨n.toNat, (Int.toNat_of_nonneg h0n).symm⟩
    have hid : i ≤ d := by exact_mod_cast hnd
    refine ⟨i, rfl, hid, ?_⟩
    rcases termOrder_pure_cases hp hν' q hq E t i hid with htop | ⟨w, hw, hpur⟩
    · exfalso
      have : min (termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) ((0 : ℕ) : ℤ))
          (termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) (d : ℤ)) < ⊤ :=
        lt_of_le_of_lt (min_le_right _ _) (by rw [hd]; exact WithTop.coe_lt_top _)
      rw [← hn, htop] at this
      exact lt_irrefl _ this
    · refine ⟨w, hpur, ?_, ?_⟩
      · have := (hn.le.trans (min_le_left _ _))
        rw [hw, h0] at this
        exact_mod_cast this
      · have := (hn.le.trans (min_le_right _ _))
        rw [hw, hd] at this
        exact_mod_cast this
  refine ⟨fun heq => ?_, fun hlt => ?_, fun hgt => ?_⟩
  ·
    rw [hν', ← Nat.cast_mul, Nat.cast_inj] at heq
    have h0d : termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) ((0 : ℕ) : ℤ) =
        termOrder (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0) (d : ℤ) := by
      rw [h0, hd, Nat.cast_inj]
      apply Nat.eq_of_mul_eq_mul_left (show 0 < r by omega)
      calc r * (q * w₀) = q * (r * w₀) := by ring
        _ = q * (d * ν) := by rw [hw₀]
        _ = d * (q * ν) := by ring
        _ = d * (t * r) := by rw [heq]
        _ = r * (d * t) := by ring
    exact ⟨by rw [hD, hmem, h0d, min_self], by rw [hD, hmem, h0d, min_self]⟩
  ·
    rw [hν', ← Nat.cast_mul, Nat.cast_lt] at hlt
    refine Set.eq_singleton_iff_unique_mem.mpr ⟨?_, fun n hn => ?_⟩
    · rw [hD, hmem, min_eq_right]
      rw [h0, hd, Nat.cast_le]
      refine Nat.le_of_mul_le_mul_left ?_ (show 0 < r by omega)
      calc r * (d * t) = d * (t * r) := by ring
        _ ≤ d * (q * ν) := Nat.mul_le_mul_left d hlt.le
        _ = q * (r * w₀) := by rw [hw₀]; ring
        _ = r * (q * w₀) := by ring
    · obtain ⟨i, rfl, hid, w, hpur, -, hle⟩ := hdom n hn
      rcases hid.eq_or_lt with rfl | hlt'
      · rfl
      · exfalso
        obtain ⟨k, rfl⟩ : ∃ k, d = i + k := ⟨d - i, by omega⟩
        rw [Nat.add_sub_cancel_left] at hpur
        have hk : 1 ≤ k := by omega
        have h1 : q * (k * ν) ≤ q * (r * w) := Nat.mul_le_mul_left q hpur
        have h2 : k * (t * r) < k * (q * ν) := (Nat.mul_lt_mul_left (by omega)).mpr hlt
        have h3 : r * (q * w + i * t) ≤ r * ((i + k) * t) := Nat.mul_le_mul_left r hle
        nlinarith
  ·
    rw [hν', ← Nat.cast_mul, Nat.cast_lt] at hgt
    refine Set.eq_singleton_iff_unique_mem.mpr ⟨?_, fun n hn => ?_⟩
    · rw [hD, hmem, min_eq_left]
      rw [h0, hd, Nat.cast_le]
      refine Nat.le_of_mul_le_mul_left ?_ (show 0 < r by omega)
      calc r * (q * w₀) = q * (r * w₀) := by ring
        _ = d * (q * ν) := by rw [hw₀]; ring
        _ ≤ d * (t * r) := Nat.mul_le_mul_left d hgt.le
        _ = r * (d * t) := by ring
    · obtain ⟨i, rfl, hid, w, hpur, hle, -⟩ := hdom n hn
      rcases Nat.eq_zero_or_pos i with rfl | hpos
      · rfl
      · exfalso
        obtain ⟨k, rfl⟩ : ∃ k, d = i + k := ⟨d - i, by omega⟩
        rw [Nat.add_sub_cancel_left] at hpur
        have h1 : q * (k * ν) ≤ q * (r * w) := Nat.mul_le_mul_left q hpur
        have h2 : i * (q * ν) < i * (t * r) := (Nat.mul_lt_mul_left hpos).mpr hgt
        have h3 : r * (q * w + i * t) ≤ r * (q * w₀) := Nat.mul_le_mul_left r hle
        have h4 : r * (q * w₀) = q * ((i + k) * ν) := by
          calc r * (q * w₀) = q * (r * w₀) := by ring
            _ = q * ((i + k) * ν) := by rw [hw₀]
        nlinarith

theorem sInf_sSup_dominantIndices_polynomial_pure_at (hp : P1Arch.IsPureSlope r N d p) (hN : N ≠ 0) (hr : 1 ≤ r)
    (q : ℕ) (hq : 1 ≤ q) (E t : ℕ) (h : ((t * r : ℕ) : ℕ∞) = (q : ℕ∞) * IsDiscreteValuationRing.addVal W N) :
    sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) E t ((p : PowerSeries W), 0)) = 0 ∧
      sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) E t ((p : PowerSeries W), 0)) = d := by
  change sInf (dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0)) = 0 ∧
    sSup (dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0)) = d
  obtain ⟨hmem0, hmemd⟩ := (dominantIndices_polynomial_pure hp hN hr q hq E t).1 h
  have hIcc := mem_Icc_of_mem_dominantIndices_pure hp hN hr q hq E t
  exact ⟨le_antisymm (csInf_le ⟨0, fun n hn => (hIcc n hn).1⟩ hmem0) (le_csInf ⟨_, hmem0⟩ fun n hn => (hIcc n hn).1),
    le_antisymm (csSup_le ⟨_, hmemd⟩ fun n hn => (hIcc n hn).2) (le_csSup ⟨d, fun n hn => (hIcc n hn).2⟩ hmemd)⟩

theorem sInf_sSup_dominantIndices_polynomial_pure_below (hp : P1Arch.IsPureSlope r N d p) (hN : N ≠ 0) (hr : 1 ≤ r)
    (q : ℕ) (hq : 1 ≤ q) (E t : ℕ) (h : ((t * r : ℕ) : ℕ∞) < (q : ℕ∞) * IsDiscreteValuationRing.addVal W N) :
    sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) E t ((p : PowerSeries W), 0)) = d ∧
      sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) E t ((p : PowerSeries W), 0)) = d := by
  change sInf (dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0)) = d ∧
    sSup (dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0)) = d
  rw [(dominantIndices_polynomial_pure hp hN hr q hq E t).2.1 h, csInf_singleton, csSup_singleton]
  exact ⟨rfl, rfl⟩

theorem sInf_sSup_dominantIndices_polynomial_pure_above (hp : P1Arch.IsPureSlope r N d p) (hN : N ≠ 0) (hr : 1 ≤ r)
    (q : ℕ) (hq : 1 ≤ q) (E t : ℕ) (h : (q : ℕ∞) * IsDiscreteValuationRing.addVal W N < ((t * r : ℕ) : ℕ∞)) :
    sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) E t ((p : PowerSeries W), 0)) = 0 ∧
      sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) E t ((p : PowerSeries W), 0)) = 0 := by
  change sInf (dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0)) = 0 ∧
    sSup (dominantIndices (SlopeLawSol.vq W q) E t ((p : PowerSeries W), 0)) = 0
  rw [(dominantIndices_polynomial_pure hp hN hr q hq E t).2.2 h, csInf_singleton, csSup_singleton]
  exact ⟨rfl, rfl⟩

theorem circleIndexDrop_polynomial_pure (hp : P1Arch.IsPureSlope r N d p) (hN : N ≠ 0) (hr : 1 ≤ r)
    (q : ℕ) (hq : 1 ≤ q) (E t : ℕ) :
    circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) E t ((p : PowerSeries W), 0) =
      if ((t * r : ℕ) : ℕ∞) = (q : ℕ∞) * IsDiscreteValuationRing.addVal W N then d else 0 := by
  rw [circleIndexDrop]
  split_ifs with h
  · obtain ⟨h1, h2⟩ := sInf_sSup_dominantIndices_polynomial_pure_at hp hN hr q hq E t h
    rw [h1, h2]; simp
  · rcases lt_or_gt_of_ne h with hlt | hgt
    · obtain ⟨h1, h2⟩ := sInf_sSup_dominantIndices_polynomial_pure_below hp hN hr q hq E t hlt
      rw [h1, h2]; simp
    · obtain ⟨h1, h2⟩ := sInf_sSup_dominantIndices_polynomial_pure_above hp hN hr q hq E t hgt
      rw [h1, h2]; simp

end PureSlope
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

section Nonvanishing

open Polynomial AnnulusNF

variable {W : Type u} [CommRing W]

theorem inU_zero : inU (0 : PowerSeries W) = 0 := by
  ext d; rw [coeff_inU]; simp

theorem U_mul_V_eq_const_pow (ϖ : W) (e : ℕ) : U (ϖ ^ e) * V (ϖ ^ e) = const (ϖ ^ e) ϖ ^ e := by
  have h1 : U (ϖ ^ e) * V (ϖ ^ e) = const (ϖ ^ e) (ϖ ^ e) := by
    change mk _ _ * mk _ _ = mk _ _
    rw [← map_mul]
    change Ideal.Quotient.mk _ _ = Ideal.Quotient.mk _ _
    exact Ideal.Quotient.eq.mpr (Ideal.subset_span rfl)
  rw [h1, ← constHom_apply, map_pow, constHom_apply]

theorem U_not_mem_of_const_not_mem (ϖ : W) (e : ℕ) (P : Ideal (UVCrossingModel W (ϖ ^ e))) [hP : P.IsPrime]
    (hc : const (ϖ ^ e) ϖ ∉ P) : U (ϖ ^ e) ∉ P := fun hU =>
  hc (hP.mem_of_pow_mem e (by rw [← U_mul_V_eq_const_pow]; exact P.mul_mem_right _ hU))

theorem V_not_mem_of_const_not_mem (ϖ : W) (e : ℕ) (P : Ideal (UVCrossingModel W (ϖ ^ e))) [hP : P.IsPrime]
    (hc : const (ϖ ^ e) ϖ ∉ P) : V (ϖ ^ e) ∉ P := fun hV =>
  hc (hP.mem_of_pow_mem e (by rw [← U_mul_V_eq_const_pow]; exact P.mul_mem_left _ hV))

variable [IsDomain W] [IsDiscreteValuationRing W]

theorem aeval_U_ne_zero_of_monic [IsAdicComplete (maximalIdeal W) W] (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (p : W[X]) (hp : p.Monic) : aeval (U (ϖ ^ e)) p ≠ 0 := by
  have hmax : maximalIdeal W = Ideal.span {ϖ} := (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ
  haveI : IsAdicComplete (Ideal.span {ϖ}) W := hmax ▸ (inferInstance : IsAdicComplete (maximalIdeal W) W)
  intro h0
  rw [← mk_normalForm_polynomial] at h0
  have h00 : mk (ϖ ^ e) (inU (0 : PowerSeries W) + inV 0) = 0 := by
    rw [inU_zero, inV_zero, add_zero, map_zero]
  have h1 := (normalForm_unique ϖ e he (p : PowerSeries W) 0 0 0 (map_zero _) (map_zero _) (h0.trans h00.symm)).1
  have h2 := congrArg (PowerSeries.coeff p.natDegree) h1
  rw [Polynomial.coeff_coe, hp.coeff_natDegree, map_zero] at h2
  exact one_ne_zero h2

end Nonvanishing
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

namespace P1Final
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing Polynomial"
open scoped TensorProduct

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

def AtDepth (ϖ : W) (e q p : ℕ) (P : PrimeSpectrum (UVCrossingModel W (ϖ ^ e))) : Prop :=
  P.asIdeal ≠ ⊥ ∧ const (ϖ ^ e) ϖ ∉ P.asIdeal ∧
    (q : ℕ∞) * Module.length W (UVCrossingModel W (ϖ ^ e) ⧸ (P.asIdeal ⊔ Ideal.span {U (ϖ ^ e)})) =
      ((p * Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) : ℕ) : ℕ∞)

noncomputable def rk (ϖ : W) (e : ℕ) (P : PrimeSpectrum (UVCrossingModel W (ϖ ^ e))) : ℕ∞ :=
  (Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) : ℕ∞)

variable [IsAdicComplete (maximalIdeal W) W]

theorem atDepth_window (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q p : ℕ) :
    (∀ P, AtDepth ϖ e q p P → U (ϖ ^ e) ∉ P.asIdeal) ∧ (∀ P, AtDepth ϖ e q p P → V (ϖ ^ e) ∉ P.asIdeal) ∧
    (∀ P, AtDepth ϖ e q p P → const (ϖ ^ e) ϖ ∉ P.asIdeal) ∧
    (∀ z : UVCrossingModel W (ϖ ^ e), z ≠ 0 → {P | AtDepth ϖ e q p P ∧ z ∈ P.asIdeal}.Finite) := by
  refine ⟨fun P hP => U_not_mem_of_const_not_mem ϖ e P.asIdeal hP.2.1,
    fun P hP => V_not_mem_of_const_not_mem ϖ e P.asIdeal hP.2.1, fun P hP => hP.2.1, fun z hz => ?_⟩
  exact (setOf_horizontal_mem_finite ϖ hϖ e he z hz).subset fun P hP => ⟨hP.1.1, hP.1.2.1, hP.2⟩

omit [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W] in

theorem length_quotient_sup_span_singleton {R : Type u} [CommRing R] [Algebra W R] (I : Ideal R) (u : R) :
    Module.length W (R ⧸ (I ⊔ Ideal.span {u})) =
      Module.length W ((R ⧸ I) ⧸ Ideal.span {Ideal.Quotient.mk I u}) := by
  have hmap : Ideal.map (Ideal.Quotient.mkₐ W I) (Ideal.span {u}) = Ideal.span {Ideal.Quotient.mk I u} := by
    rw [Ideal.map_span, Set.image_singleton, Ideal.Quotient.mkₐ_eq_mk]
  have e1 : ((R ⧸ I) ⧸ Ideal.map (Ideal.Quotient.mkₐ W I) (Ideal.span {u})) ≃ₐ[W] R ⧸ (I ⊔ Ideal.span {u}) :=
    DoubleQuot.quotQuotEquivQuotSupₐ W I (Ideal.span {u})
  have e2 : ((R ⧸ I) ⧸ Ideal.map (Ideal.Quotient.mkₐ W I) (Ideal.span {u})) ≃ₐ[W]
      (R ⧸ I) ⧸ Ideal.span {Ideal.Quotient.mk I u} :=
    Ideal.quotientEquivAlgOfEq W hmap
  exact (e1.symm.trans e2).toLinearEquiv.length_eq

theorem length_quotient_sup_span_U_eq (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (P : PrimeSpectrum (UVCrossingModel W (ϖ ^ e))) (hxP : x ∈ P.asIdeal) (hc : const (ϖ ^ e) ϖ ∉ P.asIdeal) :
    Module.length W (UVCrossingModel W (ϖ ^ e) ⧸ (P.asIdeal ⊔ Ideal.span {U (ϖ ^ e)})) =
      IsDiscreteValuationRing.addVal W (P1Arch.normU W (UVCrossingModel W (ϖ ^ e)) (U (ϖ ^ e)) P) := by
  obtain ⟨hfinP, hfreeP⟩ := P1Arch.free_finite_quotient_prime ϖ hϖ e he x hx P.asIdeal hxP hc
  have hū : Ideal.Quotient.mk P.asIdeal (U (ϖ ^ e)) ≠ 0 := by
    rw [Ne, Ideal.Quotient.eq_zero_iff_mem]
    exact U_not_mem_of_const_not_mem ϖ e P.asIdeal hc
  refine (length_quotient_sup_span_singleton (W := W) P.asIdeal (U (ϖ ^ e))).trans ?_
  unfold P1Arch.normU
  exact P1Arch.length_quotient_span_singleton_eq_addVal_norm ϖ hϖ (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal)
    (Ideal.Quotient.mk P.asIdeal (U (ϖ ^ e))) hū

theorem primeCount_atDepth_summand (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q p : ℕ)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    [Module.Finite W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})]
    (P : PrimeSpectrum (UVCrossingModel W (ϖ ^ e))) (hle : Ideal.span {x} ≤ P.asIdeal)
    (hdisj : Disjoint (↑(Algebra.algebraMapSubmonoid (UVCrossingModel W (ϖ ^ e)) (nonZeroDivisors W)) :
        Set (UVCrossingModel W (ϖ ^ e))) ↑P.asIdeal) [Decidable (AtDepth ϖ e q p P)] :
    (if AtDepth ϖ e q p P then
        rk ϖ e P * Module.length (Localization.AtPrime P.asIdeal)
          (LocalizedModule P.asIdeal.primeCompl (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x}))
      else 0) =
      (if ((p * P1Arch.rankQuot W _ P : ℕ) : ℕ∞) =
            (q : ℕ∞) * IsDiscreteValuationRing.addVal W (P1Arch.normU W _ (U (ϖ ^ e)) P)
          then ((P1Arch.rankQuot W _ P * P1Arch.lenAt _ x P : ℕ) : ℕ∞) else 0) := by
  have hxP : x ∈ P.asIdeal := hle (Ideal.mem_span_singleton_self x)
  have hc : const (ϖ ^ e) ϖ ∉ P.asIdeal := (P1Arch.disjoint_iff_const_not_mem ϖ hϖ e P).mp hdisj
  have hbot : P.asIdeal ≠ ⊥ := fun h => hx (by rw [h] at hxP; exact (Submodule.mem_bot _).mp hxP)
  have hlen := length_quotient_sup_span_U_eq ϖ hϖ e he x hx P hxP hc
  have hiff : AtDepth ϖ e q p P ↔ ((p * P1Arch.rankQuot W _ P : ℕ) : ℕ∞) =
      (q : ℕ∞) * IsDiscreteValuationRing.addVal W (P1Arch.normU W (UVCrossingModel W (ϖ ^ e)) (U (ϖ ^ e)) P) := by
    unfold AtDepth P1Arch.rankQuot
    rw [hlen]
    exact ⟨fun h => h.2.2.symm, fun h => ⟨hbot, hc, h.symm⟩⟩
  have hval : rk ϖ e P * Module.length (Localization.AtPrime P.asIdeal)
        (LocalizedModule P.asIdeal.primeCompl (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})) =
      ((P1Arch.rankQuot W _ P * P1Arch.lenAt _ x P : ℕ) : ℕ∞) := by
    have hlt := P1Arch.length_localizedModule_quotient_lt_top (UVCrossingModel W (ϖ ^ e)) x P hle hdisj
    unfold rk P1Arch.lenAt P1Arch.rankQuot
    rw [Nat.cast_mul, ENat.coe_toNat hlt.ne]
  by_cases hA : AtDepth ϖ e q p P
  · rw [if_pos hA, if_pos (hiff.mp hA), hval]
  · rw [if_neg hA, if_neg (fun h => hA (hiff.mpr h))]

theorem primeCount_atDepth_eq_sum (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q) (p : ℕ)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    [Module.Free W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})]
    [Module.Finite W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})]
    (S : Finset (PrimeSpectrum (UVCrossingModel W (ϖ ^ e))))
    (hS : ∀ P, P ∈ S ↔ Ideal.span {x} ≤ P.asIdeal ∧
      Disjoint (↑(Algebra.algebraMapSubmonoid (UVCrossingModel W (ϖ ^ e)) (nonZeroDivisors W)) :
        Set (UVCrossingModel W (ϖ ^ e))) ↑P.asIdeal) :
    P1Win.primeCount (AtDepth ϖ e q p) (rk ϖ e) x =
      ∑ P ∈ S, (if ((p * P1Arch.rankQuot W _ P : ℕ) : ℕ∞) =
            (q : ℕ∞) * IsDiscreteValuationRing.addVal W (P1Arch.normU W _ (U (ϖ ^ e)) P)
          then ((P1Arch.rankQuot W _ P * P1Arch.lenAt _ x P : ℕ) : ℕ∞) else 0) := by
  classical
  haveI : IsDomain (UVCrossingModel W (ϖ ^ e)) := (isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete ϖ hϖ e he).1

  have h1 := P1Win.primeCount_eq_finsum_mem (AtDepth ϖ e q p) (rk ϖ e) x
    {P | AtDepth ϖ e q p P ∧ x ∈ P.asIdeal} (fun P hC h => ⟨hC, h⟩) (fun P hP => hP.1)

  have hset : {P | AtDepth ϖ e q p P ∧ x ∈ P.asIdeal} =
      ↑(S.filter (fun P => AtDepth ϖ e q p P)) := by
    ext P
    rw [Finset.coe_filter, Set.mem_setOf_eq, Set.mem_setOf_eq, hS]
    constructor
    · rintro ⟨hA, hxP⟩
      exact ⟨⟨(Ideal.span_singleton_le_iff_mem _).mpr hxP, (P1Arch.disjoint_iff_const_not_mem ϖ hϖ e P).mpr hA.2.1⟩, hA⟩
    · rintro ⟨⟨hle, -⟩, hA⟩
      exact ⟨hA, hle (Ideal.mem_span_singleton_self x)⟩
  rw [h1, hset, finsum_mem_coe_finset, Finset.sum_filter]
  refine Finset.sum_congr rfl fun P hP => ?_
  rw [primeCount_atDepth_summand ϖ hϖ e he q p x hx P ((hS P).mp hP).1 ((hS P).mp hP).2]

theorem circleIndexDrop_prod_pure (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (p : ℕ) (hp1 : 1 ≤ p) (hpe : p + 1 ≤ q * e)
    {ι : Type u} (s : Finset ι) (f : ι → W[X]) (r : ι → ℕ) (N : ι → W) (d : ι → ℕ)
    (hpure : ∀ i ∈ s, P1Arch.IsPureSlope (r i) (N i) (d i) (f i)) (hN : ∀ i ∈ s, N i ≠ 0) (hr : ∀ i ∈ s, 1 ≤ r i) :
    circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p
        (((∏ i ∈ s, f i : W[X]) : PowerSeries W), 0) =
      ∑ i ∈ s, (if ((p * r i : ℕ) : ℕ∞) = (q : ℕ∞) * IsDiscreteValuationRing.addVal W (N i) then d i else 0) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.prod_empty, Finset.sum_empty]
    have h1 : P1Arch.IsPureSlope 1 (1 : W) 0 (1 : W[X]) :=
      ⟨monic_one, natDegree_one, fun i hi => by simp, by simp⟩
    rw [circleIndexDrop_polynomial_pure h1 one_ne_zero le_rfl q hq (q * e) p]
    split_ifs <;> rfl
  | insert a s has ih =>
    rw [Finset.prod_insert has, Finset.sum_insert has]
    have hpa := hpure a (Finset.mem_insert_self a s)
    have hmon_s : (∏ i ∈ s, f i).Monic :=
      monic_prod_of_monic _ _ fun i hi => (hpure i (Finset.mem_insert_of_mem hi)).1
    rw [P1Win.circleIndexDrop_normalForm_mul ϖ hϖ e he q hq
        (aeval (U (ϖ ^ e)) (f a)) (aeval_U_ne_zero_of_monic ϖ hϖ e he _ hpa.1)
        ((f a : PowerSeries W), 0) (map_zero _) (mk_normalForm_polynomial _ _)
        (aeval (U (ϖ ^ e)) (∏ i ∈ s, f i)) (aeval_U_ne_zero_of_monic ϖ hϖ e he _ hmon_s)
        (((∏ i ∈ s, f i : W[X]) : PowerSeries W), 0) (map_zero _) (mk_normalForm_polynomial _ _)
        (((f a * ∏ i ∈ s, f i : W[X]) : PowerSeries W), 0) (map_zero _)
        (by rw [← map_mul]; exact mk_normalForm_polynomial _ _) p hp1 hpe,
      circleIndexDrop_polynomial_pure hpa (hN a (Finset.mem_insert_self a s)) (hr a (Finset.mem_insert_self a s)) q hq,
      ih (fun i hi => hpure i (Finset.mem_insert_of_mem hi)) (fun i hi => hN i (Finset.mem_insert_of_mem hi))
        (fun i hi => hr i (Finset.mem_insert_of_mem hi))]

theorem primeCount_atDepth_eq_circleIndexDrop_of_free (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    [Module.Free W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})]
    [Module.Finite W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})]
    (hΔ : (Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x}) : ℤ) =
      sInf (dominantIndices (IsDiscreteValuationRing.addVal W) e 0 ab) -
        sSup (dominantIndices (IsDiscreteValuationRing.addVal W) e e ab))
    (p : ℕ) (hp1 : 1 ≤ p) (hpe : p + 1 ≤ q * e) :
    P1Win.primeCount (AtDepth ϖ e q p) (rk ϖ e) x =
      (circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab : ℕ∞) := by
  classical
  haveI : IsDomain (UVCrossingModel W (ϖ ^ e)) := (isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete ϖ hϖ e he).1

  have hSfin : {P : PrimeSpectrum (UVCrossingModel W (ϖ ^ e)) | Ideal.span {x} ≤ P.asIdeal ∧
      Disjoint (↑(Algebra.algebraMapSubmonoid (UVCrossingModel W (ϖ ^ e)) (nonZeroDivisors W)) : Set (UVCrossingModel W (ϖ ^ e))) ↑P.asIdeal}.Finite := by
    apply (setOf_horizontal_mem_finite ϖ hϖ e he x hx).subset
    rintro P ⟨hxP, hdisj⟩
    have hxP' : x ∈ P.asIdeal := hxP (Ideal.mem_span_singleton_self x)
    refine ⟨fun h => hx ?_, (P1Arch.disjoint_iff_const_not_mem ϖ hϖ e P).mp hdisj, hxP'⟩
    rw [h] at hxP'
    exact (Submodule.mem_bot (UVCrossingModel W (ϖ ^ e))).mp hxP'
  set S := hSfin.toFinset with hSdef
  have hS : ∀ P, P ∈ S ↔ Ideal.span {x} ≤ P.asIdeal ∧
      Disjoint (↑(Algebra.algebraMapSubmonoid (UVCrossingModel W (ϖ ^ e)) (nonZeroDivisors W)) : Set (UVCrossingModel W (ϖ ^ e))) ↑P.asIdeal := fun P => by
    rw [hSdef, Set.Finite.mem_toFinset]; rfl

  have hff : ∀ P : PrimeSpectrum (UVCrossingModel W (ϖ ^ e)), Ideal.span {x} ≤ P.asIdeal →
      Disjoint (↑(Algebra.algebraMapSubmonoid (UVCrossingModel W (ϖ ^ e)) (nonZeroDivisors W)) : Set (UVCrossingModel W (ϖ ^ e))) ↑P.asIdeal →
        Module.Finite W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) ∧ Module.Free W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) := fun P hxP hdisj =>
    P1Arch.free_finite_quotient_prime ϖ hϖ e he x hx P.asIdeal (hxP (Ideal.mem_span_singleton_self x))
      ((P1Arch.disjoint_iff_const_not_mem ϖ hϖ e P).mp hdisj)

  haveI : Module.Finite (FractionRing W) ((FractionRing W) ⊗[W] (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})) :=
    Module.Finite.base_change W (FractionRing W) (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})
  obtain ⟨χP, hpure, hprod, -⟩ := P1Arch.charpoly_mulLeft_eq_finprod_pureSlope (W := W) (UVCrossingModel W (ϖ ^ e)) x
    (U (ϖ ^ e)) hff
  rw [finprod_mem_eq_finite_toFinset_prod _ hSfin] at hprod

  have hCH := circleIndexDrop_charpoly_eq ϖ hϖ e he q hq x hx ab hb habx hΔ p hp1 hpe
  rw [hprod] at hCH

  have hN : ∀ P ∈ S, P1Arch.normU W (UVCrossingModel W (ϖ ^ e)) (U (ϖ ^ e)) P ≠ 0 := by
    intro P hP
    obtain ⟨hle, hdisj⟩ := (hS P).mp hP
    have hc := (P1Arch.disjoint_iff_const_not_mem ϖ hϖ e P).mp hdisj
    obtain ⟨hfinP, hfreeP⟩ := hff P hle hdisj
    rw [P1Arch.normU, Ne, Algebra.norm_eq_zero_iff, Ideal.Quotient.eq_zero_iff_mem]
    exact U_not_mem_of_const_not_mem ϖ e P.asIdeal hc
  have hr : ∀ P ∈ S, 1 ≤ P1Arch.rankQuot W (UVCrossingModel W (ϖ ^ e)) P := by
    intro P hP
    obtain ⟨hle, hdisj⟩ := (hS P).mp hP
    obtain ⟨hfinP, hfreeP⟩ := hff P hle hdisj
    exact Module.finrank_pos
  have hL2 := circleIndexDrop_prod_pure ϖ hϖ e he q hq p hp1 hpe S χP
    (fun P => P1Arch.rankQuot W (UVCrossingModel W (ϖ ^ e)) P) (fun P => P1Arch.normU W (UVCrossingModel W (ϖ ^ e)) (U (ϖ ^ e)) P)
    (fun P => P1Arch.rankQuot W (UVCrossingModel W (ϖ ^ e)) P * P1Arch.lenAt (UVCrossingModel W (ϖ ^ e)) x P)
    (fun P hP => hpure P ((hS P).mp hP).1 ((hS P).mp hP).2) hN hr
  rw [hCH] at hL2

  rw [primeCount_atDepth_eq_sum ϖ hϖ e he q hq p x hx S hS, hL2]
  push_cast
  refine Finset.sum_congr rfl fun P _ => ?_
  split_ifs <;> simp

theorem gaussOrder_lt_top (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0) (t : ℕ) (ht : t ≤ e) :
    gaussOrder (IsDiscreteValuationRing.addVal W) (ϖ ^ e) e t x < ⊤ := by
  have hmax : IsLocalRing.maximalIdeal W = Ideal.span {ϖ} :=
    (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ
  haveI : IsAdicComplete (Ideal.span {ϖ}) W := hmax ▸ (inferInstance : IsAdicComplete (IsLocalRing.maximalIdeal W) W)
  obtain ⟨ab, hb, habx⟩ := AnnulusNF.exists_normalForm ϖ e he x
  have h1 : (fun w => ((1 : ℕ) : ℕ∞) * IsDiscreteValuationRing.addVal W w) = IsDiscreteValuationRing.addVal W := by
    funext w; simp
  have := P1Win.gaussOrder_scale_lt_top ϖ hϖ e he 1 le_rfl x ab hb habx hx t (by simpa using ht)
  rwa [h1, one_mul] at this

theorem finsum_rank_mul_length_eq_circleIndexDrop
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x) (p : ℕ) (hp1 : 1 ≤ p) (hpe : p + 1 ≤ q * e) :
    ∑ᶠ (P : PrimeSpectrum (UVCrossingModel W (ϖ ^ e)))
      (_ : P.asIdeal ≠ ⊥ ∧ const (ϖ ^ e) ϖ ∉ P.asIdeal ∧ (q : ℕ∞) * Module.length W (UVCrossingModel W (ϖ ^ e) ⧸ (P.asIdeal ⊔ Ideal.span {U (ϖ ^ e)})) = ((p * Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) : ℕ) : ℕ∞)),
      (Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) : ℕ∞) *
        Module.length (Localization.AtPrime P.asIdeal)
              (LocalizedModule P.asIdeal.primeCompl (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})) =
      (circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab : ℕ∞) := by
  classical
  suffices key : P1Win.primeCount (AtDepth ϖ e q p) (rk ϖ e) x =
      (circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab : ℕ∞) by
    simpa only [P1Win.primeCount, AtDepth, rk] using key
  haveI : IsDomain (UVCrossingModel W (ϖ ^ e)) := (isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete ϖ hϖ e he).1
  have hmax : IsLocalRing.maximalIdeal W = Ideal.span {ϖ} :=
    (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ
  haveI : IsAdicComplete (Ideal.span {ϖ}) W := hmax ▸ (inferInstance : IsAdicComplete (IsLocalRing.maximalIdeal W) W)
  obtain ⟨hU, hV, hc⟩ := P1Arch.U_ne_zero_V_ne_zero_const_ne_zero ϖ hϖ e he
  obtain ⟨hCU, hCV, hCc, hCfin⟩ := atDepth_window ϖ hϖ e he q p

  have hxe : x ^ e ≠ 0 := pow_ne_zero e hx
  obtain ⟨abe, hbe, habe⟩ := AnnulusNF.exists_normalForm ϖ e he (x ^ e)
  have hδ : (e : ℤ) ∣ ((gaussOrder (IsDiscreteValuationRing.addVal W) (ϖ ^ e) e e (x ^ e)).toNat : ℤ) -
      (gaussOrder (IsDiscreteValuationRing.addVal W) (ϖ ^ e) e 0 (x ^ e)).toNat := by
    rw [P1Arch.gaussOrder_pow_eq ϖ hϖ e he e le_rfl x e he, P1Arch.gaussOrder_pow_eq ϖ hϖ e he 0 (by omega) x e he,
      P1Win.toNat_nsmul_of_lt_top (gaussOrder_lt_top ϖ hϖ e he x hx e le_rfl),
      P1Win.toNat_nsmul_of_lt_top (gaussOrder_lt_top ϖ hϖ e he x hx 0 (by omega)), ← mul_sub]
    exact Dvd.intro _ rfl
  obtain ⟨A, B, c, ab', hb', hprod, hg0, hgE, -⟩ :=
    P1Arch.exists_monomial_mul_eq_const_pow_mul_good ϖ hϖ e he (x ^ e) hxe abe hbe habe hδ
  set x' : UVCrossingModel W (ϖ ^ e) := mk (ϖ ^ e) (inU ab'.1 + inV ab'.2) with hx'def
  have hx' : x' ≠ 0 := by
    intro h0
    have : U (ϖ ^ e) ^ A * V (ϖ ^ e) ^ B * x ^ e = 0 := by rw [hprod, h0, mul_zero]
    exact (mul_ne_zero (mul_ne_zero (pow_ne_zero A hU) (pow_ne_zero B hV)) hxe) this

  obtain ⟨-, -, hG⟩ := circleIndexDrop_eq_of_monomial_mul_eq ϖ hϖ e he q hq (x ^ e) hxe abe hbe habe ab' hb' A B c
    hprod p hp1 hpe
  have hPow := P1Win.circleIndexDrop_normalForm_pow ϖ hϖ e he q hq x hx ab hb habx e he abe hbe habe p hp1 hpe

  obtain ⟨hfree, hfin, hΔ⟩ := P1Arch.free_finite_finrank_quotient_of_good ϖ hϖ e he x' hx' ab' hb' rfl hg0 hgE
  haveI := hfree; haveI := hfin
  have hgoodcase := primeCount_atDepth_eq_circleIndexDrop_of_free ϖ hϖ e he q hq x' hx' ab' hb' rfl hΔ p hp1 hpe

  have h1 := P1Win.primeCount_eq_of_monomial_mul_eq ϖ (AtDepth ϖ e q p) (rk ϖ e) hCU hCV hCc hCfin hU hV hc
    A B c (x ^ e) x' hxe hx' hprod
  have h2 := P1Win.primeCount_pow (AtDepth ϖ e q p) (rk ϖ e) x hx (fun k => ?_) e he
  swap
  · rcases Nat.eq_zero_or_pos k with hk | hk
    · subst hk
      exact Set.finite_empty.subset fun P hP =>
        (P.isPrime.ne_top ((Ideal.eq_top_iff_one _).mpr (by simpa using hP.2))).elim
    · exact hCfin _ (pow_ne_zero k hx)
  rw [h1, h2, hG, hPow] at hgoodcase
  push_cast at hgoodcase
  exact enat_natCast_mul_left_cancel e he hgoodcase

end P1Final
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"

section
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel IsLocalRing"

theorem solution
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x) (p : ℕ) (hp1 : 1 ≤ p) (hpe : p + 1 ≤ q * e) :
    ∑ᶠ (P : PrimeSpectrum (UVCrossingModel W (ϖ ^ e)))
      (_ : P.asIdeal ≠ ⊥ ∧ const (ϖ ^ e) ϖ ∉ P.asIdeal ∧ (q : ℕ∞) * Module.length W (UVCrossingModel W (ϖ ^ e) ⧸ (P.asIdeal ⊔ Ideal.span {U (ϖ ^ e)})) = ((p * Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) : ℕ) : ℕ∞)),
      (Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) : ℕ∞) *
        Module.length (Localization.AtPrime P.asIdeal)
              (LocalizedModule P.asIdeal.primeCompl (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})) =
      (circleIndexDrop (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab : ℕ∞) :=
  P1Final.finsum_rank_mul_length_eq_circleIndexDrop ϖ hϖ e he q hq x hx ab hb habx p hp1 hpe
end
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.P1Branch P2MW.S_ModularCurve_UVCrossingModel_finsum_rank_mul_length_eq_circleIndexDrop.SlopeLawSol"
