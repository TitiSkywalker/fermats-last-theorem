import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Quandle
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.MvPowerSeries.Equiv
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.PowerSeries.WeierstrassPreparation
import Mathlib.RingTheory.TotallySplit
import Mathlib
import Definitions.Def_ModularCurve_UVCrossingModel
import Definitions.Def_ModularCurve_UVCrossingGaussOrder
import Definitions.Def_ModularCurve_UVCrossingDominantIndices
import Definitions.Def_ModularCurve_UVCrossingChart
import Theorems.Thm_ModularCurve_UVCrossingModel_isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete
import Theorems.Thm_ModularCurve_UVCrossingModel_gaussOrder_mul
import Theorems.Thm_ModularCurve_UVCrossingModel_sInf_dominantIndices_zero_mul_and_sSup_dominantIndices_mul
namespace P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem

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

end AnnulusNF

namespace AnnulusNF

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"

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

end AnnulusNF

namespace AnnulusG1

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel Finset"

variable {W : Type*} [CommRing W]

end AnnulusG1

namespace AnnulusNF

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel Finset"

variable {W : Type*} [CommRing W]

end AnnulusNF

namespace AnnulusStepA

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel Finset P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.AnnulusNF P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.AnnulusG1"

variable {W : Type*} [CommRing W]

end AnnulusStepA

set_option autoImplicit false

namespace AnnulusSlope

end AnnulusSlope

namespace AnnulusStepA

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel Finset P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.AnnulusNF P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.AnnulusG1"

variable {W : Type*} [CommRing W]

end AnnulusStepA

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"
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

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"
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

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete UVCrossingModel.range_chartHom_eq_fixedSubring UVCrossingModel.exists_mem_fixedSubring_eq_add_mul_U UVCrossingModel.chartHom_C UVCrossingModel.isNoetherianRing UVCrossingModel.sInf_dominantIndices_zero_mul_and_sSup_dominantIndices_mul"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V const constHom constHom_apply mk_surjective crossingSwap crossingSwap_mk S D fixedSubring mem_fixedSubring_iff inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop chartHom isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete range_chartHom_eq_fixedSubring exists_mem_fixedSubring_eq_add_mul_U chartHom_C isNoetherianRing gaussOrder_mul sInf_dominantIndices_zero_mul_and_sSup_dominantIndices_mul"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale"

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

end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve"

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"

namespace P1Branch

variable {W : Type u} [CommRing W]

noncomputable def keepVar (s : Fin 2) : Fin 2 → PowerSeries W :=
  fun i => if i = s then PowerSeries.X else 0

theorem hasSubst_keepVar (s : Fin 2) : MvPowerSeries.HasSubst (keepVar (W := W) s) := by
  apply MvPowerSeries.hasSubst_of_constantCoeff_zero
  intro i
  by_cases h : i = s
  · simp only [keepVar, if_pos h]; exact PowerSeries.constantCoeff_X
  · simp [keepVar, h]

noncomputable def keepHom (s : Fin 2) : MvPowerSeries (Fin 2) W →ₐ[W] PowerSeries W :=
  MvPowerSeries.substAlgHom (hasSubst_keepVar s)

theorem keepHom_X_self (s : Fin 2) : keepHom (W := W) s (MvPowerSeries.X s) = PowerSeries.X := by
  unfold keepHom
  rw [MvPowerSeries.substAlgHom_X]
  simp [keepVar]

theorem keepHom_X_other (s s' : Fin 2) (h : s' ≠ s) : keepHom (W := W) s (MvPowerSeries.X s') = 0 := by
  unfold keepHom
  rw [MvPowerSeries.substAlgHom_X]
  simp [keepVar, h]

theorem keepHom_C (s : Fin 2) (w : W) : keepHom (W := W) s (MvPowerSeries.C w) = PowerSeries.C w := by
  unfold keepHom
  rw [MvPowerSeries.substAlgHom_apply, MvPowerSeries.subst_C]
  rfl

variable [IsLocalRing W]

noncomputable def branchRed₀ (s : Fin 2) : MvPowerSeries (Fin 2) W →+* PowerSeries (ResidueField W) :=
  (PowerSeries.map (residue W)).comp (keepHom s).toRingHom

theorem branchRed₀_X_self (s : Fin 2) : branchRed₀ (W := W) s (MvPowerSeries.X s) = PowerSeries.X := by
  simp [branchRed₀, keepHom_X_self]

theorem branchRed₀_X_other (s s' : Fin 2) (h : s' ≠ s) : branchRed₀ (W := W) s (MvPowerSeries.X s') = 0 := by
  simp [branchRed₀, keepHom_X_other s s' h]

theorem branchRed₀_C (s : Fin 2) (w : W) : branchRed₀ (W := W) s (MvPowerSeries.C w) = PowerSeries.C (residue W w) := by
  simp [branchRed₀, keepHom_C]

theorem branchRed₀_crossing (s : Fin 2) (ϖ : W) (hϖ : ϖ ∈ maximalIdeal W) (e : ℕ) (he : 1 ≤ e) :
    branchRed₀ (W := W) s ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 - MvPowerSeries.C (ϖ ^ e)) = 0 := by
  have hres : residue W (ϖ ^ e) = 0 := by
    rw [map_pow, (residue_eq_zero_iff _).mpr hϖ, zero_pow (by omega)]
  rw [map_sub, map_mul, branchRed₀_C, hres, map_zero, sub_zero]
  obtain rfl | rfl : s = 0 ∨ s = 1 := by fin_cases s <;> simp
  · rw [branchRed₀_X_other (W := W) 0 1 (by decide), mul_zero]
  · rw [branchRed₀_X_other (W := W) 1 0 (by decide), zero_mul]

noncomputable def branchRed (s : Fin 2) (ϖ : W) (hϖ : ϖ ∈ maximalIdeal W) (e : ℕ) (he : 1 ≤ e) :
    UVCrossingModel W (ϖ ^ e) →+* PowerSeries (ResidueField W) :=
  Ideal.Quotient.lift (uvCrossingIdeal W (ϖ ^ e)) (branchRed₀ s)
    (fun f hf => by
      rw [uvCrossingIdeal, Ideal.mem_span_singleton] at hf
      obtain ⟨g, rfl⟩ := hf
      rw [map_mul, branchRed₀_crossing s ϖ hϖ e he, zero_mul])

theorem branchRed_mk (s : Fin 2) (ϖ : W) (hϖ : ϖ ∈ maximalIdeal W) (e : ℕ) (he : 1 ≤ e) (F : MvPowerSeries (Fin 2) W) :
    branchRed s ϖ hϖ e he (mk (ϖ ^ e) F) = branchRed₀ s F := rfl

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"

namespace P1Branch

variable {W : Type u} [CommRing W]

theorem coeff_keepHom (s : Fin 2) (F : MvPowerSeries (Fin 2) W) (n : ℕ) :
    PowerSeries.coeff n (keepHom s F) = MvPowerSeries.coeff (Finsupp.single s n) F := by
  classical
  unfold keepHom
  rw [MvPowerSeries.substAlgHom_apply, PowerSeries.coeff, MvPowerSeries.coeff_subst (hasSubst_keepVar s)]
  rw [finsum_eq_single _ (Finsupp.single s n)]
  have hk : keepVar (W := W) s s = PowerSeries.X := by simp [keepVar]
  ·
    rw [Finsupp.prod_single_index (by simp), hk, smul_eq_mul]
    rw [show (MvPowerSeries.coeff (Finsupp.single () n)) ((PowerSeries.X : PowerSeries W) ^ n) =
      PowerSeries.coeff n ((PowerSeries.X : PowerSeries W) ^ n) from rfl, PowerSeries.coeff_X_pow_self, mul_one]
  · intro d hd

    by_cases hoff : d (if s = 0 then 1 else 0) = 0
    · have hds : d = Finsupp.single s (d s) := by
        ext i
        obtain rfl | rfl : s = 0 ∨ s = 1 := by fin_cases s <;> simp
        all_goals obtain rfl | rfl : i = 0 ∨ i = 1 := by fin_cases i <;> simp
        all_goals simp_all
      have hne : d s ≠ n := fun h => hd (by rw [hds, h])
      have hk : keepVar (W := W) s s = PowerSeries.X := by simp [keepVar]
      rw [hds, Finsupp.prod_single_index (by simp), hk, smul_eq_mul]
      rw [show (MvPowerSeries.coeff (Finsupp.single () n)) ((PowerSeries.X : PowerSeries W) ^ d s) =
        PowerSeries.coeff n ((PowerSeries.X : PowerSeries W) ^ d s) from rfl, PowerSeries.coeff_X_pow,
        if_neg (Ne.symm hne), mul_zero]
    ·
      set t : Fin 2 := if s = 0 then 1 else 0 with ht
      have hts : t ≠ s := by obtain rfl | rfl : s = 0 ∨ s = 1 := by fin_cases s <;> simp
                             all_goals simp [ht]
      have hmem : t ∈ d.support := Finsupp.mem_support_iff.mpr hoff
      have hzero : (d.prod fun i k => keepVar (W := W) s i ^ k) = 0 := by
        rw [Finsupp.prod, Finset.prod_eq_zero hmem]
        simp [keepVar, hts, zero_pow hoff]
      rw [hzero, map_zero, smul_zero]

theorem keepHom_zero_inU_add_inV (a b : PowerSeries W) (hb : PowerSeries.constantCoeff b = 0) :
    keepHom 0 (inU a + inV b) = a := by
  ext n
  rw [coeff_keepHom, map_add, coeff_inU, coeff_inV]
  simp only [Finsupp.single_apply]
  by_cases hn : n = 0
  · subst hn; simp [hb]
  · simp [hn]

theorem keepHom_one_inU_add_inV (a b : PowerSeries W) (hb : PowerSeries.constantCoeff b = 0) :
    keepHom 1 (inU a + inV b) = PowerSeries.C (PowerSeries.constantCoeff a) + b := by
  ext n
  rw [coeff_keepHom, map_add, coeff_inU, coeff_inV, map_add]
  simp only [Finsupp.single_apply]
  by_cases hn : n = 0
  · subst hn; simp [hb]
  · simp [hn, PowerSeries.coeff_C]

variable [IsLocalRing W]

theorem branchRed_zero_normalForm (ϖ : W) (hϖ : ϖ ∈ maximalIdeal W) (e : ℕ) (he : 1 ≤ e)
    (a b : PowerSeries W) (hb : PowerSeries.constantCoeff b = 0) :
    branchRed 0 ϖ hϖ e he (mk (ϖ ^ e) (inU a + inV b)) = PowerSeries.map (residue W) a := by
  rw [branchRed_mk, branchRed₀, RingHom.comp_apply, AlgHom.toRingHom_eq_coe, RingHom.coe_coe,
    keepHom_zero_inU_add_inV a b hb]

theorem branchRed_one_normalForm (ϖ : W) (hϖ : ϖ ∈ maximalIdeal W) (e : ℕ) (he : 1 ≤ e)
    (a b : PowerSeries W) (hb : PowerSeries.constantCoeff b = 0) :
    branchRed 1 ϖ hϖ e he (mk (ϖ ^ e) (inU a + inV b)) =
      PowerSeries.C (residue W (PowerSeries.constantCoeff a)) + PowerSeries.map (residue W) b := by
  rw [branchRed_mk, branchRed₀, RingHom.comp_apply, AlgHom.toRingHom_eq_coe, RingHom.coe_coe,
    keepHom_one_inU_add_inV a b hb, map_add, PowerSeries.map_C]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"

namespace P1Branch

open AnnulusNF

variable {W : Type u} [CommRing W]

variable [IsDomain W] [IsDiscreteValuationRing W]

theorem varpi_mem (ϖ : W) (hϖ : Irreducible ϖ) : ϖ ∈ maximalIdeal W :=
  (Irreducible.maximalIdeal_eq hϖ) ▸ Ideal.mem_span_singleton_self ϖ

theorem residue_eq_zero_iff_dvd (ϖ : W) (hϖ : Irreducible ϖ) (w : W) : residue W w = 0 ↔ ϖ ∣ w := by
  rw [residue_eq_zero_iff, Irreducible.maximalIdeal_eq hϖ, Ideal.mem_span_singleton]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"

namespace P1Branch

open AnnulusNF

variable {W : Type u} [CommRing W]

theorem algebraMap_eq_const (π w : W) : algebraMap W (UVCrossingModel W π) w = const π w := by
  rw [IsScalarTower.algebraMap_apply W (MvPowerSeries (Fin 2) W) (UVCrossingModel W π),
    MvPowerSeries.algebraMap_apply, Ideal.Quotient.algebraMap_eq]
  rfl

variable [IsDomain W] [IsDiscreteValuationRing W]

theorem branchRed_const (s : Fin 2) (ϖ : W) (hϖm : ϖ ∈ maximalIdeal W) (e : ℕ) (he : 1 ≤ e) (w : W) :
    branchRed s ϖ hϖm e he (const (ϖ ^ e) w) = PowerSeries.C (residue W w) := by
  change branchRed s ϖ hϖm e he (mk (ϖ ^ e) (MvPowerSeries.C w)) = _
  rw [branchRed_mk, branchRed₀_C]

variable [IsAdicComplete (maximalIdeal W) W]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete UVCrossingModel.range_chartHom_eq_fixedSubring UVCrossingModel.exists_mem_fixedSubring_eq_add_mul_U UVCrossingModel.chartHom_C UVCrossingModel.isNoetherianRing UVCrossingModel.sInf_dominantIndices_zero_mul_and_sSup_dominantIndices_mul"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V const constHom constHom_apply mk_surjective crossingSwap crossingSwap_mk S D fixedSubring mem_fixedSubring_iff inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop chartHom isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete range_chartHom_eq_fixedSubring exists_mem_fixedSubring_eq_add_mul_U chartHom_C isNoetherianRing gaussOrder_mul sInf_dominantIndices_zero_mul_and_sSup_dominantIndices_mul"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale"

section KinkGeneral
variable {W : Type u} [CommRing W]

end KinkGeneral
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"

section Monotone
variable {W : Type u} [CommRing W]

end Monotone
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"

end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"

namespace P1Branch

open AnnulusNF

variable {W : Type u} [CommRing W]

theorem constantCoeff_keepHom_eq (F : MvPowerSeries (Fin 2) W) :
    PowerSeries.constantCoeff (keepHom 0 F) = PowerSeries.constantCoeff (keepHom 1 F) := by
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, ← PowerSeries.coeff_zero_eq_constantCoeff_apply,
    coeff_keepHom, coeff_keepHom, Finsupp.single_zero, Finsupp.single_zero]

variable [IsDomain W] [IsDiscreteValuationRing W]

theorem constantCoeff_branchRed_eq (ϖ : W) (hϖm : ϖ ∈ maximalIdeal W) (e : ℕ) (he : 1 ≤ e)
    (z : UVCrossingModel W (ϖ ^ e)) :
    PowerSeries.constantCoeff (branchRed 0 ϖ hϖm e he z) = PowerSeries.constantCoeff (branchRed 1 ϖ hϖm e he z) := by
  obtain ⟨F, rfl⟩ := mk_surjective (ϖ ^ e) z
  rw [branchRed_mk, branchRed_mk]
  simp only [branchRed₀, RingHom.comp_apply, AlgHom.toRingHom_eq_coe, RingHom.coe_coe]
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, ← PowerSeries.coeff_zero_eq_constantCoeff_apply,
    PowerSeries.coeff_map, PowerSeries.coeff_map, PowerSeries.coeff_zero_eq_constantCoeff_apply,
    PowerSeries.coeff_zero_eq_constantCoeff_apply, constantCoeff_keepHom_eq]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"

