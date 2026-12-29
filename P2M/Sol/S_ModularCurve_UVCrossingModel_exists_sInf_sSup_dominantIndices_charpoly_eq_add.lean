module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Definitions.Def_ModularCurve_UVCrossingGaussOrder
public import Definitions.Def_ModularCurve_UVCrossingDominantIndices
public import Theorems.Thm_ModularCurve_UVCrossingModel_sInf_dominantIndices_mul_and_sSup_dominantIndices_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add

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

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

variable {W : Type*} [CommRing W]

noncomputable abbrev ij (i j : ℕ) : Fin 2 →₀ ℕ := Finsupp.single 0 i + Finsupp.single 1 j

theorem ij_apply_zero (i j : ℕ) : ij i j 0 = i := by simp [ij]
theorem ij_apply_one (i j : ℕ) : ij i j 1 = j := by simp [ij]

theorem eq_ij (d : Fin 2 →₀ ℕ) : d = ij (d 0) (d 1) := by
  ext k
  fin_cases k <;> simp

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
    · rintro ⟨h0, h1⟩ k; fin_cases k <;> simp [h0, h1]
  by_cases h : 1 ≤ d 0 ∧ 1 ≤ d 1
  · rw [if_pos (hle.2 h), if_pos h, one_mul]
    congr 1
    rw [eq_ij (d - ij 1 1)]
    simp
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
    exact this
  have hGzero : G = 0 := by
    ext d; rw [eq_ij d, hG0, map_zero]
  rw [hGzero, mul_zero] at hG

  have hz : ∀ d, MvPowerSeries.coeff d (inU a + inV b - (inU a' + inV b')) = 0 := by
    intro d; rw [← hG, map_zero]
  constructor
  · ext i
    rcases Nat.eq_zero_or_pos i with rfl | hi
    · have h00 := hz (ij 0 0)
      simp only [map_sub, map_add, coeff_inU, coeff_inV, ij_apply_zero, ij_apply_one] at h00
      have hb0 : PowerSeries.coeff 0 b = 0 := by simpa using hb
      have hb0' : PowerSeries.coeff 0 b' = 0 := by simpa using hb'
      rw [hb0, hb0'] at h00
      exact sub_eq_zero.mp (by simpa using h00)
    · have h := hz (ij i 0)
      simp only [map_sub, map_add, coeff_inU, coeff_inV, ij_apply_zero, ij_apply_one, if_neg (Nat.pos_iff_ne_zero.mp hi), add_zero] at h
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

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel Finset"

variable {W : Type*} [CommRing W]

end AnnulusG1

namespace AnnulusNF

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel Finset"

variable {W : Type*} [CommRing W]

end AnnulusNF

namespace AnnulusStepA

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel Finset P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.AnnulusNF P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.AnnulusG1"

variable {W : Type*} [CommRing W]

end AnnulusStepA

set_option autoImplicit false

namespace AnnulusSlope

end AnnulusSlope

namespace AnnulusStepA

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel Finset P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.AnnulusNF P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.AnnulusG1"

variable {W : Type*} [CommRing W]

end AnnulusStepA

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel IsLocalRing"

namespace ModularCurve
p2m_export "ModularCurve" "UVCrossingModel"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V mk_surjective S D inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop sInf_dominantIndices_mul_and_sSup_dominantIndices_mul"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale"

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
    simp only [Finsupp.single_apply, Fin.one_eq_zero_iff, if_false, if_true]
    by_cases hi : i = 0
    · subst hi; simp [hb]
    · simp [hi]
  | negSucc j =>
    rw [nfExponent_negSucc, nfCoeff_negSucc, coeff_inU_add_inV]
    simp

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

theorem termOrder_succ_add (v : W → ℕ∞) (E t : ℕ) (hte : t + 1 ≤ E) (ab : PowerSeries W × PowerSeries W) (n : ℤ) :
    termOrder v E (t + 1) ab n + ((-n).toNat : ℕ∞) = termOrder v E t ab n + (n.toNat : ℕ∞) := by
  cases n with
  | ofNat i =>
    simp only [Int.ofNat_eq_natCast, termOrder_natCast, Int.toNat_natCast]
    have : (-(i : ℤ)).toNat = 0 := by simp
    rw [this, Nat.cast_zero, add_zero, add_assoc, ← Nat.cast_add, Nat.mul_succ]
  | negSucc j =>
    have hn : (-(Int.negSucc j)).toNat = j + 1 := by simp
    rw [termOrder_negSucc, termOrder_negSucc, hn, Int.toNat_negSucc, Nat.cast_zero, add_zero,
      add_assoc, ← Nat.cast_add]
    have h1 : E - t = (E - (t + 1)) + 1 := by omega
    have h2 : (j + 1) * (E - (t + 1)) + (j + 1) = (j + 1) * (E - t) := by rw [h1]; ring
    rw [h2]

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
    ext i; exact hcoef (i : ℤ)
  have hb' : ab.2 = 0 := by
    ext j
    cases j with
    | zero => simpa using hb
    | succ j => exact hcoef (Int.negSucc j)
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

end Scaled

end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "UVCrossingModel"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V mk_surjective S D inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop sInf_dominantIndices_mul_and_sSup_dominantIndices_mul"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale"

section ScaledCD
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

end ScaledCD
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

namespace P1Arch

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

namespace ModularCurve
p2m_export "ModularCurve" "UVCrossingModel"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V mk_surjective S D inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop sInf_dominantIndices_mul_and_sSup_dominantIndices_mul"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale"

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
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

section PureSlope

open Polynomial IsDiscreteValuationRing

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]
variable {r : ℕ} {N : W} {d : ℕ} {p : W[X]}

