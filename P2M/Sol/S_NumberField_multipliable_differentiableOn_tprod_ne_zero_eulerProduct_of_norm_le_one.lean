module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NumberField_multipliable_differentiableOn_tprod_ne_zero_eulerProduct_of_norm_le_one

set_option autoImplicit false

noncomputable section

open NumberField Filter Complex IsDedekindDomain
open scoped Topology Classical

namespace Ws41
namespace EulerZeta

universe u

variable (K : Type u) [Field K] [NumberField K]

def idealCount (n : ℕ) : ℕ := Nat.card {I : Ideal (𝓞 K) // Ideal.absNorm I = n}

scoped instance finite_fiber (n : ℕ) : Finite {I : Ideal (𝓞 K) // Ideal.absNorm I = n} :=
  (Ideal.finite_setOf_absNorm_eq n).to_subtype

theorem idealCount_zero : idealCount K 0 = 1 := by
  rw [idealCount]
  have : Unique {I : Ideal (𝓞 K) // Ideal.absNorm I = 0} :=
    { default := ⟨⊥, Ideal.absNorm_eq_zero_iff.mpr rfl⟩
      uniq := fun I => Subtype.ext (Ideal.absNorm_eq_zero_iff.mp I.2) }
  exact Nat.card_unique

theorem tendsto_sum_idealCount_div :
    Tendsto (fun n : ℕ => (∑ k ∈ Finset.Icc 1 n, (idealCount K k : ℝ)) / n) atTop
      (𝓝 (dedekindZeta_residue K)) := by
  rw [dedekindZeta_residue]
  refine ((NumberField.Ideal.tendsto_norm_le_div_atTop₀ K).comp tendsto_natCast_atTop_atTop).congr
    fun n => ?_
  simp only [Function.comp_apply, Nat.cast_le, ← Nat.cast_sum]
  congr
  rw [← add_left_inj 1, ← Ideal.card_norm_le_eq_card_norm_le_add_one,
    show Finset.Icc 1 n = Finset.Ioc 0 n from Finset.Icc_succ_left_eq_Ioc _ _,
    show 1 = idealCount K 0 from (idealCount_zero K).symm,
    Finset.sum_Ioc_add_eq_sum_Icc (n.zero_le)]
  simp only [idealCount]
  rw [← Finset.card_preimage_eq_sum_card_image_eq (fun k _ => Ideal.finite_setOf_absNorm_eq k)]
  simp [Set.coe_eq_subtype]

theorem isBigO_sum_idealCount :
    (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, (idealCount K k : ℝ)) =O[atTop] fun n => (n : ℝ) ^ (1 : ℝ) := by
  have h1 : (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, (idealCount K k : ℝ)) =O[atTop] fun n => (n : ℝ) := by
    refine Asymptotics.isBigO_of_div_tendsto_nhds ?_ _ (tendsto_sum_idealCount_div K)
    filter_upwards [eventually_ne_atTop 0] with n hn h0
    exact absurd h0 (Nat.cast_ne_zero.mpr hn)
  exact h1.congr_right fun n => (Real.rpow_one _).symm

theorem LSeriesSummable_idealCount {z : ℂ} (hz : 1 < z.re) :
    LSeriesSummable (fun n => (idealCount K n : ℂ)) z := by
  have h := LSeriesSummable_of_sum_norm_bigO_and_nonneg (f := fun n => (idealCount K n : ℝ))
    (isBigO_sum_idealCount K) (fun n => Nat.cast_nonneg _) zero_le_one hz
  simpa only [Complex.ofReal_natCast] using h

theorem tsum_fiber_const {M : Type} [AddCommMonoid M] [TopologicalSpace M] [T2Space M] (n : ℕ) (c : M) :
    ∑' _I : {I : Ideal (𝓞 K) // Ideal.absNorm I = n}, c = idealCount K n • c := by
  haveI : Fintype {I : Ideal (𝓞 K) // Ideal.absNorm I = n} := Fintype.ofFinite _
  rw [tsum_fintype, Finset.sum_const, Finset.card_univ, idealCount, Nat.card_eq_fintype_card]

theorem summable_absNorm_rpow {σ : ℝ} (hσ : 1 < σ) :
    Summable fun I : Ideal (𝓞 K) => (Ideal.absNorm I : ℝ) ^ (-σ) := by
  set e := Equiv.sigmaFiberEquiv (Ideal.absNorm : Ideal (𝓞 K) → ℕ) with he
  rw [← e.summable_iff]
  have hnn : ∀ p, 0 ≤ ((fun I : Ideal (𝓞 K) => (Ideal.absNorm I : ℝ) ^ (-σ)) ∘ e) p := fun p =>
    Real.rpow_nonneg (Nat.cast_nonneg _) _
  have hfib : ∀ (n : ℕ) (c : {I : Ideal (𝓞 K) // Ideal.absNorm I = n}),
      ((fun I : Ideal (𝓞 K) => (Ideal.absNorm I : ℝ) ^ (-σ)) ∘ e) ⟨n, c⟩ = (n : ℝ) ^ (-σ) := fun n c => by
    simp only [Function.comp_apply, he, Equiv.sigmaFiberEquiv, Equiv.coe_fn_mk, c.2]
  refine (summable_sigma_of_nonneg hnn).mpr ⟨fun n => ?_, ?_⟩
  · exact Summable.of_finite
  · simp_rw [hfib, tsum_fiber_const, nsmul_eq_mul]
    have hL : Summable fun n => ‖LSeries.term (fun n => (idealCount K n : ℂ)) σ n‖ :=
      summable_norm_iff.mpr (LSeriesSummable_idealCount K (z := σ) (hσ))
    refine hL.congr fun n => ?_
    rw [LSeries.norm_term_eq]
    split_ifs with h0
    · rw [h0, Nat.cast_zero, Real.zero_rpow (neg_ne_zero.mpr (by linarith : σ ≠ 0)), mul_zero]
    · rw [Complex.norm_natCast, Complex.ofReal_re, Real.rpow_neg (Nat.cast_nonneg n), div_eq_mul_inv]

theorem summable_norm_absNorm_cpow {z : ℂ} (hz : 1 < z.re) :
    Summable fun I : Ideal (𝓞 K) => ‖((Ideal.absNorm I : ℕ) : ℂ) ^ (-z)‖ := by
  have hz0 : -z ≠ 0 := neg_ne_zero.mpr fun h => by rw [h, Complex.zero_re] at hz; linarith
  refine (summable_absNorm_rpow K hz).congr fun I => ?_
  rcases Nat.eq_zero_or_pos (Ideal.absNorm I) with h | h
  · rw [h, Nat.cast_zero, Nat.cast_zero, Complex.zero_cpow hz0, norm_zero,
      Real.zero_rpow (neg_ne_zero.mpr (by linarith : z.re ≠ 0))]
  · rw [Complex.norm_natCast_cpow_of_pos h, Complex.neg_re]

theorem summable_absNorm_cpow {z : ℂ} (hz : 1 < z.re) :
    Summable fun I : Ideal (𝓞 K) => ((Ideal.absNorm I : ℕ) : ℂ) ^ (-z) :=
  (summable_norm_absNorm_cpow K hz).of_norm

abbrev Primes : Type u := {Q : Ideal (𝓞 K) // Prime Q}

theorem two_le_absNorm (Q : Primes K) : 2 ≤ Ideal.absNorm Q.1 := by
  have h0 : Ideal.absNorm Q.1 ≠ 0 := fun h =>
    Q.2.ne_zero (by rw [Ideal.zero_eq_bot]; exact Ideal.absNorm_eq_zero_iff.mp h)
  have h1 : Ideal.absNorm Q.1 ≠ 1 := fun h =>
    Q.2.not_unit (Ideal.isUnit_iff.mpr (Ideal.absNorm_eq_one_iff.mp h))
  omega

def primesEquiv : HeightOneSpectrum (𝓞 K) ≃ Primes K where
  toFun v := ⟨v.asIdeal, v.prime⟩
  invFun Q := ⟨Q.1, Ideal.isPrime_of_prime Q.2, fun h => Q.2.ne_zero (by rw [Ideal.zero_eq_bot]; exact h)⟩
  left_inv v := rfl
  right_inv Q := rfl

theorem summable_spectrum {s : ℂ} (hs : 1 < s.re) :
    Summable fun v : HeightOneSpectrum (𝓞 K) => ((Ideal.absNorm v.asIdeal : ℕ) : ℂ) ^ (-s) :=
  (summable_absNorm_cpow K hs).comp_injective fun _ _ h => HeightOneSpectrum.ext h

theorem two_le_absNorm_spectrum (v : HeightOneSpectrum (𝓞 K)) : 2 ≤ Ideal.absNorm v.asIdeal :=
  two_le_absNorm K (primesEquiv K v)

theorem norm_cpow_le_half {s : ℂ} (hs : 1 ≤ s.re) (v : HeightOneSpectrum (𝓞 K)) :
    ‖((Ideal.absNorm v.asIdeal : ℕ) : ℂ) ^ (-s)‖ ≤ 1 / 2 := by
  have h2 := two_le_absNorm_spectrum K v
  rw [Complex.norm_natCast_cpow_of_pos (by omega) (-s), Complex.neg_re]
  have h2' : (2 : ℝ) ≤ (Ideal.absNorm v.asIdeal : ℕ) := by exact_mod_cast h2
  calc ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-s.re)
      ≤ (2 : ℝ) ^ (-s.re) := Real.rpow_le_rpow_of_nonpos (by norm_num) h2' (by linarith)
    _ ≤ (2 : ℝ) ^ (-1 : ℝ) := Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith)
    _ = 1 / 2 := by rw [Real.rpow_neg_one]; norm_num

section L0

variable {K}

theorem absNorm_cast_ne_zero (v : HeightOneSpectrum (𝓞 K)) : ((Ideal.absNorm v.asIdeal : ℕ) : ℂ) ≠ 0 := by
  exact_mod_cast (Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot)

theorem absNorm_pos' (v : HeightOneSpectrum (𝓞 K)) : 0 < Ideal.absNorm v.asIdeal :=
  Nat.pos_of_ne_zero (Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot)

variable {S : Finset (HeightOneSpectrum (𝓞 K))} {z : {v : HeightOneSpectrum (𝓞 K) // v ∉ S} → ℂ}

theorem norm_term_le (hz : ∀ v, ‖z v‖ ≤ 1) (s : ℂ) (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) :
    ‖z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)‖ ≤ ‖((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)‖ := by
  rw [norm_mul]
  exact mul_le_of_le_one_left (norm_nonneg _) (hz v)

theorem norm_term_le_half (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 ≤ s.re)
    (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) :
    ‖z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)‖ ≤ 1 / 2 :=
  (norm_term_le hz s v).trans (norm_cpow_le_half K hs v.1)

theorem half_le_re_one_sub_term (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 ≤ s.re)
    (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) :
    (1 : ℝ) / 2 ≤ ((1 : ℂ) - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)).re := by
  have h := norm_term_le_half hz hs v
  have hre := abs_re_le_norm (z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))
  rw [Complex.sub_re, Complex.one_re]
  have := le_abs_self ((z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)).re)
  linarith

theorem one_sub_term_ne_zero (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 ≤ s.re)
    (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) :
    (1 : ℂ) - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s) ≠ 0 := by
  intro h
  have := half_le_re_one_sub_term hz hs v
  rw [h, Complex.zero_re] at this
  norm_num at this

theorem arg_one_sub_term_ne_pi (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 ≤ s.re)
    (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) :
    ((1 : ℂ) - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)).arg ≠ Real.pi := by
  rw [Ne, Complex.arg_eq_pi_iff, not_and_or]
  left
  have := half_le_re_one_sub_term hz hs v
  linarith

theorem norm_log_inv_one_sub_le (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 ≤ s.re)
    (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) :
    ‖log ((1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)‖
      ≤ (3 / 2) * ‖((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)‖ := by
  rw [Complex.log_inv _ (arg_one_sub_term_ne_pi hz hs v), norm_neg, sub_eq_add_neg]
  refine (Complex.norm_log_one_add_half_le_self ?_).trans ?_
  · rw [norm_neg]; exact norm_term_le_half hz hs v
  · rw [norm_neg]; exact mul_le_mul_of_nonneg_left (norm_term_le hz s v) (by norm_num)

theorem summable_log_inv_one_sub (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 < s.re) :
    Summable fun v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S} =>
      log ((1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹) := by
  have hxs : Summable fun v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S} =>
      ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s) := (summable_spectrum K hs).subtype _
  exact Summable.of_norm_bounded (g := fun v => (3 / 2) * ‖((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)‖)
    (hxs.norm.mul_left _) fun v => norm_log_inv_one_sub_le hz hs.le v

theorem multipliable_factor (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 < s.re) :
    Multipliable fun v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S} =>
      (1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹ :=
  Complex.multipliable_of_summable_log (summable_log_inv_one_sub hz hs)

theorem tprod_eq_cexp (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 < s.re) :
    ∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}, (1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹
      = cexp (∑' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S},
          log ((1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)) :=
  (Complex.cexp_tsum_eq_tprod (fun v => inv_ne_zero (one_sub_term_ne_zero hz hs.le v))
    (summable_log_inv_one_sub hz hs)).symm

theorem differentiableAt_log_term (hz : ∀ v, ‖z v‖ ≤ 1) (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S})
    {s : ℂ} (hs : 1 ≤ s.re) :
    DifferentiableAt ℂ (fun s : ℂ => log ((1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)) s := by
  have hN : ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ≠ 0 := absNorm_cast_ne_zero v.1
  have h1 : DifferentiableAt ℂ (fun s : ℂ => ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)) s :=
    differentiableAt_id.neg.const_cpow (Or.inl hN)
  have h2 : DifferentiableAt ℂ
      (fun s : ℂ => (1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹) s :=
    ((differentiableAt_const _).sub (h1.const_mul _)).inv (one_sub_term_ne_zero hz hs v)
  refine h2.clog (Complex.mem_slitPlane_iff.mpr (Or.inl ?_))
  rw [Complex.inv_re]
  exact div_pos (lt_of_lt_of_le (by norm_num) (half_le_re_one_sub_term hz hs v))
    (Complex.normSq_pos.mpr (one_sub_term_ne_zero hz hs v))

theorem differentiableOn_tsum_log_delta (hz : ∀ v, ‖z v‖ ≤ 1) {δ : ℝ} (hδ : 0 < δ) :
    DifferentiableOn ℂ (fun s : ℂ => ∑' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S},
      log ((1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)) {s : ℂ | 1 + δ < s.re} := by
  have hσ : 1 < 1 + δ := by linarith
  have hu : Summable fun v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S} =>
      (3 / 2 : ℝ) * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℝ) ^ (-(1 + δ)) := by
    have h := (summable_absNorm_rpow K hσ).comp_injective
      (fun (a b : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) (h : a.1.asIdeal = b.1.asIdeal) =>
        Subtype.ext (HeightOneSpectrum.ext h))
    exact h.mul_left _
  refine differentiableOn_tsum_of_summable_norm hu
    (fun v s hs => (differentiableAt_log_term hz v ?_).differentiableWithinAt)
    (isOpen_lt continuous_const Complex.continuous_re) ?_
  · have hs' : 1 + δ < s.re := hs
    linarith
  · intro v s hs
    have hs' : 1 + δ < s.re := hs
    refine (norm_log_inv_one_sub_le hz (by linarith) v).trans ?_
    refine mul_le_mul_of_nonneg_left ?_ (by norm_num)
    rw [Complex.norm_natCast_cpow_of_pos (absNorm_pos' v.1), Complex.neg_re]
    have h2 : (2 : ℝ) ≤ (Ideal.absNorm v.1.asIdeal : ℕ) := by exact_mod_cast two_le_absNorm_spectrum K v.1
    exact Real.rpow_le_rpow_of_exponent_le (by linarith) (by linarith)

theorem differentiableOn_tsum_log (hz : ∀ v, ‖z v‖ ≤ 1) :
    DifferentiableOn ℂ (fun s : ℂ => ∑' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S},
      log ((1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)) {s : ℂ | 1 < s.re} := by
  intro s hs
  have hs' : 1 < s.re := hs
  have hδ0 : 0 < (s.re - 1) / 2 := by linarith
  have hmem : s ∈ {w : ℂ | 1 + (s.re - 1) / 2 < w.re} := by
    show 1 + (s.re - 1) / 2 < s.re
    linarith
  exact ((differentiableOn_tsum_log_delta hz hδ0).differentiableAt
    ((isOpen_lt continuous_const Complex.continuous_re).mem_nhds hmem)).differentiableWithinAt

theorem differentiableOn_tprod (hz : ∀ v, ‖z v‖ ≤ 1) :
    DifferentiableOn ℂ (fun s : ℂ => ∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S},
      (1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹) {s : ℂ | 1 < s.re} :=
  (differentiableOn_tsum_log hz).cexp.congr fun _ hs => tprod_eq_cexp hz hs

end L0

end Ws41.EulerZeta
p2m_reactivate "P2MW.S_NumberField_multipliable_differentiableOn_tprod_ne_zero_eulerProduct_of_norm_le_one.Ws41 P2MW.S_NumberField_multipliable_differentiableOn_tprod_ne_zero_eulerProduct_of_norm_le_one.Ws41.EulerZeta"
p2m_reactivate "P2MW.S_NumberField_multipliable_differentiableOn_tprod_ne_zero_eulerProduct_of_norm_le_one.Ws41"

end
p2m_reactivate "P2MW.S_NumberField_multipliable_differentiableOn_tprod_ne_zero_eulerProduct_of_norm_le_one.Ws41 P2MW.S_NumberField_multipliable_differentiableOn_tprod_ne_zero_eulerProduct_of_norm_le_one.Ws41.EulerZeta"

open IsDedekindDomain NumberField in
theorem solution
    (M : Type) [Field M] [NumberField M] (S : Finset (HeightOneSpectrum (𝓞 M)))
    (z : {v : HeightOneSpectrum (𝓞 M) // v ∉ S} → ℂ) (hz : ∀ v, ‖z v‖ ≤ 1) :
    (∀ s : ℂ, 1 < s.re →
        Multipliable (fun v : {v : HeightOneSpectrum (𝓞 M) // v ∉ S} =>
          (1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)) ∧
      DifferentiableOn ℂ
        (fun s : ℂ => ∏' v : {v : HeightOneSpectrum (𝓞 M) // v ∉ S},
          (1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)
        {s : ℂ | 1 < s.re} ∧
      ∀ s : ℂ, 1 < s.re →
        (∏' v : {v : HeightOneSpectrum (𝓞 M) // v ∉ S},
          (1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹) ≠ 0 :=
  ⟨fun _ hs => Ws41.EulerZeta.multipliable_factor hz hs,
   Ws41.EulerZeta.differentiableOn_tprod hz,
   fun _ hs => by rw [Ws41.EulerZeta.tprod_eq_cexp hz hs]; exact Complex.exp_ne_zero _⟩

end S_NumberField_multipliable_differentiableOn_tprod_ne_zero_eulerProduct_of_norm_le_one
end P2MW
end

-- merged from Theorems/Thm_NumberField_multipliable_differentiableOn_tprod_ne_zero_eulerProduct_of_norm_le_one.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField

theorem NumberField.multipliable_differentiableOn_tprod_ne_zero_eulerProduct_of_norm_le_one
    (M : Type) [Field M] [NumberField M] (S : Finset (HeightOneSpectrum (𝓞 M)))
    (z : {v : HeightOneSpectrum (𝓞 M) // v ∉ S} → ℂ) (hz : ∀ v, ‖z v‖ ≤ 1) :
    (∀ s : ℂ, 1 < s.re →
        Multipliable (fun v : {v : HeightOneSpectrum (𝓞 M) // v ∉ S} =>
          (1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)) ∧
      DifferentiableOn ℂ
        (fun s : ℂ => ∏' v : {v : HeightOneSpectrum (𝓞 M) // v ∉ S},
          (1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)
        {s : ℂ | 1 < s.re} ∧
      ∀ s : ℂ, 1 < s.re →
        (∏' v : {v : HeightOneSpectrum (𝓞 M) // v ∉ S},
          (1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹) ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_NumberField_multipliable_differentiableOn_tprod_ne_zero_eulerProduct_of_norm_le_one.solution

end