namespace P1Branch

open AnnulusNF

variable {W : Type u} [CommRing W]

noncomputable def shift (p : PowerSeries W) : PowerSeries W := PowerSeries.mk fun i => PowerSeries.coeff (i + 1) p

@[scoped simp] theorem coeff_shift (p : PowerSeries W) (i : ℕ) : PowerSeries.coeff i (shift p) = PowerSeries.coeff (i + 1) p := by
  simp [shift]

theorem coeff_shift_iterate (p : PowerSeries W) (k i : ℕ) :
    PowerSeries.coeff i (shift^[k] p) = PowerSeries.coeff (i + k) p := by
  induction k generalizing p with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply, ih (shift p), coeff_shift, Nat.add_assoc, Nat.add_comm k 1]

theorem constantCoeff_shift_iterate (p : PowerSeries W) (k : ℕ) :
    PowerSeries.constantCoeff (shift^[k] p) = PowerSeries.coeff k p := by
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, coeff_shift_iterate, Nat.zero_add]

theorem ij_eq_zero_iff (i j : ℕ) : ij i j = (0 : Fin 2 →₀ ℕ) ↔ i = 0 ∧ j = 0 := by
  constructor
  · intro h
    exact ⟨by simpa [ij_apply_zero] using congrArg (fun f : Fin 2 →₀ ℕ => f 0) h,
      by simpa [ij_apply_one] using congrArg (fun f : Fin 2 →₀ ℕ => f 1) h⟩
  · rintro ⟨rfl, rfl⟩
    simp [ij]

theorem coeff_X_zero_mul (G : MvPowerSeries (Fin 2) W) (d : Fin 2 →₀ ℕ) :
    MvPowerSeries.coeff d ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * G) =
      if 1 ≤ d 0 then MvPowerSeries.coeff (ij (d 0 - 1) (d 1)) G else 0 := by
  have hX : (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) = MvPowerSeries.monomial (ij 1 0) 1 := by
    rw [MvPowerSeries.X]; simp [ij]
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

theorem coeff_X_one_mul (G : MvPowerSeries (Fin 2) W) (d : Fin 2 →₀ ℕ) :
    MvPowerSeries.coeff d ((MvPowerSeries.X 1 : MvPowerSeries (Fin 2) W) * G) =
      if 1 ≤ d 1 then MvPowerSeries.coeff (ij (d 0) (d 1 - 1)) G else 0 := by
  have hX : (MvPowerSeries.X 1 : MvPowerSeries (Fin 2) W) = MvPowerSeries.monomial (ij 0 1) 1 := by
    rw [MvPowerSeries.X]; simp [ij]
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

theorem inU_eq_C_add_X_mul (p : PowerSeries W) :
    inU p = MvPowerSeries.C (PowerSeries.constantCoeff p) + MvPowerSeries.X 0 * inU (shift p) := by
  classical
  ext d
  obtain ⟨i, j, rfl⟩ : ∃ i j, d = ij i j := ⟨d 0, d 1, eq_ij d⟩
  rw [map_add, coeff_X_zero_mul, MvPowerSeries.coeff_C, coeff_inU]
  simp only [ij_apply_zero, ij_apply_one, ij_eq_zero_iff]
  rcases i with _ | i <;> rcases j with _ | j <;> simp [coeff_inU, ij_apply_zero, ij_apply_one]

theorem inV_eq_C_add_X_mul (q : PowerSeries W) :
    inV q = MvPowerSeries.C (PowerSeries.constantCoeff q) + MvPowerSeries.X 1 * inV (shift q) := by
  classical
  ext d
  obtain ⟨i, j, rfl⟩ : ∃ i j, d = ij i j := ⟨d 0, d 1, eq_ij d⟩
  rw [map_add, coeff_X_one_mul, MvPowerSeries.coeff_C, coeff_inV]
  simp only [ij_apply_zero, ij_apply_one, ij_eq_zero_iff]
  rcases i with _ | i <;> rcases j with _ | j <;> simp [coeff_inV, ij_apply_zero, ij_apply_one]

theorem inU_eq_sum_add_X_pow_mul (p : PowerSeries W) (m : ℕ) :
    inU p = (∑ i ∈ Finset.range m, MvPowerSeries.C (PowerSeries.coeff i p) * MvPowerSeries.X 0 ^ i) +
      MvPowerSeries.X 0 ^ m * inU (shift^[m] p) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, Function.iterate_succ_apply' shift m p, ← constantCoeff_shift_iterate p m]
    conv_lhs => rw [ih, inU_eq_C_add_X_mul (shift^[m] p)]
    ring

theorem inV_eq_sum_add_X_pow_mul (q : PowerSeries W) (n : ℕ) :
    inV q = (∑ j ∈ Finset.range n, MvPowerSeries.C (PowerSeries.coeff j q) * MvPowerSeries.X 1 ^ j) +
      MvPowerSeries.X 1 ^ n * inV (shift^[n] q) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, Function.iterate_succ_apply' shift n q, ← constantCoeff_shift_iterate q n]
    conv_lhs => rw [ih, inV_eq_C_add_X_mul (shift^[n] q)]
    ring

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

namespace P1Branch

open AnnulusNF

variable {W : Type u} [CommRing W]

theorem mk_C (π w : W) : mk π (MvPowerSeries.C w) = const π w := rfl

theorem mk_X_zero (π : W) : mk π (MvPowerSeries.X 0) = U π := rfl

theorem mk_X_one (π : W) : mk π (MvPowerSeries.X 1) = V π := rfl

theorem const_mul (π a b : W) : const π (a * b) = const π a * const π b := by
  rw [← constHom_apply, ← constHom_apply, ← constHom_apply, map_mul]

theorem U_mul_V (π : W) : U π * V π = const π π := by
  show mk π (MvPowerSeries.X 0) * mk π (MvPowerSeries.X 1) = mk π (MvPowerSeries.C π)
  rw [← map_mul]
  change Ideal.Quotient.mk _ _ = Ideal.Quotient.mk _ _
  rw [Ideal.Quotient.eq]
  exact Ideal.subset_span rfl

theorem coeff_zero_inU (q : PowerSeries W) :
    MvPowerSeries.coeff (0 : Fin 2 →₀ ℕ) (inU q) = PowerSeries.constantCoeff q := by
  rw [coeff_inU]; simp

theorem coeff_zero_inV (q : PowerSeries W) :
    MvPowerSeries.coeff (0 : Fin 2 →₀ ℕ) (inV q) = PowerSeries.constantCoeff q := by
  rw [coeff_inV]; simp

theorem isUnit_inU {q : PowerSeries W} (hq : IsUnit (PowerSeries.constantCoeff q)) : IsUnit (inU q) := by
  rw [MvPowerSeries.isUnit_iff_constantCoeff, ← MvPowerSeries.coeff_zero_eq_constantCoeff_apply, coeff_zero_inU]
  exact hq