end PureSlope
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

namespace ModularCurve
p2m_export "ModularCurve" "UVCrossingModel"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V mk_surjective S D inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop sInf_dominantIndices_mul_and_sSup_dominantIndices_mul"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale"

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
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

theorem dominantIndices_scaled_zero (q e : ℕ) (hq : 1 ≤ q) (ab : PowerSeries W × PowerSeries W) :
    dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) 0 ab =
      dominantIndices addv e 0 ab := dominantIndices_scale addv e 0 q hq ab

theorem dominantIndices_scaled_top (q e : ℕ) (hq : 1 ≤ q) (ab : PowerSeries W × PowerSeries W) :
    dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) (q * e) ab =
      dominantIndices addv e e ab :=
  dominantIndices_scale addv e e q hq ab

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

namespace ModularCurve
p2m_export "ModularCurve" "UVCrossingModel"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V mk_surjective S D inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop sInf_dominantIndices_mul_and_sSup_dominantIndices_mul"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale"

section KinkGeneral
variable {W : Type u} [CommRing W]

theorem mem_dominantIndices_iff_forall_le (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0) (n : ℤ) :
    n ∈ dominantIndices v E t ab ↔ ∀ m, termOrder v E t ab n ≤ termOrder v E t ab m := by
  rw [mem_dominantIndices_iff v hv0 E t ab hb]
  exact ⟨fun h m => h ▸ iInf_le _ m, fun h => le_antisymm (le_iInf h) (iInf_le _ n)⟩