theorem isUnit_inV {q : PowerSeries W} (hq : IsUnit (PowerSeries.constantCoeff q)) : IsUnit (inV q) := by
  rw [MvPowerSeries.isUnit_iff_constantCoeff, ← MvPowerSeries.coeff_zero_eq_constantCoeff_apply, coeff_zero_inV]
  exact hq

theorem exists_mk_inU_eq (π ϖ : W) (a : PowerSeries W) (m : ℕ) (ha : ∀ i < m, ϖ ∣ PowerSeries.coeff i a) :
    ∃ y, mk π (inU a) = const π ϖ * y + U π ^ m * mk π (inU (shift^[m] a)) := by
  have hc : ∀ i, ∃ c : W, i < m → PowerSeries.coeff i a = ϖ * c := by
    intro i
    by_cases hi : i < m
    · obtain ⟨c, hc⟩ := ha i hi
      exact ⟨c, fun _ => hc⟩
    · exact ⟨0, fun h => absurd h hi⟩
  choose c hc using hc
  refine ⟨∑ i ∈ Finset.range m, const π (c i) * U π ^ i, ?_⟩
  rw [inU_eq_sum_add_X_pow_mul a m]
  simp only [map_add, map_sum, map_mul, map_pow, mk_C, mk_X_zero, Finset.mul_sum]
  congr 1
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [hc i (Finset.mem_range.1 hi), const_mul, mul_assoc]

theorem exists_mk_inV_eq (π ϖ : W) (b : PowerSeries W) (n : ℕ) (hb : ∀ j < n, ϖ ∣ PowerSeries.coeff j b) :
    ∃ y, mk π (inV b) = const π ϖ * y + V π ^ n * mk π (inV (shift^[n] b)) := by
  have hc : ∀ j, ∃ c : W, j < n → PowerSeries.coeff j b = ϖ * c := by
    intro j
    by_cases hj : j < n
    · obtain ⟨c, hc⟩ := hb j hj
      exact ⟨c, fun _ => hc⟩
    · exact ⟨0, fun h => absurd h hj⟩
  choose c hc using hc
  refine ⟨∑ j ∈ Finset.range n, const π (c j) * V π ^ j, ?_⟩
  rw [inV_eq_sum_add_X_pow_mul b n]
  simp only [map_add, map_sum, map_mul, map_pow, mk_C, mk_X_one, Finset.mul_sum]
  congr 1
  refine Finset.sum_congr rfl fun j hj => ?_
  rw [hc j (Finset.mem_range.1 hj), const_mul, mul_assoc]

variable [IsDomain W] [IsDiscreteValuationRing W]

theorem dvd_of_not_isUnit (ϖ : W) (hϖ : Irreducible ϖ) {w : W} (hw : ¬ IsUnit w) : ϖ ∣ w := by
  rw [← Ideal.mem_span_singleton, ← Irreducible.maximalIdeal_eq hϖ]
  exact (IsLocalRing.mem_maximalIdeal w).mpr hw

variable [IsAdicComplete (maximalIdeal W) W]

theorem relations_quotient_span_pair (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e))
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (m n : ℕ) (hm : IsUnit (PowerSeries.coeff m ab.1)) (hm' : ∀ i < m, ¬ IsUnit (PowerSeries.coeff i ab.1))
    (hn1 : 1 ≤ n) (hn : IsUnit (PowerSeries.coeff n ab.2)) (hn' : ∀ j < n, ¬ IsUnit (PowerSeries.coeff j ab.2))
    (h0 : ¬ IsUnit (PowerSeries.constantCoeff ab.1)) :
    let J : Ideal (UVCrossingModel W (ϖ ^ e)) := Ideal.span {x, const (ϖ ^ e) ϖ}
    U (ϖ ^ e) ^ (m + 1) ∈ J ∧ V (ϖ ^ e) ^ (n + 1) ∈ J ∧ U (ϖ ^ e) * V (ϖ ^ e) ∈ J ∧
      ∃ c : W, IsUnit c ∧ U (ϖ ^ e) ^ m - const (ϖ ^ e) c * V (ϖ ^ e) ^ n ∈ J := by
  intro J
  have hxJ : x ∈ J := Ideal.subset_span (by simp)
  have hϖJm : const (ϖ ^ e) ϖ ∈ J := Ideal.subset_span (by simp)
  clear_value J

  obtain ⟨m, rfl⟩ : ∃ m', m = m' + 1 := by
    rcases m with _ | m
    · exact absurd (by simpa using hm) h0
    · exact ⟨m, rfl⟩
  obtain ⟨n, rfl⟩ : ∃ n', n = n' + 1 := ⟨n - 1, by omega⟩

  obtain ⟨π, hπ⟩ : ∃ π : UVCrossingModel W (ϖ ^ e) →+* UVCrossingModel W (ϖ ^ e) ⧸ J,
      π = Ideal.Quotient.mk J := ⟨_, rfl⟩
  have hmemJ : ∀ z, z ∈ J ↔ π z = 0 := fun z => by rw [hπ, Ideal.Quotient.eq_zero_iff_mem]
  obtain ⟨κ, hκ⟩ : ∃ κ : W →+* UVCrossingModel W (ϖ ^ e) ⧸ J, ∀ w, κ w = π (const (ϖ ^ e) w) :=
    ⟨π.comp (constHom (ϖ ^ e)), fun w => rfl⟩
  clear hπ
  have hxJ' : π x = 0 := (hmemJ x).1 hxJ
  have hϖJ' : π (const (ϖ ^ e) ϖ) = 0 := (hmemJ _).1 hϖJm

  have huv : π (U (ϖ ^ e)) * π (V (ϖ ^ e)) = 0 := by
    obtain ⟨e', rfl⟩ : ∃ e', e = e' + 1 := ⟨e - 1, by omega⟩
    have h : π (U (ϖ ^ (e' + 1))) * π (V (ϖ ^ (e' + 1))) =
        π (const (ϖ ^ (e' + 1)) ϖ) * π (const (ϖ ^ (e' + 1)) (ϖ ^ e')) := by
      rw [← map_mul, ← map_mul, U_mul_V, ← const_mul, ← pow_succ']
    linear_combination h + π (const (ϖ ^ (e' + 1)) (ϖ ^ e')) * hϖJ'

  have ha : ∀ i < m + 1, ϖ ∣ PowerSeries.coeff i ab.1 := fun i hi => dvd_of_not_isUnit ϖ hϖ (hm' i hi)
  have hb' : ∀ j < n + 1, ϖ ∣ PowerSeries.coeff j ab.2 := fun j hj => dvd_of_not_isUnit ϖ hϖ (hn' j hj)
  obtain ⟨y₁, hy₁⟩ := exists_mk_inU_eq (ϖ ^ e) ϖ ab.1 (m + 1) ha
  obtain ⟨y₂, hy₂⟩ := exists_mk_inV_eq (ϖ ^ e) ϖ ab.2 (n + 1) hb'
  have hAu : IsUnit (π (mk (ϖ ^ e) (inU (shift^[m + 1] ab.1)))) :=
    ((isUnit_inU (by rw [constantCoeff_shift_iterate]; exact hm)).map _).map _
  have hBu : IsUnit (π (mk (ϖ ^ e) (inV (shift^[n + 1] ab.2)))) :=
    ((isUnit_inV (by rw [constantCoeff_shift_iterate]; exact hn)).map _).map _

  have key : π (U (ϖ ^ e)) ^ (m + 1) * π (mk (ϖ ^ e) (inU (shift^[m + 1] ab.1))) +
      π (V (ϖ ^ e)) ^ (n + 1) * π (mk (ϖ ^ e) (inV (shift^[n + 1] ab.2))) = 0 := by
    have hxR : x = const (ϖ ^ e) ϖ * y₁ + U (ϖ ^ e) ^ (m + 1) * mk (ϖ ^ e) (inU (shift^[m + 1] ab.1)) +
        (const (ϖ ^ e) ϖ * y₂ + V (ϖ ^ e) ^ (n + 1) * mk (ϖ ^ e) (inV (shift^[n + 1] ab.2))) := by
      rw [← habx, map_add, hy₁, hy₂]
    have hx := congrArg π hxR
    rw [π.map_add, π.map_add, π.map_add, π.map_mul, π.map_mul, π.map_mul, π.map_mul,
      π.map_pow, π.map_pow] at hx
    linear_combination -hx + hxJ' - (π y₁ + π y₂) * hϖJ'

  have hA' : π (mk (ϖ ^ e) (inU (shift^[m + 1] ab.1))) = κ (PowerSeries.coeff (m + 1) ab.1) +
      π (U (ϖ ^ e)) * π (mk (ϖ ^ e) (inU (shift^[m + 1 + 1] ab.1))) := by
    rw [inU_eq_C_add_X_mul (shift^[m + 1] ab.1), constantCoeff_shift_iterate,
      ← Function.iterate_succ_apply' shift (m + 1), (mk (ϖ ^ e)).map_add, (mk (ϖ ^ e)).map_mul, mk_C, mk_X_zero,
      π.map_add, π.map_mul, hκ]
  have hB' : π (mk (ϖ ^ e) (inV (shift^[n + 1] ab.2))) = κ (PowerSeries.coeff (n + 1) ab.2) +
      π (V (ϖ ^ e)) * π (mk (ϖ ^ e) (inV (shift^[n + 1 + 1] ab.2))) := by
    rw [inV_eq_C_add_X_mul (shift^[n + 1] ab.2), constantCoeff_shift_iterate,
      ← Function.iterate_succ_apply' shift (n + 1), (mk (ϖ ^ e)).map_add, (mk (ϖ ^ e)).map_mul, mk_C, mk_X_one,
      π.map_add, π.map_mul, hκ]

  have H1 : π (U (ϖ ^ e)) ^ (m + 1 + 1) = 0 := by
    have h : π (U (ϖ ^ e)) ^ (m + 1 + 1) * π (mk (ϖ ^ e) (inU (shift^[m + 1] ab.1))) = 0 := by
      linear_combination π (U (ϖ ^ e)) * key -
        π (V (ϖ ^ e)) ^ n * π (mk (ϖ ^ e) (inV (shift^[n + 1] ab.2))) * huv
    obtain ⟨Ainv, hAinv⟩ := hAu.exists_left_inv
    linear_combination Ainv * h - π (U (ϖ ^ e)) ^ (m + 1 + 1) * hAinv
  have H2 : π (V (ϖ ^ e)) ^ (n + 1 + 1) = 0 := by
    have h : π (V (ϖ ^ e)) ^ (n + 1 + 1) * π (mk (ϖ ^ e) (inV (shift^[n + 1] ab.2))) = 0 := by
      linear_combination π (V (ϖ ^ e)) * key -
        π (U (ϖ ^ e)) ^ m * π (mk (ϖ ^ e) (inU (shift^[m + 1] ab.1))) * huv
    obtain ⟨Binv, hBinv⟩ := hBu.exists_left_inv
    linear_combination Binv * h - π (V (ϖ ^ e)) ^ (n + 1 + 1) * hBinv

  have E1 : κ (PowerSeries.coeff (m + 1) ab.1) * π (U (ϖ ^ e)) ^ (m + 1) +
      κ (PowerSeries.coeff (n + 1) ab.2) * π (V (ϖ ^ e)) ^ (n + 1) = 0 := by
    rw [hA', hB'] at key
    linear_combination key - π (mk (ϖ ^ e) (inU (shift^[m + 1 + 1] ab.1))) * H1 -
      π (mk (ϖ ^ e) (inV (shift^[n + 1 + 1] ab.2))) * H2
  obtain ⟨am, ham⟩ := hm
  have E2 : κ (↑am⁻¹ : W) * κ (PowerSeries.coeff (m + 1) ab.1) = 1 := by
    rw [← ham, ← map_mul, Units.inv_mul]
    exact map_one κ
  have hcu : IsUnit (-(↑am⁻¹ * PowerSeries.coeff (n + 1) ab.2)) := ((Units.isUnit am⁻¹).mul hn).neg
  have E3 : κ (-(↑am⁻¹ * PowerSeries.coeff (n + 1) ab.2)) = -(κ (↑am⁻¹ : W) * κ (PowerSeries.coeff (n + 1) ab.2)) := by
    rw [map_neg, map_mul]
  have H3 : π (U (ϖ ^ e)) ^ (m + 1) - κ (-(↑am⁻¹ * PowerSeries.coeff (n + 1) ab.2)) * π (V (ϖ ^ e)) ^ (n + 1) = 0 := by
    linear_combination κ (↑am⁻¹ : W) * E1 - π (U (ϖ ^ e)) ^ (m + 1) * E2 - π (V (ϖ ^ e)) ^ (n + 1) * E3

  refine ⟨(hmemJ _).2 (by rw [map_pow, H1]), (hmemJ _).2 (by rw [map_pow, H2]),
    (hmemJ _).2 (by rw [map_mul, huv]), _, hcu, (hmemJ _).2 ?_⟩
  rw [map_sub, map_mul, map_pow, map_pow, ← hκ, H3]

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

namespace P1Branch

open AnnulusNF

section coeffSums

variable {K : Type*} [CommSemiring K] {N : ℕ}

theorem coeff_sum_C_mul_X_pow (f : Fin N → K) (i : Fin N) :
    PowerSeries.coeff (i : ℕ) (∑ l : Fin N, PowerSeries.C (f l) * PowerSeries.X ^ (l : ℕ)) = f i := by
  rw [map_sum, Finset.sum_eq_single i]
  · rw [PowerSeries.coeff_C_mul_X_pow, if_pos rfl]
  · intro l _ hl
    rw [PowerSeries.coeff_C_mul_X_pow, if_neg (fun h => hl (Fin.ext h).symm)]
  · intro h
    exact absurd (Finset.mem_univ i) h

theorem coeff_sum_C_mul_X_pow_succ (f : Fin N → K) (i : Fin N) :
    PowerSeries.coeff ((i : ℕ) + 1) (∑ l : Fin N, PowerSeries.C (f l) * PowerSeries.X ^ ((l : ℕ) + 1)) = f i := by
  rw [map_sum, Finset.sum_eq_single i]
  · rw [PowerSeries.coeff_C_mul_X_pow, if_pos rfl]
  · intro l _ hl
    rw [PowerSeries.coeff_C_mul_X_pow, if_neg (fun h => hl (Fin.ext (by omega)).symm)]
  · intro h
    exact absurd (Finset.mem_univ i) h

theorem coeff_zero_sum_C_mul_X_pow_succ (f : Fin N → K) :
    PowerSeries.coeff 0 (∑ l : Fin N, PowerSeries.C (f l) * PowerSeries.X ^ ((l : ℕ) + 1)) = 0 := by
  rw [map_sum]
  exact Finset.sum_eq_zero fun l _ => by rw [PowerSeries.coeff_C_mul_X_pow, if_neg (by omega)]

end coeffSums
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

variable {W : Type u} [CommRing W]

section red

variable [IsLocalRing W]

theorem branchRed_zero_U (ϖ : W) (hϖm : ϖ ∈ maximalIdeal W) (e : ℕ) (he : 1 ≤ e) :
    branchRed 0 ϖ hϖm e he (U (ϖ ^ e)) = PowerSeries.X := by
  show branchRed 0 ϖ hϖm e he (mk (ϖ ^ e) (MvPowerSeries.X 0)) = _
  rw [branchRed_mk, branchRed₀_X_self]

theorem branchRed_zero_V (ϖ : W) (hϖm : ϖ ∈ maximalIdeal W) (e : ℕ) (he : 1 ≤ e) :
    branchRed 0 ϖ hϖm e he (V (ϖ ^ e)) = 0 := by
  show branchRed 0 ϖ hϖm e he (mk (ϖ ^ e) (MvPowerSeries.X 1)) = _
  rw [branchRed_mk, branchRed₀_X_other 0 1 (by decide)]

theorem branchRed_one_U (ϖ : W) (hϖm : ϖ ∈ maximalIdeal W) (e : ℕ) (he : 1 ≤ e) :
    branchRed 1 ϖ hϖm e he (U (ϖ ^ e)) = 0 := by
  show branchRed 1 ϖ hϖm e he (mk (ϖ ^ e) (MvPowerSeries.X 0)) = _
  rw [branchRed_mk, branchRed₀_X_other 1 0 (by decide)]

theorem branchRed_one_V (ϖ : W) (hϖm : ϖ ∈ maximalIdeal W) (e : ℕ) (he : 1 ≤ e) :
    branchRed 1 ϖ hϖm e he (V (ϖ ^ e)) = PowerSeries.X := by
  show branchRed 1 ϖ hϖm e he (mk (ϖ ^ e) (MvPowerSeries.X 1)) = _
  rw [branchRed_mk, branchRed₀_X_self]

end red
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

variable [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]

theorem coeffs_mem_of_combination_mem (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e))
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (m n : ℕ) (hm : IsUnit (PowerSeries.coeff m ab.1)) (hm' : ∀ i < m, ¬ IsUnit (PowerSeries.coeff i ab.1))
    (hn1 : 1 ≤ n) (hn : IsUnit (PowerSeries.coeff n ab.2)) (hn' : ∀ j < n, ¬ IsUnit (PowerSeries.coeff j ab.2))
    (h0 : ¬ IsUnit (PowerSeries.constantCoeff ab.1))
    (c : Fin (m + 1) → W) (d : Fin (n - 1) → W)
    (hmem : (∑ i, const (ϖ ^ e) (c i) * U (ϖ ^ e) ^ (i : ℕ)) + (∑ j, const (ϖ ^ e) (d j) * V (ϖ ^ e) ^ ((j : ℕ) + 1))
      ∈ Ideal.span {x, const (ϖ ^ e) ϖ}) :
    (∀ i, ϖ ∣ c i) ∧ (∀ j, ϖ ∣ d j) := by
  classical
  have hϖm := varpi_mem ϖ hϖ
  have hres0 : PowerSeries.C (residue W ϖ) = (0 : PowerSeries (ResidueField W)) := by
    rw [(residue_eq_zero_iff_dvd ϖ hϖ ϖ).mpr (dvd_refl ϖ), map_zero]
  obtain ⟨r, s, hrs⟩ := Ideal.mem_span_pair.1 hmem

  have hx0 : branchRed 0 ϖ hϖm e he x = PowerSeries.map (residue W) ab.1 := by
    rw [← habx, branchRed_zero_normalForm _ _ _ _ ab.1 ab.2 hb]
  have hx1 : branchRed 1 ϖ hϖm e he x = PowerSeries.map (residue W) ab.2 := by
    rw [← habx, branchRed_one_normalForm _ _ _ _ ab.1 ab.2 hb,
      (residue_eq_zero_iff_dvd ϖ hϖ _).mpr (dvd_of_not_isUnit ϖ hϖ h0), map_zero, zero_add]
  have hadvd : PowerSeries.X ^ m ∣ PowerSeries.map (residue W) ab.1 :=
    PowerSeries.X_pow_dvd_iff.mpr fun i hi => by
      rw [PowerSeries.coeff_map, residue_eq_zero_iff_dvd ϖ hϖ]; exact dvd_of_not_isUnit ϖ hϖ (hm' i hi)
  have hbdvd : PowerSeries.X ^ n ∣ PowerSeries.map (residue W) ab.2 :=
    PowerSeries.X_pow_dvd_iff.mpr fun j hj => by
      rw [PowerSeries.coeff_map, residue_eq_zero_iff_dvd ϖ hϖ]; exact dvd_of_not_isUnit ϖ hϖ (hn' j hj)
  have hbne : PowerSeries.map (residue W) ab.2 ≠ 0 := by
    intro hzero
    have := congrArg (PowerSeries.coeff n) hzero
    rw [PowerSeries.coeff_map, map_zero, residue_eq_zero_iff] at this
    exact (IsLocalRing.mem_maximalIdeal _ |>.mp this) hn

  have h0eq : (∑ i : Fin (m + 1), PowerSeries.C (residue W (c i)) * PowerSeries.X ^ (i : ℕ)) =
      branchRed 0 ϖ hϖm e he r * PowerSeries.map (residue W) ab.1 := by
    have h := congrArg (branchRed 0 ϖ hϖm e he) hrs
    simp only [map_add, map_mul, map_sum, map_pow, branchRed_const, branchRed_zero_U, branchRed_zero_V, hx0, hres0,
      mul_zero, add_zero, ne_eq, Nat.succ_ne_zero, not_false_eq_true, zero_pow, Finset.sum_const_zero] at h
    exact h.symm
  have h1eq : PowerSeries.C (residue W (c 0)) +
      (∑ j : Fin (n - 1), PowerSeries.C (residue W (d j)) * PowerSeries.X ^ ((j : ℕ) + 1)) =
      branchRed 1 ϖ hϖm e he r * PowerSeries.map (residue W) ab.2 := by
    have h := congrArg (branchRed 1 ϖ hϖm e he) hrs
    simp only [map_add, map_mul, map_sum, map_pow, branchRed_const, branchRed_one_U, branchRed_one_V, hx1, hres0,
      mul_zero, add_zero] at h
    rw [Fin.sum_univ_succ] at h
    simp only [Fin.val_zero, pow_zero, mul_one, Fin.val_succ, ne_eq, Nat.succ_ne_zero, not_false_eq_true, zero_pow,
      mul_zero, Finset.sum_const_zero, add_zero] at h
    exact h.symm

  have h1dvd : PowerSeries.X ^ n ∣ PowerSeries.C (residue W (c 0)) +
      (∑ j : Fin (n - 1), PowerSeries.C (residue W (d j)) * PowerSeries.X ^ ((j : ℕ) + 1)) := by
    rw [h1eq]; exact Dvd.dvd.mul_left hbdvd _
  have hd : ∀ j : Fin (n - 1), residue W (d j) = 0 := fun j => by
    have := (PowerSeries.X_pow_dvd_iff.mp h1dvd) ((j : ℕ) + 1) (by omega)
    rwa [map_add, PowerSeries.coeff_C, if_neg (Nat.succ_ne_zero _), zero_add, coeff_sum_C_mul_X_pow_succ] at this
  have hc0 : residue W (c 0) = 0 := by
    have := (PowerSeries.X_pow_dvd_iff.mp h1dvd) 0 (by omega)
    rwa [map_add, PowerSeries.coeff_C, if_pos rfl, coeff_zero_sum_C_mul_X_pow_succ, add_zero] at this

  have hr1 : branchRed 1 ϖ hϖm e he r = 0 := by
    have hz : branchRed 1 ϖ hϖm e he r * PowerSeries.map (residue W) ab.2 = 0 := by
      rw [← h1eq, hc0, map_zero, zero_add]
      exact Finset.sum_eq_zero fun j _ => by rw [hd j, map_zero, zero_mul]
    exact (mul_eq_zero.mp hz).resolve_right hbne
  have hr0 : PowerSeries.X ∣ branchRed 0 ϖ hϖm e he r := by
    rw [PowerSeries.X_dvd_iff, constantCoeff_branchRed_eq, hr1, map_zero]

  have h0dvd : PowerSeries.X ^ (m + 1) ∣
      ∑ i : Fin (m + 1), PowerSeries.C (residue W (c i)) * PowerSeries.X ^ (i : ℕ) := by
    rw [h0eq, pow_succ']; exact mul_dvd_mul hr0 hadvd
  have hc : ∀ i : Fin (m + 1), residue W (c i) = 0 := fun i => by
    have := (PowerSeries.X_pow_dvd_iff.mp h0dvd) (i : ℕ) i.2
    rwa [coeff_sum_C_mul_X_pow] at this
  exact ⟨fun i => (residue_eq_zero_iff_dvd ϖ hϖ _).mp (hc i), fun j => (residue_eq_zero_iff_dvd ϖ hϖ _).mp (hd j)⟩

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

namespace P1Branch

open AnnulusNF

variable {W : Type u} [CommRing W]

theorem quotient_mk_const_mul (π : W) (J : Ideal (UVCrossingModel W π)) (w : W) (z : UVCrossingModel W π) :
    Ideal.Quotient.mk J (const π w * z) = w • Ideal.Quotient.mk J z := by
  rw [← algebraMap_eq_const, ← Algebra.smul_def, ← Ideal.Quotient.mkₐ_eq_mk W, map_smul]

theorem const_one (π : W) : const π 1 = 1 := by
  rw [← constHom_apply, map_one]

variable [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]

theorem span_monomials_eq_top (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e))
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (m n : ℕ) (hm : IsUnit (PowerSeries.coeff m ab.1)) (hm' : ∀ i < m, ¬ IsUnit (PowerSeries.coeff i ab.1))
    (hn1 : 1 ≤ n) (hn : IsUnit (PowerSeries.coeff n ab.2)) (hn' : ∀ j < n, ¬ IsUnit (PowerSeries.coeff j ab.2))
    (h0 : ¬ IsUnit (PowerSeries.constantCoeff ab.1)) :
    Submodule.span W
      (Set.range (fun i : Fin (m + 1) => Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) (U (ϖ ^ e) ^ (i : ℕ))) ∪
       Set.range (fun j : Fin (n - 1) => Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) (V (ϖ ^ e) ^ ((j : ℕ) + 1)))) = ⊤ := by
  classical
  haveI : IsAdicComplete (Ideal.span {ϖ}) W :=
    (Irreducible.maximalIdeal_eq hϖ) ▸ (inferInstance : IsAdicComplete (maximalIdeal W) W)

  obtain ⟨hUJ, hVJ, hUVJ, c, hc, hcJ⟩ :=
    relations_quotient_span_pair ϖ hϖ e he x ab hb habx m n hm hm' hn1 hn hn' h0
  obtain ⟨cu, rfl⟩ := hc

  obtain ⟨m, rfl⟩ : ∃ m', m = m' + 1 := by
    rcases m with _ | m
    · exact absurd (by simpa using hm) h0
    · exact ⟨m, rfl⟩
  rw [Submodule.eq_top_iff']
  intro y
  obtain ⟨z, rfl⟩ := Ideal.Quotient.mk_surjective y
  obtain ⟨⟨a', b'⟩, hb', rfl⟩ := exists_normalForm ϖ e he z

  generalize hS : Submodule.span W
      (Set.range (fun i : Fin (m + 1 + 1) => Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) (U (ϖ ^ e) ^ (i : ℕ))) ∪
       Set.range (fun j : Fin (n - 1) => Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) (V (ϖ ^ e) ^ ((j : ℕ) + 1)))) = S
  have hUmem : ∀ i < m + 1 + 1, Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) (U (ϖ ^ e) ^ i) ∈ S := by
    intro i hi; rw [← hS]; exact Submodule.subset_span (Or.inl ⟨⟨i, hi⟩, rfl⟩)
  have hVmem : ∀ j, 1 ≤ j → j < n → Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) (V (ϖ ^ e) ^ j) ∈ S := by
    intro j hj1 hjn; rw [← hS]
    refine Submodule.subset_span (Or.inr ⟨⟨j - 1, by omega⟩, ?_⟩)
    simp only [Nat.sub_add_cancel hj1]
  have hsm : ∀ (w : W) (z : UVCrossingModel W (ϖ ^ e)), Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) z ∈ S →
      Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) (const (ϖ ^ e) w * z) ∈ S := by
    intro w z hz; rw [quotient_mk_const_mul]; exact S.smul_mem w hz
  have hJmem : ∀ z ∈ Ideal.span {x, const (ϖ ^ e) ϖ}, Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) z ∈ S := by
    intro z hz; rw [Ideal.Quotient.eq_zero_iff_mem.2 hz]; exact S.zero_mem
  simp only
  rw [RingHom.map_add, RingHom.map_add]
  refine S.add_mem ?_ ?_
  ·
    have hU : mk (ϖ ^ e) (inU a') = (∑ i ∈ Finset.range (m + 1 + 1), const (ϖ ^ e) (PowerSeries.coeff i a') * U (ϖ ^ e) ^ i) +
        U (ϖ ^ e) ^ (m + 1 + 1) * mk (ϖ ^ e) (inU (shift^[m + 1 + 1] a')) := by
      rw [inU_eq_sum_add_X_pow_mul a' (m + 1 + 1)]
      simp only [map_add, map_sum, map_mul, map_pow, mk_C, mk_X_zero]
    have hqs := map_sum (Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}))
      (fun i => const (ϖ ^ e) (PowerSeries.coeff i a') * U (ϖ ^ e) ^ i) (Finset.range (m + 1 + 1))
    rw [hU, RingHom.map_add, hqs]
    refine S.add_mem (S.sum_mem fun i hi => hsm _ _ (hUmem i (Finset.mem_range.1 hi))) ?_
    exact hJmem _ (Ideal.mul_mem_right _ _ hUJ)
  ·
    have hV : mk (ϖ ^ e) (inV b') = (∑ j ∈ Finset.range n, const (ϖ ^ e) (PowerSeries.coeff j b') * V (ϖ ^ e) ^ j) +
        V (ϖ ^ e) ^ n * mk (ϖ ^ e) (inV (shift^[n] b')) := by
      rw [inV_eq_sum_add_X_pow_mul b' n]
      simp only [map_add, map_sum, map_mul, map_pow, mk_C, mk_X_one]
    have hqs := map_sum (Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}))
      (fun j => const (ϖ ^ e) (PowerSeries.coeff j b') * V (ϖ ^ e) ^ j) (Finset.range n)
    rw [hV, RingHom.map_add, hqs]
    refine S.add_mem (S.sum_mem fun j hj => hsm _ _ ?_) ?_
    · rcases Nat.eq_zero_or_pos j with hj0 | hj1
      · rw [hj0, pow_zero, ← pow_zero (U (ϖ ^ e))]; exact hUmem 0 (by omega)
      · exact hVmem j hj1 (Finset.mem_range.1 hj)
    ·
      have hβ : mk (ϖ ^ e) (inV (shift^[n] b')) =
          const (ϖ ^ e) (PowerSeries.coeff n b') + V (ϖ ^ e) * mk (ϖ ^ e) (inV (shift^[n + 1] b')) := by
        rw [inV_eq_C_add_X_mul (shift^[n] b'), constantCoeff_shift_iterate, ← Function.iterate_succ_apply' shift n,
          map_add, map_mul, mk_C, mk_X_one]
      have hcc : const (ϖ ^ e) (↑cu⁻¹ : W) * const (ϖ ^ e) (↑cu : W) = 1 := by
        rw [← const_mul, Units.inv_mul, const_one]
      have hdiff : V (ϖ ^ e) ^ n * mk (ϖ ^ e) (inV (shift^[n] b')) -
          const (ϖ ^ e) (↑cu⁻¹ * PowerSeries.coeff n b') * U (ϖ ^ e) ^ (m + 1) ∈ Ideal.span {x, const (ϖ ^ e) ϖ} := by
        have hrw : V (ϖ ^ e) ^ n * mk (ϖ ^ e) (inV (shift^[n] b')) -
            const (ϖ ^ e) (↑cu⁻¹ * PowerSeries.coeff n b') * U (ϖ ^ e) ^ (m + 1) =
            (-(const (ϖ ^ e) (↑cu⁻¹ : W) * mk (ϖ ^ e) (inV (shift^[n] b')))) *
                (U (ϖ ^ e) ^ (m + 1) - const (ϖ ^ e) ↑cu * V (ϖ ^ e) ^ n) +
              (const (ϖ ^ e) (↑cu⁻¹ : W) * U (ϖ ^ e) ^ m * mk (ϖ ^ e) (inV (shift^[n + 1] b'))) *
                (U (ϖ ^ e) * V (ϖ ^ e)) := by
          rw [const_mul]
          linear_combination (-(V (ϖ ^ e) ^ n * mk (ϖ ^ e) (inV (shift^[n] b')))) * hcc +
            const (ϖ ^ e) (↑cu⁻¹ : W) * U (ϖ ^ e) ^ (m + 1) * hβ
        rw [hrw]
        exact Ideal.add_mem _ (Ideal.mul_mem_left _ _ hcJ) (Ideal.mul_mem_left _ _ hUVJ)
      rw [Ideal.Quotient.eq.2 hdiff]
      exact hsm _ _ (hUmem (m + 1) (by omega))

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

namespace P1Branch
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

theorem addVal_ne_zero_of_not_isUnit {c : W} (h : ¬ IsUnit c) : 1 ≤ IsDiscreteValuationRing.addVal W c := by
  rw [ENat.one_le_iff_ne_zero]
  exact fun h0 => h (IsDiscreteValuationRing.addVal_eq_zero_iff.mp h0)

theorem sInf_dominantIndices_zero_eq_of_good (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (m : ℕ) (hm : IsUnit (PowerSeries.coeff m ab.1)) (hm' : ∀ i < m, ¬ IsUnit (PowerSeries.coeff i ab.1)) :
    sInf (dominantIndices addv e 0 ab) = m := by
  have hv0 : (addv) 0 = ⊤ := AddValuation.map_zero _

  have hm0 : termOrder addv e 0 ab (m : ℤ) = 0 := by
    rw [termOrder_natCast, mul_zero, Nat.cast_zero, add_zero]
    exact IsDiscreteValuationRing.addVal_eq_zero_iff.mpr hm
  have hinf : (⨅ n : ℤ, termOrder addv e 0 ab n) = 0 :=
    le_antisymm (hm0 ▸ iInf_le _ (m : ℤ)) bot_le
  apply IsLeast.csInf_eq
  constructor
  · rw [mem_dominantIndices_iff _ hv0 _ _ ab hb, hinf, hm0]
  · intro n hn
    rw [mem_dominantIndices_iff _ hv0 _ _ ab hb, hinf] at hn
    cases n with
    | ofNat i =>
      rw [Int.ofNat_eq_natCast, termOrder_natCast, mul_zero, Nat.cast_zero, add_zero] at hn
      by_contra hlt
      push Not at hlt
      rw [Int.ofNat_eq_natCast] at hlt
      have hi : i < m := by exact_mod_cast hlt
      have := addVal_ne_zero_of_not_isUnit (hm' i hi)
      rw [hn] at this
      exact absurd this (by simp)
    | negSucc j =>
      exfalso
      rw [termOrder_negSucc, Nat.sub_zero] at hn
      have : (((j + 1) * e : ℕ) : ℕ∞) ≤ 0 := by rw [← hn]; exact le_add_self
      have h2 : (j + 1) * e = 0 := by exact_mod_cast nonpos_iff_eq_zero.mp this
      have : 1 ≤ (j + 1) * e := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
      omega

theorem sSup_dominantIndices_top_eq_of_good (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (n : ℕ) (hn : IsUnit (PowerSeries.coeff n ab.2) ∨ (n = 0 ∧ IsUnit (PowerSeries.constantCoeff ab.1)))
    (hn' : ∀ j < n, ¬ IsUnit (PowerSeries.coeff j ab.2)) (h0 : n ≠ 0 → ¬ IsUnit (PowerSeries.constantCoeff ab.1)) :
    sSup (dominantIndices addv e e ab) = -(n : ℤ) := by
  have hv0 : (addv) 0 = ⊤ := AddValuation.map_zero _

  have hwit : termOrder addv e e ab (-(n : ℤ)) = 0 := by
    rcases hn with hbn | ⟨rfl, ha0⟩
    · have hn0 : n ≠ 0 := by
        rintro rfl
        rw [PowerSeries.coeff_zero_eq_constantCoeff, hb] at hbn
        exact not_isUnit_zero hbn
      obtain ⟨j, rfl⟩ : ∃ j, n = j + 1 := Nat.exists_eq_succ_of_ne_zero hn0
      rw [show (-((j + 1 : ℕ) : ℤ)) = Int.negSucc j from rfl, termOrder_negSucc, Nat.sub_self, mul_zero, Nat.cast_zero,
        add_zero]
      exact IsDiscreteValuationRing.addVal_eq_zero_iff.mpr hbn
    · rw [Nat.cast_zero, neg_zero, show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl, termOrder_natCast, zero_mul, Nat.cast_zero,
        add_zero, PowerSeries.coeff_zero_eq_constantCoeff]
      exact IsDiscreteValuationRing.addVal_eq_zero_iff.mpr ha0
  have hinf : (⨅ k : ℤ, termOrder addv e e ab k) = 0 :=
    le_antisymm (hwit ▸ iInf_le _ (-(n : ℤ))) bot_le
  apply IsGreatest.csSup_eq
  constructor
  · rw [mem_dominantIndices_iff _ hv0 _ _ ab hb, hinf, hwit]
  · intro k hk
    rw [mem_dominantIndices_iff _ hv0 _ _ ab hb, hinf] at hk
    cases k with
    | ofNat i =>
      rw [Int.ofNat_eq_natCast, termOrder_natCast] at hk

      have hie : ((i * e : ℕ) : ℕ∞) ≤ 0 := by rw [← hk]; exact le_add_self
      have hie0 : i * e = 0 := by exact_mod_cast nonpos_iff_eq_zero.mp hie
      have hi : i = 0 := by rcases Nat.mul_eq_zero.mp hie0 with h | h; exact h; omega
      subst hi
      rw [zero_mul, Nat.cast_zero, add_zero, PowerSeries.coeff_zero_eq_constantCoeff] at hk
      have ha0 : IsUnit (PowerSeries.constantCoeff ab.1) := IsDiscreteValuationRing.addVal_eq_zero_iff.mp hk
      have : n = 0 := by by_contra hne; exact h0 hne ha0
      subst this
      simp
    | negSucc j =>
      rw [termOrder_negSucc, Nat.sub_self, mul_zero, Nat.cast_zero, add_zero] at hk
      have hbj : IsUnit (PowerSeries.coeff (j + 1) ab.2) := IsDiscreteValuationRing.addVal_eq_zero_iff.mp hk
      have : ¬ (j + 1 < n) := fun hlt => hn' _ hlt hbj
      rw [Int.negSucc_eq]
      omega

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

namespace P1Branch

open AnnulusNF

section generic

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

theorem length_quot_span_uniformizer (ϖ : W) (hϖ : Irreducible ϖ) :
    Module.length W (W ⧸ (Ideal.span {ϖ} : Ideal W)) = 1 := by
  rw [Module.length_eq_one_iff, isSimpleModule_iff_quot_maximal]
  refine ⟨Ideal.span {ϖ}, ?_, ⟨LinearEquiv.refl W _⟩⟩
  rw [← (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ]
  exact IsLocalRing.maximalIdeal.isMaximal W

theorem length_eq_card_of_span_eq_top (ϖ : W) (hϖ : Irreducible ϖ) {A : Type*} [AddCommGroup A] [Module W A]
    {ι : Type*} [Fintype ι] (g : ι → A) (hspan : Submodule.span W (Set.range g) = ⊤)
    (hindep : ∀ f : ι → W, ∑ k, f k • g k = 0 → ∀ k, ϖ ∣ f k) (htors : ∀ a : A, ϖ • a = 0) :
    Module.length W A = Fintype.card ι := by
  classical
  let φ : (ι → W) →ₗ[W] A := ∑ k : ι, (LinearMap.proj k).smulRight (g k)
  have hφ : ∀ f, φ f = ∑ k, f k • g k := fun f => by
    simp only [φ, LinearMap.coe_sum, Finset.sum_apply, LinearMap.smulRight_apply, LinearMap.proj_apply]
  have hsurj : Function.Surjective φ := by
    rw [← LinearMap.range_eq_top, eq_top_iff, ← hspan, Submodule.span_le]
    rintro _ ⟨k, rfl⟩
    refine ⟨Pi.single k 1, ?_⟩
    rw [hφ, Finset.sum_eq_single k (fun k' _ hk' => by rw [Pi.single_eq_of_ne hk', zero_smul])
      (fun h => absurd (Finset.mem_univ k) h), Pi.single_eq_same, one_smul]
  have hker : LinearMap.ker φ = Submodule.pi Set.univ (fun _ : ι => (Ideal.span {ϖ} : Ideal W)) := by
    ext f
    rw [LinearMap.mem_ker, Submodule.mem_pi, hφ]
    constructor
    · intro h k _
      exact Ideal.mem_span_singleton.2 (hindep f h k)
    · intro h
      refine Finset.sum_eq_zero fun k _ => ?_
      obtain ⟨c, hc⟩ := Ideal.mem_span_singleton.1 (h k (Set.mem_univ k))
      rw [hc, mul_smul]
      exact htors _
  let E : A ≃ₗ[W] (ι → W ⧸ (Ideal.span {ϖ} : Ideal W)) :=
    (LinearMap.quotKerEquivOfSurjective φ hsurj).symm ≪≫ₗ
      (Submodule.quotEquivOfEq _ _ hker ≪≫ₗ Submodule.quotientPi _)
  rw [E.length_eq, Module.length_pi]
  simp [length_quot_span_uniformizer ϖ hϖ]

end generic
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

variable {W : Type u} [CommRing W]

theorem isUnit_mk_normalForm_of_isUnit (π : W) (a b : PowerSeries W) (hb : PowerSeries.constantCoeff b = 0)
    (ha : IsUnit (PowerSeries.constantCoeff a)) : IsUnit (mk π (inU a + inV b)) := by
  refine IsUnit.map _ (MvPowerSeries.isUnit_iff_constantCoeff.mpr ?_)
  rw [← MvPowerSeries.coeff_zero_eq_constantCoeff_apply, map_add, coeff_zero_inU, coeff_zero_inV, hb, add_zero]
  exact ha

variable [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]

theorem length_quotient_span_pair_of_good (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (hgood0 : ∃ i, IsUnit (PowerSeries.coeff i ab.1))
    (hgoodE : IsUnit (PowerSeries.constantCoeff ab.1) ∨ ∃ j, 1 ≤ j ∧ IsUnit (PowerSeries.coeff j ab.2)) :
    Module.length W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x, const (ϖ ^ e) ϖ}) =
      ((sInf (dominantIndices (IsDiscreteValuationRing.addVal W : W → ℕ∞) e 0 ab) -
        sSup (dominantIndices (IsDiscreteValuationRing.addVal W : W → ℕ∞) e e ab)).toNat : ℕ∞) := by
  classical

  have hm : IsUnit (PowerSeries.coeff (Nat.find hgood0) ab.1) := Nat.find_spec hgood0
  have hm' : ∀ i < Nat.find hgood0, ¬ IsUnit (PowerSeries.coeff i ab.1) := fun i hi => Nat.find_min hgood0 hi
  rw [sInf_dominantIndices_zero_eq_of_good ϖ hϖ e he ab hb (Nat.find hgood0) hm hm']
  by_cases h0 : IsUnit (PowerSeries.constantCoeff ab.1)
  ·
    have hm0 : Nat.find hgood0 = 0 :=
      (Nat.find_eq_zero hgood0).mpr (by rwa [PowerSeries.coeff_zero_eq_constantCoeff_apply])
    rw [sSup_dominantIndices_top_eq_of_good ϖ hϖ e he ab hb 0 (Or.inr ⟨rfl, h0⟩) (fun j hj => absurd hj (Nat.not_lt_zero j))
      (fun h => absurd rfl h), hm0]
    have hxu : IsUnit x := habx ▸ isUnit_mk_normalForm_of_isUnit (ϖ ^ e) ab.1 ab.2 hb h0
    have htop : Ideal.span {x, const (ϖ ^ e) ϖ} = ⊤ :=
      Ideal.eq_top_of_isUnit_mem _ (Ideal.subset_span (by simp)) hxu
    haveI : Subsingleton (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x, const (ϖ ^ e) ϖ}) :=
      Ideal.Quotient.subsingleton_iff.mpr htop
    rw [Module.length_eq_zero_iff.mpr ‹_›]
    simp
  ·
    obtain ⟨j, -, hju⟩ := hgoodE.resolve_left h0
    have hex : ∃ j, IsUnit (PowerSeries.coeff j ab.2) := ⟨j, hju⟩
    have hn : IsUnit (PowerSeries.coeff (Nat.find hex) ab.2) := Nat.find_spec hex
    have hn' : ∀ j < Nat.find hex, ¬ IsUnit (PowerSeries.coeff j ab.2) := fun j hj => Nat.find_min hex hj
    have hn1 : 1 ≤ Nat.find hex := by
      rw [Nat.one_le_iff_ne_zero, Ne, Nat.find_eq_zero hex, PowerSeries.coeff_zero_eq_constantCoeff_apply, hb]
      exact not_isUnit_zero
    rw [sSup_dominantIndices_top_eq_of_good ϖ hϖ e he ab hb (Nat.find hex) (Or.inl hn) hn' (fun _ => h0)]

    have hspan := span_monomials_eq_top ϖ hϖ e he x ab hb habx _ _ hm hm' hn1 hn hn' h0
    rw [← Set.Sum.elim_range] at hspan
    have hindep : ∀ f : Fin (Nat.find hgood0 + 1) ⊕ Fin (Nat.find hex - 1) → W,
        ∑ k, f k • Sum.elim
          (fun i : Fin (Nat.find hgood0 + 1) => Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) (U (ϖ ^ e) ^ (i : ℕ)))
          (fun j : Fin (Nat.find hex - 1) => Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) (V (ϖ ^ e) ^ ((j : ℕ) + 1)))
          k = 0 → ∀ k, ϖ ∣ f k := by
      intro f hf
      have hsum : ∑ k, f k • Sum.elim
          (fun i : Fin (Nat.find hgood0 + 1) => Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) (U (ϖ ^ e) ^ (i : ℕ)))
          (fun j : Fin (Nat.find hex - 1) => Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ}) (V (ϖ ^ e) ^ ((j : ℕ) + 1)))
          k = Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ})
            ((∑ i, const (ϖ ^ e) (f (Sum.inl i)) * U (ϖ ^ e) ^ (i : ℕ)) +
              (∑ j, const (ϖ ^ e) (f (Sum.inr j)) * V (ϖ ^ e) ^ ((j : ℕ) + 1))) := by
        rw [Fintype.sum_sum_type, RingHom.map_add,
          map_sum (Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ})) _ Finset.univ,
          map_sum (Ideal.Quotient.mk (Ideal.span {x, const (ϖ ^ e) ϖ})) _ Finset.univ]
        simp only [Sum.elim_inl, Sum.elim_inr]
        congr 1 <;> refine Finset.sum_congr rfl fun k _ => ?_ <;> exact (quotient_mk_const_mul _ _ _ _).symm
      rw [hsum] at hf
      have hmem := Ideal.Quotient.eq_zero_iff_mem.mp hf
      obtain ⟨hc, hd⟩ := coeffs_mem_of_combination_mem ϖ hϖ e he x ab hb habx _ _ hm hm' hn1 hn hn' h0
        (fun i => f (Sum.inl i)) (fun j => f (Sum.inr j)) hmem
      rintro (i | j)
      · exact hc i
      · exact hd j
    have htors : ∀ a : UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x, const (ϖ ^ e) ϖ}, ϖ • a = 0 := by
      intro a
      obtain ⟨z, rfl⟩ := Ideal.Quotient.mk_surjective a
      rw [← quotient_mk_const_mul]
      exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mul_mem_right _ _ (Ideal.subset_span (by simp)))
    rw [length_eq_card_of_span_eq_top ϖ hϖ _ hspan hindep htors, Fintype.card_sum, Fintype.card_fin, Fintype.card_fin]
    congr 1
    omega

end P1Branch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"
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
    rw [smul_zero, smul_smul, ← mul_assoc, Units.inv_mul, one_mul] at this
    exact this
  have h2 : ϖ ^ n • m = ϖ ^ n • (0 : M) := by rw [h1, smul_zero]
  exact (hreg.pow n) h2

variable [IsAdicComplete (maximalIdeal W) W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

private theorem _root_.P1Arch.length_quotient_span_pair_of_good (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (hgood0 : ∃ i, IsUnit (PowerSeries.coeff i ab.1))
    (hgoodE : IsUnit (PowerSeries.constantCoeff ab.1) ∨ ∃ j, 1 ≤ j ∧ IsUnit (PowerSeries.coeff j ab.2)) :
    Module.length W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x, const (ϖ ^ e) ϖ}) =
      ((sInf (dominantIndices addv e 0 ab) - sSup (dominantIndices addv e e ab)).toNat : ℕ∞) :=
  P1Branch.length_quotient_span_pair_of_good ϖ hϖ e he x hx ab hb habx hgood0 hgoodE

p2m_export "P1Arch" "length_quotient_span_pair_of_good"

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"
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
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

universe v w

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

attribute [local instance] Algebra.TensorProduct.rightAlgebra

attribute [local instance] Algebra.TensorProduct.rightAlgebra

section Inputs

open IsLocalRing

end Inputs
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

section GenericH1
variable {W : Type u} [CommRing W] [IsDomain W]
variable (R : Type u) [CommRing R] [Algebra W R] (I : Ideal R)

end GenericH1
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

section CrossingH1
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]

end CrossingH1
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

namespace SlopeLawSol
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"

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

section Scaled
variable [IsDomain W] [IsDiscreteValuationRing W]

end Scaled
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch"

end SlopeLawSol
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

section H3general
variable {W : Type u} [CommRing W] [IsDomain W]
variable {R : Type u} [CommRing R] [Algebra W R]

end H3general
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

variable [IsAdicComplete (maximalIdeal W) W]

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"
open scoped TensorProduct

section H3primeGeneral
variable {W : Type u} [CommRing W]

end H3primeGeneral
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

variable [IsAdicComplete (maximalIdeal W) W]

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"

section NFmul
variable {W : Type u} [CommRing W]

noncomputable abbrev ij (i j : ℕ) : Fin 2 →₀ ℕ := Finsupp.single 0 i + Finsupp.single 1 j

end NFmul
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

section NFmulV
variable {W : Type u} [CommRing W]

end NFmulV
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

variable [IsAdicComplete (maximalIdeal W) W]

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

namespace P1Arch
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.AnnulusNF"
open scoped TensorProduct

section Asm
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

variable [IsAdicComplete (maximalIdeal W) W]

end Asm
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"
end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete UVCrossingModel.range_chartHom_eq_fixedSubring UVCrossingModel.exists_mem_fixedSubring_eq_add_mul_U UVCrossingModel.chartHom_C UVCrossingModel.isNoetherianRing UVCrossingModel.sInf_dominantIndices_zero_mul_and_sSup_dominantIndices_mul"
namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "mk U V const constHom constHom_apply mk_surjective crossingSwap crossingSwap_mk S D fixedSubring mem_fixedSubring_iff inU inV coeff_inU coeff_inV annulusWeight repGaussOrder gaussOrder repGaussOrder_le le_repGaussOrder_iff repGaussOrder_le_gaussOrder gaussOrder_le_iff nfCoeff nfExponent termOrder dominantIndices circleIndexDrop chartHom isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete range_chartHom_eq_fixedSubring exists_mem_fixedSubring_eq_add_mul_U chartHom_C isNoetherianRing gaussOrder_mul sInf_dominantIndices_zero_mul_and_sSup_dominantIndices_mul"
p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale"

section DominantIndicesScale
variable {W : Type u} [CommRing W]

end DominantIndicesScale
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

end ModularCurve.UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

namespace P1Arch

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel"

variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

namespace P1Arch
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"
section Scaled
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]
local notation "addv" => (IsDiscreteValuationRing.addVal W : W → ℕ∞)
variable [IsAdicComplete (maximalIdeal W) W]

end Scaled
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"
end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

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
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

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
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

namespace P1Arch
open IsLocalRing

theorem length_quotient_sup_span_eq_addVal_norm
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]
    {R : Type u} [CommRing R] [Algebra W R] (Q : Ideal R) [Q.IsPrime]
    [Module.Finite W (R ⧸ Q)] [Module.Free W (R ⧸ Q)] (y : R) (hy : y ∉ Q) :
    Module.length W (R ⧸ (Q ⊔ Ideal.span {y})) =
      IsDiscreteValuationRing.addVal W (Algebra.norm W (Ideal.Quotient.mk Q y)) := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible W
  have hy0 : Ideal.Quotient.mk Q y ≠ 0 := by
    rw [Ne, Ideal.Quotient.eq_zero_iff_mem]; exact hy
  rw [← length_quotient_span_singleton_eq_addVal_norm ϖ hϖ (R ⧸ Q) (Ideal.Quotient.mk Q y) hy0]

  have hmap : (Ideal.span {y} : Ideal R).map (Ideal.Quotient.mkₐ W Q) = Ideal.span {Ideal.Quotient.mk Q y} := by
    rw [Ideal.map_span, Set.image_singleton]; rfl
  let e : ((R ⧸ Q) ⧸ Ideal.span {Ideal.Quotient.mk Q y}) ≃ₐ[W] R ⧸ (Q ⊔ Ideal.span {y}) :=
    (Ideal.quotientEquivAlgOfEq W hmap.symm).trans (DoubleQuot.quotQuotEquivQuotSupₐ W Q (Ideal.span {y}))
  exact (e.toLinearEquiv.length_eq).symm

end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

namespace P1Arch
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"

section ModelDepth
variable {W : Type u} [CommRing W]

theorem U_not_mem_of_const_not_mem (π : W) (E : ℕ) (Q : Ideal (UVCrossingModel W (π ^ E))) [Q.IsPrime]
    (hQπ : const (π ^ E) π ∉ Q) : U (π ^ E) ∉ Q := by
  intro hU
  have hUV : U (π ^ E) * V (π ^ E) = const (π ^ E) (π ^ E) := by
    change mk (π ^ E) (MvPowerSeries.X 0) * mk (π ^ E) (MvPowerSeries.X 1) = mk (π ^ E) (MvPowerSeries.C (π ^ E))
    rw [← map_mul]
    change Ideal.Quotient.mk _ _ = Ideal.Quotient.mk _ _
    rw [Ideal.Quotient.mk_eq_mk_iff_sub_mem]
    exact Ideal.subset_span (Set.mem_singleton _)
  have hpow : const (π ^ E) π ^ E = const (π ^ E) (π ^ E) := by
    rw [← constHom_apply, ← map_pow, constHom_apply]
  have h : const (π ^ E) π ^ E ∈ Q := by
    rw [hpow, ← hUV]
    exact Q.mul_mem_right _ hU
  exact hQπ (‹Q.IsPrime›.mem_of_pow_mem E h)

end ModelDepth
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"
end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

namespace P1Arch
p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing"

section Residue
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

noncomputable def residueMap (π : W) (E : ℕ) (hE : 1 ≤ E) : UVCrossingModel W (π ^ E) →+* W ⧸ Ideal.span {π} :=
  Ideal.Quotient.lift (uvCrossingIdeal W (π ^ E))
    ((Ideal.Quotient.mk (Ideal.span {π})).comp MvPowerSeries.constantCoeff) (by
      intro F hF
      refine Submodule.span_induction ?_ ?_ ?_ ?_ hF
      · rintro _ ⟨rfl⟩
        simp only [RingHom.comp_apply, map_sub, map_mul, MvPowerSeries.constantCoeff_X, MvPowerSeries.constantCoeff_C]
        rw [map_zero, zero_mul, zero_sub, neg_eq_zero, Ideal.Quotient.eq_zero_iff_mem]
        exact Ideal.pow_mem_of_mem _ (Ideal.subset_span (Set.mem_singleton π)) E hE
      · exact map_zero _
      · intro x y _ _ hx hy; rw [map_add, hx, hy, add_zero]
      · intro a x _ hx; rw [smul_eq_mul, map_mul, hx, mul_zero])

theorem residueMap_mk (π : W) (E : ℕ) (hE : 1 ≤ E) (F : MvPowerSeries (Fin 2) W) :
    residueMap π E hE (mk (π ^ E) F) = Ideal.Quotient.mk (Ideal.span {π}) (MvPowerSeries.constantCoeff F) := rfl

theorem not_isUnit_of_residueMap_eq_zero (π : W) (hπ : Irreducible π) (E : ℕ) (hE : 1 ≤ E)
    (x : UVCrossingModel W (π ^ E)) (hx : residueMap π E hE x = 0) : ¬ IsUnit x := by
  intro hu
  have hmax : (Ideal.span {π} : Ideal W).IsMaximal := by
    rw [← (IsDiscreteValuationRing.irreducible_iff_uniformizer π).mp hπ]; exact IsLocalRing.maximalIdeal.isMaximal W
  haveI : Nontrivial (W ⧸ Ideal.span {π}) := Ideal.Quotient.nontrivial_iff.mpr hmax.ne_top
  exact not_isUnit_zero (hx ▸ hu.map (residueMap π E hE))

theorem U_not_isUnit (π : W) (hπ : Irreducible π) (E : ℕ) (hE : 1 ≤ E) : ¬ IsUnit (U (π ^ E)) :=
  not_isUnit_of_residueMap_eq_zero π hπ E hE _ (by
    change residueMap π E hE (mk (π ^ E) (MvPowerSeries.X 0)) = 0
    rw [residueMap_mk, MvPowerSeries.constantCoeff_X, map_zero])

theorem V_not_isUnit (π : W) (hπ : Irreducible π) (E : ℕ) (hE : 1 ≤ E) : ¬ IsUnit (V (π ^ E)) :=
  not_isUnit_of_residueMap_eq_zero π hπ E hE _ (by
    change residueMap π E hE (mk (π ^ E) (MvPowerSeries.X 1)) = 0
    rw [residueMap_mk, MvPowerSeries.constantCoeff_X, map_zero])

theorem U_mul_V (π : W) (E : ℕ) : U (π ^ E) * V (π ^ E) = const (π ^ E) (π ^ E) := by
  change mk (π ^ E) (MvPowerSeries.X 0) * mk (π ^ E) (MvPowerSeries.X 1) = mk (π ^ E) (MvPowerSeries.C (π ^ E))
  rw [← map_mul]
  change Ideal.Quotient.mk _ _ = Ideal.Quotient.mk _ _
  rw [Ideal.Quotient.mk_eq_mk_iff_sub_mem]
  exact Ideal.subset_span (Set.mem_singleton _)

theorem one_le_addVal_norm_of_not_isUnit {O : Type u} [CommRing O] [Algebra W O] [Module.Free W O] [Module.Finite W O]
    (a : O) (ha : ¬ IsUnit a) : 1 ≤ IsDiscreteValuationRing.addVal W (Algebra.norm W a) := by
  have hn : ¬ IsUnit (Algebra.norm W a) := by
    intro hu
    apply ha
    rw [Algebra.norm_apply] at hu
    exact Algebra.lmul_isUnit_iff.mp ((LinearMap.isUnit_iff_isUnit_det _).mpr hu)
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible W
  have hmem : Algebra.norm W a ∈ maximalIdeal W := (IsLocalRing.mem_maximalIdeal _).mpr hn
  rw [(IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ, Ideal.mem_span_singleton] at hmem
  obtain ⟨c, hc⟩ := hmem
  rw [hc, IsDiscreteValuationRing.addVal_mul, IsDiscreteValuationRing.addVal_uniformizer hϖ]
  exact le_self_add

theorem not_isUnit_mk_of_not_isUnit {R : Type u} [CommRing R] [IsLocalRing R] (P : Ideal R) (hP : P ≠ ⊤)
    (y : R) (hy : ¬ IsUnit y) : ¬ IsUnit (Ideal.Quotient.mk P y) := by
  intro hu
  have hPm : P ≤ maximalIdeal R := IsLocalRing.le_maximalIdeal hP
  obtain ⟨z, hz⟩ := hu.exists_right_inv
  obtain ⟨z', rfl⟩ := Ideal.Quotient.mk_surjective z
  rw [← map_mul, ← map_one (Ideal.Quotient.mk P), Ideal.Quotient.mk_eq_mk_iff_sub_mem] at hz
  have h1 : y * z' - (y * z' - 1) ∈ maximalIdeal R :=
    Ideal.sub_mem _ (Ideal.mul_mem_right _ _ ((IsLocalRing.mem_maximalIdeal _).mpr hy)) (hPm hz)
  rw [sub_sub_cancel] at h1
  exact (IsLocalRing.maximalIdeal.isMaximal R).ne_top ((Ideal.eq_top_iff_one _).mpr h1)

theorem addVal_norm_U_add_addVal_norm_V (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ)
    (P : Ideal (UVCrossingModel W (ϖ ^ e)))
    [Module.Free W (UVCrossingModel W (ϖ ^ e) ⧸ P)] [Module.Finite W (UVCrossingModel W (ϖ ^ e) ⧸ P)] :
    IsDiscreteValuationRing.addVal W (Algebra.norm W (S := UVCrossingModel W (ϖ ^ e) ⧸ P) (Ideal.Quotient.mk P (U (ϖ ^ e)))) +
      IsDiscreteValuationRing.addVal W (Algebra.norm W (S := UVCrossingModel W (ϖ ^ e) ⧸ P) (Ideal.Quotient.mk P (V (ϖ ^ e)))) =
      ((e * Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ P) : ℕ) : ℕ∞) := by
  rw [← IsDiscreteValuationRing.addVal_mul, ← map_mul (Algebra.norm W (S := UVCrossingModel W (ϖ ^ e) ⧸ P)),
    ← map_mul (Ideal.Quotient.mk P), U_mul_V]
  rw [← algebraMap_eq_const, Ideal.Quotient.mk_algebraMap, Algebra.norm_algebraMap, ← pow_mul,
    IsDiscreteValuationRing.addVal_pow, IsDiscreteValuationRing.addVal_uniformizer hϖ, nsmul_one]

theorem enat_witnesses {a b : ℕ∞} {N : ℕ} (h : a + b = N) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    ∃ A : ℕ, a = A ∧ 1 ≤ A ∧ A + 1 ≤ N := by
  have hat : a ≠ ⊤ := by intro ht; rw [ht, top_add] at h; exact ENat.coe_ne_top _ h.symm
  have hbt : b ≠ ⊤ := by intro ht; rw [ht, add_top] at h; exact ENat.coe_ne_top _ h.symm
  obtain ⟨A, rfl⟩ := ENat.ne_top_iff_exists.mp hat
  obtain ⟨B, rfl⟩ := ENat.ne_top_iff_exists.mp hbt
  refine ⟨A, rfl, by exact_mod_cast ha, ?_⟩
  have h1 : 1 ≤ B := by exact_mod_cast hb
  have h2 : A + B = N := by exact_mod_cast h
  omega

end Residue
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"
end P1Arch
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.P1Branch P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.SlopeLawSol"

p2m_open "ModularCurve~UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder~UVCrossingModel.dominantIndices_scale" in p2m_open "ModularCurve.UVCrossingModel~repGaussOrder_normalForm_eq_iInf_termOrder~dominantIndices_scale~gaussOrder_scaled_eq_repGaussOrder_normalForm~gaussOrder_succ_sub_eq_sInf_dominantIndices~gaussOrder_sub_pred_eq_sSup_dominantIndices~U_mul_V" in open _root_.P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve _root_.P2MW.S_ModularCurve_UVCrossingModel_exists_mul_length_eq_mul_finrank_of_ne_bot_of_const_notMem.ModularCurve.UVCrossingModel IsLocalRing in
theorem solution
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (P : PrimeSpectrum (UVCrossingModel W (ϖ ^ e))) (hP0 : P.asIdeal ≠ ⊥) (hPϖ : const (ϖ ^ e) ϖ ∉ P.asIdeal) :
    1 ≤ Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) ∧
      Module.length W (UVCrossingModel W (ϖ ^ e) ⧸ (P.asIdeal ⊔ Ideal.span {U (ϖ ^ e)})) ≠ ⊤ ∧
      ∃ r : ℕ, 1 ≤ r ∧ ∃ p : ℕ, 1 ≤ p ∧ p + 1 ≤ r * e ∧
        (r : ℕ∞) * Module.length W (UVCrossingModel W (ϖ ^ e) ⧸ (P.asIdeal ⊔ Ideal.span {U (ϖ ^ e)})) =
          ((p * Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) : ℕ) : ℕ∞) := by
  classical
  haveI := P.isPrime
  obtain ⟨x, hxP, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hP0
  obtain ⟨hfin, hfree⟩ := P1Arch.free_finite_quotient_prime ϖ hϖ e he x hx0 P.asIdeal hxP hPϖ
  haveI := hfin; haveI := hfree
  obtain ⟨-, hloc, -⟩ := ModularCurve.UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete ϖ hϖ e he
  haveI := hloc
  have hU := P1Arch.not_isUnit_mk_of_not_isUnit P.asIdeal P.isPrime.ne_top _ (P1Arch.U_not_isUnit ϖ hϖ e he)
  have hV := P1Arch.not_isUnit_mk_of_not_isUnit P.asIdeal P.isPrime.ne_top _ (P1Arch.V_not_isUnit ϖ hϖ e he)
  have ha1 := P1Arch.one_le_addVal_norm_of_not_isUnit (W := W) (Ideal.Quotient.mk P.asIdeal (U (ϖ ^ e))) hU
  have hb1 := P1Arch.one_le_addVal_norm_of_not_isUnit (W := W) (Ideal.Quotient.mk P.asIdeal (V (ϖ ^ e))) hV
  have hab := P1Arch.addVal_norm_U_add_addVal_norm_V ϖ hϖ e P.asIdeal
  obtain ⟨A, hA, hA1, hAn⟩ := P1Arch.enat_witnesses hab ha1 hb1
  have hUP : U (ϖ ^ e) ∉ P.asIdeal := P1Arch.U_not_mem_of_const_not_mem ϖ e P.asIdeal hPϖ
  have hlen : Module.length W (UVCrossingModel W (ϖ ^ e) ⧸ (P.asIdeal ⊔ Ideal.span {U (ϖ ^ e)})) = A := by
    rw [P1Arch.length_quotient_sup_span_eq_addVal_norm P.asIdeal (U (ϖ ^ e)) hUP, hA]
  have hTF : Module.IsTorsionFree W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) :=
    ⟨fun r hr => smul_right_injective _ (IsRegular.ne_zero hr)⟩
  haveI : Nontrivial (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) := Ideal.Quotient.nontrivial_iff.mpr P.isPrime.ne_top
  have hn : 1 ≤ Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal) := Module.finrank_pos
  refine ⟨hn, ?_, Module.finrank W (UVCrossingModel W (ϖ ^ e) ⧸ P.asIdeal), hn, A, hA1, ?_, ?_⟩
  · rw [hlen]; exact ENat.coe_ne_top A
  · rw [mul_comm]; exact hAn
  · rw [hlen, ← Nat.cast_mul]
    push_cast
    ring