theorem termOrder_add_add (v : W → ℕ∞) (E t k : ℕ) (htk : t + k ≤ E) (ab : PowerSeries W × PowerSeries W)
    (n : ℤ) :
    termOrder v E (t + k) ab n + ((k * (-n).toNat : ℕ) : ℕ∞) =
      termOrder v E t ab n + ((k * n.toNat : ℕ) : ℕ∞) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h1 := termOrder_succ_add v E (t + k) (by omega) ab n
    have ih' := ih (by omega)
    rw [show t + (k + 1) = t + k + 1 from by omega]
    calc termOrder v E (t + k + 1) ab n + ((((k + 1) * (-n).toNat : ℕ)) : ℕ∞)
        = (termOrder v E (t + k + 1) ab n + (((-n).toNat : ℕ) : ℕ∞)) + ((k * (-n).toNat : ℕ) : ℕ∞) := by
          push_cast; ring
      _ = (termOrder v E (t + k) ab n + ((n.toNat : ℕ) : ℕ∞)) + ((k * (-n).toNat : ℕ) : ℕ∞) := by rw [h1]
      _ = (termOrder v E (t + k) ab n + ((k * (-n).toNat : ℕ) : ℕ∞)) + ((n.toNat : ℕ) : ℕ∞) := by ring
      _ = (termOrder v E t ab n + ((k * n.toNat : ℕ) : ℕ∞)) + ((n.toNat : ℕ) : ℕ∞) := by rw [ih']
      _ = termOrder v E t ab n + ((((k + 1) * n.toNat : ℕ)) : ℕ∞) := by push_cast; ring

theorem termOrder_add_ne_top (v : W → ℕ∞) (E t k : ℕ) (htk : t + k ≤ E) (ab : PowerSeries W × PowerSeries W)
    (n : ℤ) (h : termOrder v E t ab n ≠ ⊤) : termOrder v E (t + k) ab n ≠ ⊤ := by
  intro htop
  have hid := termOrder_add_add v E t k htk ab n
  rw [htop, top_add] at hid
  exact (WithTop.add_ne_top.mpr ⟨h, ENat.coe_ne_top _⟩) hid.symm

theorem termOrder_ne_top_of_add (v : W → ℕ∞) (E t k : ℕ) (htk : t + k ≤ E) (ab : PowerSeries W × PowerSeries W)
    (n : ℤ) (h : termOrder v E (t + k) ab n ≠ ⊤) : termOrder v E t ab n ≠ ⊤ := by
  intro htop
  have hid := termOrder_add_add v E t k htk ab n
  rw [htop, top_add] at hid
  exact (WithTop.add_ne_top.mpr ⟨h, ENat.coe_ne_top _⟩) hid

theorem termOrder_add_eq_of_eq_coe (v : W → ℕ∞) (E t k : ℕ) (htk : t + k ≤ E)
    (ab : PowerSeries W × PowerSeries W) (n : ℤ) (a : ℕ) (ha : termOrder v E t ab n = a) :
    ∃ b : ℕ, termOrder v E (t + k) ab n = b ∧ (b : ℤ) = a + k * n := by
  have hne : termOrder v E (t + k) ab n ≠ ⊤ :=
    termOrder_add_ne_top v E t k htk ab n (by rw [ha]; exact ENat.coe_ne_top _)
  obtain ⟨b, hb⟩ := ENat.ne_top_iff_exists.mp hne
  refine ⟨b, hb.symm, ?_⟩
  have hid := termOrder_add_add v E t k htk ab n
  rw [ha, ← hb] at hid
  have hnat : b + k * (-n).toNat = a + k * n.toNat := by exact_mod_cast hid
  have hz : (b : ℤ) + k * ((-n).toNat : ℤ) = a + k * (n.toNat : ℤ) := by exact_mod_cast hnat
  have hnn : (n.toNat : ℤ) - ((-n).toNat : ℤ) = n := Int.toNat_sub_toNat_neg n
  linear_combination hz + (k : ℤ) * hnn

end KinkGeneral
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

section Monotone
variable {W : Type u} [CommRing W]

theorem le_of_mem_dominantIndices_succ (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (ht : t + 1 ≤ E)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (hfin : ∀ s, (⨅ n, termOrder v E s ab n) < ⊤)
    (m n : ℤ) (hm : m ∈ dominantIndices v E t ab) (hn : n ∈ dominantIndices v E (t + 1) ab) : n ≤ m := by
  have hmeq : termOrder v E t ab m = ⨅ k, termOrder v E t ab k := (mem_dominantIndices_iff v hv0 E t ab hb m).mp hm
  have hneq : termOrder v E (t + 1) ab n = ⨅ k, termOrder v E (t + 1) ab k :=
    (mem_dominantIndices_iff v hv0 E _ ab hb n).mp hn
  have hmle := (mem_dominantIndices_iff_forall_le v hv0 E _ ab hb m).mp hm
  have hnle := (mem_dominantIndices_iff_forall_le v hv0 E _ ab hb n).mp hn
  have hfa : termOrder v E t ab m < ⊤ := by rw [hmeq]; exact hfin _
  obtain ⟨a, ha0⟩ := ENat.ne_top_iff_exists.mp hfa.ne
  have ha : termOrder v E t ab m = a := ha0.symm
  obtain ⟨c, hc, hcz⟩ := termOrder_add_eq_of_eq_coe v E t 1 ht ab m a ha

  have hbne : termOrder v E t ab n ≠ ⊤ := by
    apply termOrder_ne_top_of_add v E t 1 ht ab n
    have := hnle m
    rw [hc] at this
    exact ne_top_of_le_ne_top (ENat.coe_ne_top c) this
  obtain ⟨b, hb0⟩ := ENat.ne_top_iff_exists.mp hbne
  have hb' : termOrder v E t ab n = b := hb0.symm
  obtain ⟨d, hd, hdz⟩ := termOrder_add_eq_of_eq_coe v E t 1 ht ab n b hb'
  have h1 : a ≤ b := by have := hmle n; rw [ha, hb'] at this; exact_mod_cast this
  have h2 : d ≤ c := by have := hnle m; rw [hd, hc] at this; exact_mod_cast this
  have h1z : (a : ℤ) ≤ b := by exact_mod_cast h1
  have h2z : (d : ℤ) ≤ c := by exact_mod_cast h2
  simp only [Nat.cast_one] at hcz hdz
  linarith

theorem sSup_dominantIndices_le_sInf (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E : ℕ) (hE : 1 ≤ E)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (hfin : ∀ s, (⨅ n, termOrder v E s ab n) < ⊤) :
    sSup (dominantIndices v E E ab) ≤ sInf (dominantIndices v E 0 ab) := by
  have hbdd0 : BddBelow (dominantIndices v E 0 ab) := dominantIndices_bddBelow v hv0 E 0 (by omega) ab hb (hfin 0)
  have h0 : sInf (dominantIndices v E 0 ab) ∈ dominantIndices v E 0 ab :=
    Int.csInf_mem (dominantIndices_nonempty v hv0 E 0 ab hb) hbdd0

  have key : ∀ t, 1 ≤ t → t ≤ E → ∀ n ∈ dominantIndices v E t ab, n ≤ sInf (dominantIndices v E 0 ab) := by
    intro t
    induction t with
    | zero => intro h; omega
    | succ t ih =>
      intro _ htE n hn
      rcases Nat.eq_zero_or_pos t with ht0 | ht0
      · subst ht0
        exact le_of_mem_dominantIndices_succ v hv0 E 0 htE ab hb hfin _ n h0 hn
      · obtain ⟨m, hm⟩ := dominantIndices_nonempty v hv0 E t ab hb
        exact (le_of_mem_dominantIndices_succ v hv0 E t htE ab hb hfin m n hm hn).trans (ih ht0 (by omega) m hm)
  exact csSup_le (dominantIndices_nonempty v hv0 E E ab hb) (key E hE le_rfl)

end Monotone
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel IsLocalRing Polynomial"

namespace ModularCurve
p2m_export "ModularCurve" "UVCrossingModel"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V mk_surjective S D inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop sInf_dominantIndices_mul_and_sSup_dominantIndices_mul"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~dominantIndices_scale ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.gaussOrder_succ_sub_eq_sInf_dominantIndices~UVCrossingModel.gaussOrder_sub_pred_eq_sSup_dominantIndices~UVCrossingModel.dominantIndices_scale"

section MonicBounds

open Polynomial

variable {W : Type u} [CommRing W]

theorem inU_zero : inU (0 : PowerSeries W) = 0 := by
  ext d; rw [coeff_inU]; simp

theorem mem_Icc_of_mem_dominantIndices_monic (v : W → ℕ∞) (hv0 : v 0 = ⊤) (hv1 : v 1 = 0) (E t : ℕ)
    (p : W[X]) (hp : p.Monic) (n : ℤ) (hn : n ∈ dominantIndices v E t ((p : PowerSeries W), 0)) :
    0 ≤ n ∧ n ≤ p.natDegree := by
  rw [mem_dominantIndices_iff v hv0 E t _ (map_zero _)] at hn
  have htop : termOrder v E t ((p : PowerSeries W), 0) (p.natDegree : ℤ) < ⊤ := by
    rw [termOrder_polynomial_natCast, hp.coeff_natDegree, hv1, zero_add]
    exact WithTop.coe_lt_top _
  have hfin : termOrder v E t ((p : PowerSeries W), 0) n < ⊤ := by
    rw [hn]; exact lt_of_le_of_lt (iInf_le _ _) htop
  cases n with
  | negSucc j => rw [termOrder_polynomial_negSucc v hv0] at hfin; exact absurd hfin (lt_irrefl _)
  | ofNat i =>
    rw [Int.ofNat_eq_natCast] at hfin ⊢
    refine ⟨by omega, ?_⟩
    by_contra h
    rw [termOrder_polynomial_of_natDegree_lt v hv0 E t p i (by omega)] at hfin
    exact lt_irrefl _ hfin

theorem sInf_le_natDegree_and_sSup_nonneg_of_monic (v : W → ℕ∞) (hv0 : v 0 = ⊤) (hv1 : v 1 = 0) (E t : ℕ)
    (p : W[X]) (hp : p.Monic) :
    sInf (dominantIndices v E t ((p : PowerSeries W), 0)) ≤ p.natDegree ∧
      0 ≤ sSup (dominantIndices v E t ((p : PowerSeries W), 0)) := by
  obtain ⟨m, hm⟩ := dominantIndices_nonempty v hv0 E t ((p : PowerSeries W), 0) (map_zero _)
  have hI := mem_Icc_of_mem_dominantIndices_monic v hv0 hv1 E t p hp
  exact ⟨(csInf_le ⟨0, fun n hn => (hI n hn).1⟩ hm).trans (hI m hm).2,
    (hI m hm).1.trans (le_csSup ⟨(p.natDegree : ℤ), fun n hn => (hI n hn).2⟩ hm)⟩

end MonicBounds
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

section SingleSlope

variable {W : Type u} [CommRing W]

theorem sInf_sSup_dominantIndices_eq_of_sInf_le_sSup (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E : ℕ) (hE : 1 ≤ E)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (hfin : ∀ s, (⨅ n, termOrder v E s ab n) < ⊤)
    (hle : sInf (dominantIndices v E 0 ab) ≤ sSup (dominantIndices v E E ab)) :
    (∀ t, t + 1 ≤ E → sInf (dominantIndices v E t ab) = sSup (dominantIndices v E E ab)) ∧
      (∀ t, 1 ≤ t → t ≤ E → sSup (dominantIndices v E t ab) = sSup (dominantIndices v E E ab)) := by
  set n₀ := sSup (dominantIndices v E E ab) with hn₀
  set I₀ := sInf (dominantIndices v E 0 ab) with hI₀
  have hge : n₀ ≤ I₀ := sSup_dominantIndices_le_sInf v hv0 E hE ab hb hfin
  have heq : I₀ = n₀ := le_antisymm hle hge
  have hne := fun t => dominantIndices_nonempty v hv0 E t ab hb
  have hbdd0 : BddBelow (dominantIndices v E 0 ab) := dominantIndices_bddBelow v hv0 E 0 (by omega) ab hb (hfin 0)
  have hbddE : BddAbove (dominantIndices v E E ab) := dominantIndices_bddAbove v hv0 E E (by omega) ab hb (hfin E)
  have h0mem : I₀ ∈ dominantIndices v E 0 ab := Int.csInf_mem (hne 0) hbdd0

  have up : ∀ t, 1 ≤ t → t ≤ E → ∀ n ∈ dominantIndices v E t ab, n ≤ I₀ := by
    intro t
    induction t with
    | zero => intro h; omega
    | succ t ih =>
      intro _ htE n hn
      rcases Nat.eq_zero_or_pos t with ht0 | ht0
      · subst ht0
        exact le_of_mem_dominantIndices_succ v hv0 E 0 htE ab hb hfin _ n h0mem hn
      · obtain ⟨m, hm⟩ := hne t
        exact (le_of_mem_dominantIndices_succ v hv0 E t htE ab hb hfin m n hm hn).trans (ih ht0 (by omega) m hm)

  have down : ∀ k t, t + k = E → 1 ≤ k → ∀ n ∈ dominantIndices v E t ab, n₀ ≤ n := by
    intro k
    induction k with
    | zero => intro t _ h; omega
    | succ k ih =>
      intro t htk _ n hn
      have hstep : ∀ m ∈ dominantIndices v E (t + 1) ab, m ≤ n := fun m hm =>
        le_of_mem_dominantIndices_succ v hv0 E t (by omega) ab hb hfin n m hn hm
      rcases Nat.eq_zero_or_pos k with hk0 | hk0
      · subst hk0
        have htE : t + 1 = E := by omega
        rw [htE] at hstep
        rw [hn₀]
        exact csSup_le (hne E) hstep
      · obtain ⟨m, hm⟩ := hne (t + 1)
        exact (ih (t + 1) (by omega) hk0 m hm).trans (hstep m hm)
  constructor
  · intro t ht
    rcases Nat.eq_zero_or_pos t with rfl | ht0
    · exact heq
    · have hlo : ∀ n ∈ dominantIndices v E t ab, n₀ ≤ n := down (E - t) t (by omega) (by omega)
      have hhi : ∀ n ∈ dominantIndices v E t ab, n ≤ n₀ := fun n hn => heq ▸ up t ht0 (by omega) n hn
      obtain ⟨m, hm⟩ := hne t
      exact le_antisymm ((csInf_le ⟨n₀, hlo⟩ hm).trans (hhi m hm)) (le_csInf (hne t) hlo)
  · intro t ht1 htE
    rcases htE.eq_or_lt with rfl | hlt
    · rfl
    · have hlo : ∀ n ∈ dominantIndices v E t ab, n₀ ≤ n := down (E - t) t (by omega) (by omega)
      have hhi : ∀ n ∈ dominantIndices v E t ab, n ≤ n₀ := fun n hn => heq ▸ up t ht1 htE n hn
      obtain ⟨m, hm⟩ := hne t
      exact le_antisymm (csSup_le (hne t) hhi) ((hlo m hm).trans (le_csSup ⟨n₀, hhi⟩ hm))

end SingleSlope
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

section CayleyHamilton

open Polynomial AnnulusNF

theorem aeval_charpoly_mulLeft_mk_mem {A : Type*} [CommRing A] {S : Type*} [CommRing S] [Algebra A S]
    (I : Ideal S) (u : S) [Module.Free A (S ⧸ I)] [Module.Finite A (S ⧸ I)] :
    aeval u (LinearMap.mulLeft A (Ideal.Quotient.mk I u)).charpoly ∈ I := by
  set T := LinearMap.mulLeft A (Ideal.Quotient.mk I u) with hT
  set χ := T.charpoly with hχ
  have h := LinearMap.aeval_self_charpoly T
  rw [← hχ] at h
  have h1 : T = Algebra.lmul A (S ⧸ I) (Ideal.Quotient.mk I u) := LinearMap.ext fun _ => rfl
  rw [h1, aeval_algHom_apply] at h
  have h2 : aeval (Ideal.Quotient.mk I u) χ = 0 := by
    simpa [Algebra.coe_lmul_eq_mul] using LinearMap.congr_fun h 1
  rw [← Ideal.Quotient.eq_zero_iff_mem]
  have h3 : (Ideal.Quotient.mk I) (aeval u χ) = aeval (Ideal.Quotient.mk I u) χ := by
    change Ideal.Quotient.mkₐ A I (aeval u χ) = aeval (Ideal.Quotient.mkₐ A I u) χ
    rw [aeval_algHom_apply]
  rw [h3, h2]

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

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

end CayleyHamilton
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_sInf_sSup_dominantIndices_charpoly_eq_add.ModularCurve.UVCrossingModel"

open AnnulusNF in

theorem solution
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    [Module.Free W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})]
    [Module.Finite W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})]
    (hΔ : (Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x}) : ℤ) =
      sInf (dominantIndices (IsDiscreteValuationRing.addVal W) e 0 ab) -
        sSup (dominantIndices (IsDiscreteValuationRing.addVal W) e e ab)) :
    ∃ n₀ : ℤ, ∀ q : ℕ, 1 ≤ q →
      (∀ p : ℕ, p + 1 ≤ q * e →
        sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p
            (((LinearMap.mulLeft W (Ideal.Quotient.mk (Ideal.span {x}) (U (ϖ ^ e)))).charpoly : PowerSeries W), 0)) =
          sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab) + n₀) ∧
      (∀ p : ℕ, 1 ≤ p → p ≤ q * e →
        sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p
            (((LinearMap.mulLeft W (Ideal.Quotient.mk (Ideal.span {x}) (U (ϖ ^ e)))).charpoly : PowerSeries W), 0)) =
          sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) p ab) + n₀) := by
  classical
  set χ := (LinearMap.mulLeft W (Ideal.Quotient.mk (Ideal.span {x}) (U (ϖ ^ e)))).charpoly with hχdef
  have hmon : χ.Monic := LinearMap.charpoly_monic _
  have hdeg : χ.natDegree = Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x}) :=
    LinearMap.charpoly_natDegree _

  obtain ⟨y, hy⟩ : ∃ y, aeval (U (ϖ ^ e)) χ = x * y := by
    have hmem := aeval_charpoly_mulLeft_mk_mem (A := W) (Ideal.span {x}) (U (ϖ ^ e))
    rw [Ideal.mem_span_singleton'] at hmem
    obtain ⟨y, hy⟩ := hmem
    exact ⟨y, by rw [← hy, mul_comm]⟩
  have hxy0 : x * y ≠ 0 := by rw [← hy]; exact aeval_U_ne_zero_of_monic ϖ hϖ e he χ hmon
  have hy0 : y ≠ 0 := by rintro rfl; exact hxy0 (mul_zero x)
  have habxy : mk (ϖ ^ e) (inU ((χ : PowerSeries W), (0 : PowerSeries W)).1 +
      inV ((χ : PowerSeries W), (0 : PowerSeries W)).2) = x * y := by
    rw [← hy]; exact mk_normalForm_polynomial _ χ
  have hb'' : PowerSeries.constantCoeff ((χ : PowerSeries W), (0 : PowerSeries W)).2 = 0 := map_zero _

  have hmax : maximalIdeal W = Ideal.span {ϖ} := (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ
  haveI : IsAdicComplete (Ideal.span {ϖ}) W := hmax ▸ (inferInstance : IsAdicComplete (maximalIdeal W) W)
  obtain ⟨aby, hby, haby⟩ := exists_normalForm ϖ e he y
  refine ⟨sSup (dominantIndices (IsDiscreteValuationRing.addVal W) e e aby), fun q hq => ?_⟩

  have hE : 1 ≤ q * e := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
  have hv0 : (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) 0 = ⊤ := vq_zero q hq
  have hv1 : (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) 1 = 0 := by
    simp only [IsDiscreteValuationRing.addVal_one, mul_zero]
  have hA := fun p => sInf_dominantIndices_mul_and_sSup_dominantIndices_mul ϖ hϖ e he q hq x hx ab hb habx y hy0
    aby hby haby _ hb'' habxy p
  have hfin : ∀ s, (⨅ n, termOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) s aby n) < ⊤ :=
    fun s => iInf_termOrder_lt_top (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (vq_eq_top q) (ϖ ^ e) (q * e) s aby hby (haby ▸ hy0)
  have hbd0 := sInf_le_natDegree_and_sSup_nonneg_of_monic (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) hv0 hv1 (q * e) 0 χ hmon
  have hbdE := sInf_le_natDegree_and_sSup_nonneg_of_monic (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) hv0 hv1 (q * e) (q * e) χ hmon
  have hΔq : (Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x}) : ℤ) =
      sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) 0 ab) - sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) (q * e) ab) := by
    rw [P1Arch.dominantIndices_scaled_zero q e hq ab, P1Arch.dominantIndices_scaled_top q e hq ab]; exact hΔ
  have hA0 := (hA 0).1 (by omega)
  have hAE := (hA (q * e)).2 hE le_rfl

  have hle : sInf (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) 0 aby) ≤ sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) (q * e) aby) := by
    have h1 := hbd0.1
    have h2 := hbdE.2
    rw [hdeg] at h1
    linarith
  obtain ⟨hI, hS⟩ := sInf_sSup_dominantIndices_eq_of_sInf_le_sSup (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) hv0 (q * e) hE aby hby hfin hle
  have hn₀ : sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) (q * e) aby) =
      sSup (dominantIndices (IsDiscreteValuationRing.addVal W) e e aby) := by
    rw [P1Arch.dominantIndices_scaled_top q e hq aby]
  refine ⟨fun p hpe => ?_, fun p hp1 hpe => ?_⟩
  · rw [(hA p).1 hpe, hI p hpe, hn₀]
  · rw [(hA p).2 hp1 hpe, hS p hp1 hpe, hn₀]
