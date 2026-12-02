import Mathlib
import Definitions.Def_LanglandsTunnell_CubicInduction_CellBumps
import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
import Definitions.Def_AutomorphicForm_LocalOrbitalBase
import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
import Definitions.Def_LanglandsTunnell_RSCarrier
import Definitions.Def_LanglandsTunnell_StandardLocalConstantsAt
import Definitions.Def_LanglandsTunnell_CubicLambda
import Definitions.Def_M4aHerbrand_GenuineDescent
import Definitions.Def_DedekindDomain_Completion_BaseChange
import Definitions.Def_AutomorphicForm_SmoothingKernel
import Definitions.Def_LanglandsTunnell_LambdaSquared
import Definitions.Def_LanglandsTunnell_CubicInduction_ArchZeta31
import Definitions.Def_M4aHerbrand_SIdeleClassGroup
import Definitions.Def_RatIdele_Normalizer
import Definitions.Def_LanglandsTunnell_CubicInduction_Structure
import Definitions.Def_LanglandsTunnell_CubicInduction_GlobalZeta31
import Definitions.Def_AdelicDock_LocalEmbedding
import Definitions.Def_NumberField_StandardGlobalAddCharRat
import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries2
import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
import Definitions.Def_LanglandsTunnell_CubicInduction_JacquetWhittaker
import Definitions.Def_NumberField_AdelicLevel
import Definitions.Def_LanglandsTunnell_CubicInduction_Congruence
import Theorems.Thm_LanglandsTunnell_RankinSelberg_forall_mem_span_exists_rational_torusZeta_twist_and_dual_of_irreducible_admissible
import Theorems.Thm_RatFunc_X_zpow_mul_div_eq_of_forall_lt_re_mul_eval_cpow_neg_eq
import Theorems.Thm_LanglandsTunnell_TateLocal_isHaarMeasure_comap_val_mulMeasure
import Theorems.Thm_LanglandsTunnell_TateLocal_modulus_adicCompletion_eq_nnnorm
import Theorems.Thm_AutomorphicForm_WhittakerModel_apply_mul_apply_eq_apply_mul_apply_of_forall_diagOne_eq_smul_of_transcendental
import Theorems.Thm_LanglandsTunnell_RankinSelberg_exists_mem_span_forall_torusZeta_twist_eq_const_and_dual_of_irreducible_admissible
import P2M.Util
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
namespace P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible

set_option autoImplicit false

namespace ALLTWIST
open Polynomial

def Rep (N : ℕ) (f : ℂ → ℂ) (r : RatFunc ℂ) : Prop :=
  ∃ (σ : ℝ) (P Q : Polynomial ℂ) (m : ℤ), Q ≠ 0 ∧
    r = (RatFunc.X : RatFunc ℂ) ^ (-m) *
      (algebraMap (Polynomial ℂ) (RatFunc ℂ) P / algebraMap (Polynomial ℂ) (RatFunc ℂ) Q) ∧
    ∀ s : ℂ, σ < s.re → f s * Q.eval ((N : ℂ) ^ (-s)) = (N : ℂ) ^ ((m : ℂ) * s) * P.eval ((N : ℂ) ^ (-s))

section Rep
variable {N : ℕ}

theorem Rep.unique (hN : 1 < N) {f : ℂ → ℂ} {r r' : RatFunc ℂ} (h : Rep N f r) (h' : Rep N f r') : r = r' := by
  obtain ⟨σ, P, Q, m, hQ, rfl, hf⟩ := h
  obtain ⟨σ', P', Q', m', hQ', rfl, hf'⟩ := h'
  exact RatFunc.X_zpow_mul_div_eq_of_forall_lt_re_mul_eval_cpow_neg_eq N hN (max σ σ') f P Q P' Q' m m' hQ hQ'
    (fun s hs => hf s (lt_of_le_of_lt (le_max_left _ _) hs))
    (fun s hs => hf' s (lt_of_le_of_lt (le_max_right _ _) hs))

theorem Rep.congr {f g : ℂ → ℂ} {r : RatFunc ℂ} (σ' : ℝ) (hfg : ∀ s : ℂ, σ' < s.re → f s = g s)
    (h : Rep N f r) : Rep N g r := by
  obtain ⟨σ, P, Q, m, hQ, rfl, hf⟩ := h
  refine ⟨max σ σ', P, Q, m, hQ, rfl, fun s hs => ?_⟩
  rw [← hfg s (lt_of_le_of_lt (le_max_right _ _) hs)]
  exact hf s (lt_of_le_of_lt (le_max_left _ _) hs)

theorem cpow_mul_cpow_neg_eq_pow (hN0 : (N : ℂ) ≠ 0) (k M : ℤ) (n : ℕ) (s : ℂ) (hk : M - k = n) :
    (N : ℂ) ^ ((k : ℂ) * s) * (N : ℂ) ^ (-((M : ℂ) * s)) = ((N : ℂ) ^ (-s)) ^ n := by
  rw [← Complex.cpow_add _ _ hN0, ← Complex.cpow_nat_mul]
  congr 1
  have : (n : ℂ) = (M : ℂ) - (k : ℂ) := by exact_mod_cast hk.symm
  rw [this]; ring

theorem Rep.add (hN : 1 < N) {f g : ℂ → ℂ} {r r' : RatFunc ℂ} (h : Rep N f r) (h' : Rep N g r') :
    Rep N (fun s => f s + g s) (r + r') := by
  obtain ⟨σ, P, Q, m, hQ, rfl, hf⟩ := h
  obtain ⟨σ', P', Q', m', hQ', rfl, hf'⟩ := h'
  have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  set M : ℤ := max m m' with hM
  set e : ℕ := (m' - m).toNat with he
  set e' : ℕ := (m - m').toNat with he'
  have hMe : M - m = e := by
    simp only [he, hM]; rcases le_total m m' with hle | hle
    · rw [max_eq_right hle, Int.toNat_of_nonneg (sub_nonneg.2 hle)]
    · rw [max_eq_left hle, sub_self, Int.toNat_of_nonpos (sub_nonpos.2 hle)]; simp
  have hMe' : M - m' = e' := by
    simp only [he', hM]; rcases le_total m m' with hle | hle
    · rw [max_eq_right hle, sub_self, Int.toNat_of_nonpos (sub_nonpos.2 hle)]; simp
    · rw [max_eq_left hle, Int.toNat_of_nonneg (sub_nonneg.2 hle)]
  refine ⟨max σ σ', X ^ e * (P * Q') + X ^ e' * (P' * Q), Q * Q', M, mul_ne_zero hQ hQ', ?_, ?_⟩
  ·
    have hXne : (RatFunc.X : RatFunc ℂ) ≠ 0 := RatFunc.X_ne_zero
    have hQr : algebraMap (Polynomial ℂ) (RatFunc ℂ) Q ≠ 0 := RatFunc.algebraMap_ne_zero hQ
    have hQr' : algebraMap (Polynomial ℂ) (RatFunc ℂ) Q' ≠ 0 := RatFunc.algebraMap_ne_zero hQ'
    have hm : (-m : ℤ) = -M + (e : ℤ) := by omega
    have hm' : (-m' : ℤ) = -M + (e' : ℤ) := by omega
    rw [hm, hm', zpow_add₀ hXne, zpow_add₀ hXne, zpow_natCast, zpow_natCast]
    simp only [map_add, map_mul, map_pow, RatFunc.algebraMap_X]
    field_simp
  · intro s hs
    have h1 := hf s (lt_of_le_of_lt (le_max_left _ _) hs)
    have h2 := hf' s (lt_of_le_of_lt (le_max_right _ _) hs)
    have l1 := cpow_mul_cpow_neg_eq_pow hN0 m M e s hMe
    have l2 := cpow_mul_cpow_neg_eq_pow hN0 m' M e' s hMe'
    have hMs : (N : ℂ) ^ (-((M : ℂ) * s)) * (N : ℂ) ^ ((M : ℂ) * s) = 1 := by
      rw [← Complex.cpow_add _ _ hN0, neg_add_cancel, Complex.cpow_zero]
    have k1 : (N : ℂ) ^ ((m : ℂ) * s) = ((N : ℂ) ^ (-s)) ^ e * (N : ℂ) ^ ((M : ℂ) * s) := by
      rw [← l1, mul_assoc, hMs, mul_one]
    have k2 : (N : ℂ) ^ ((m' : ℂ) * s) = ((N : ℂ) ^ (-s)) ^ e' * (N : ℂ) ^ ((M : ℂ) * s) := by
      rw [← l2, mul_assoc, hMs, mul_one]
    simp only [eval_add, eval_mul, eval_pow, eval_X]
    calc (f s + g s) * (Q.eval ((N : ℂ) ^ (-s)) * Q'.eval ((N : ℂ) ^ (-s)))
        = f s * Q.eval ((N : ℂ) ^ (-s)) * Q'.eval ((N : ℂ) ^ (-s)) +
            g s * Q'.eval ((N : ℂ) ^ (-s)) * Q.eval ((N : ℂ) ^ (-s)) := by ring
      _ = (N : ℂ) ^ ((m : ℂ) * s) * P.eval ((N : ℂ) ^ (-s)) * Q'.eval ((N : ℂ) ^ (-s)) +
            (N : ℂ) ^ ((m' : ℂ) * s) * P'.eval ((N : ℂ) ^ (-s)) * Q.eval ((N : ℂ) ^ (-s)) := by rw [h1, h2]
      _ = _ := by rw [k1, k2]; ring

end Rep

section Rep2
variable {N : ℕ}
open Polynomial

theorem Rep.smul {f : ℂ → ℂ} {r : RatFunc ℂ} (c : ℂ) (h : Rep N f r) :
    Rep N (fun s => c * f s) (algebraMap ℂ (RatFunc ℂ) c * r) := by
  obtain ⟨σ, P, Q, m, hQ, rfl, hf⟩ := h
  refine ⟨σ, Polynomial.C c * P, Q, m, hQ, ?_, fun s hs => ?_⟩
  · simp only [map_mul]
    rw [show algebraMap (Polynomial ℂ) (RatFunc ℂ) (Polynomial.C c) = algebraMap ℂ (RatFunc ℂ) c from
      (IsScalarTower.algebraMap_apply ℂ (Polynomial ℂ) (RatFunc ℂ) c).symm ▸ by rw [Polynomial.algebraMap_eq]]
    ring
  · simp only [eval_mul, eval_C]
    rw [mul_assoc, hf s hs]; ring

theorem Rep.mulXzpow (hN : 1 < N) {f : ℂ → ℂ} {r : RatFunc ℂ} (κ : ℂ) (v : ℤ) (h : Rep N f r) :
    Rep N (fun s => κ * (N : ℂ) ^ ((v : ℂ) * s) * f s)
      (algebraMap ℂ (RatFunc ℂ) κ * (RatFunc.X : RatFunc ℂ) ^ (-v) * r) := by
  obtain ⟨σ, P, Q, m, hQ, rfl, hf⟩ := h
  have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  have hXne : (RatFunc.X : RatFunc ℂ) ≠ 0 := RatFunc.X_ne_zero
  refine ⟨σ, Polynomial.C κ * P, Q, m + v, hQ, ?_, fun s hs => ?_⟩
  · simp only [map_mul]
    rw [show algebraMap (Polynomial ℂ) (RatFunc ℂ) (Polynomial.C κ) = algebraMap ℂ (RatFunc ℂ) κ from
      (IsScalarTower.algebraMap_apply ℂ (Polynomial ℂ) (RatFunc ℂ) κ).symm ▸ by rw [Polynomial.algebraMap_eq]]
    rw [show (-(m + v) : ℤ) = -v + -m by ring, zpow_add₀ hXne]
    ring
  · simp only [eval_mul, eval_C]
    have := hf s hs
    push_cast
    rw [show ((m : ℂ) + (v : ℂ)) * s = (v : ℂ) * s + (m : ℂ) * s by ring, Complex.cpow_add _ _ hN0]
    calc κ * (N : ℂ) ^ ((v : ℂ) * s) * f s * Q.eval ((N : ℂ) ^ (-s))
        = κ * (N : ℂ) ^ ((v : ℂ) * s) * (f s * Q.eval ((N : ℂ) ^ (-s))) := by ring
      _ = κ * (N : ℂ) ^ ((v : ℂ) * s) * ((N : ℂ) ^ ((m : ℂ) * s) * P.eval ((N : ℂ) ^ (-s))) := by rw [this]
      _ = _ := by ring

theorem Rep.const (c : ℂ) : Rep N (fun _ => c) (algebraMap ℂ (RatFunc ℂ) c) := by
  refine ⟨0, Polynomial.C c, 1, 0, one_ne_zero, ?_, fun s _ => ?_⟩
  · rw [show algebraMap (Polynomial ℂ) (RatFunc ℂ) (Polynomial.C c) = algebraMap ℂ (RatFunc ℂ) c from
      (IsScalarTower.algebraMap_apply ℂ (Polynomial ℂ) (RatFunc ℂ) c).symm ▸ by rw [Polynomial.algebraMap_eq]]
    simp
  · simp

end Rep2

end ALLTWIST

namespace ALLTWIST
open Polynomial

theorem X_zpow_mul_div_eq_of_forall_re_lt
    (N : ℕ) (hN : 1 < N) (σ : ℝ) (f : ℂ → ℂ)
    (P Q P' Q' : Polynomial ℂ) (m m' : ℤ) (hQ : Q ≠ 0) (hQ' : Q' ≠ 0)
    (h : ∀ s : ℂ, s.re < σ → f s * Q.eval ((N : ℂ) ^ (-s)) = (N : ℂ) ^ ((m : ℂ) * s) * P.eval ((N : ℂ) ^ (-s)))
    (h' : ∀ s : ℂ, s.re < σ → f s * Q'.eval ((N : ℂ) ^ (-s)) = (N : ℂ) ^ ((m' : ℂ) * s) * P'.eval ((N : ℂ) ^ (-s))) :
    (RatFunc.X : RatFunc ℂ) ^ (-m) * (algebraMap (Polynomial ℂ) (RatFunc ℂ) P / algebraMap (Polynomial ℂ) (RatFunc ℂ) Q) =
      (RatFunc.X : RatFunc ℂ) ^ (-m') * (algebraMap (Polynomial ℂ) (RatFunc ℂ) P' / algebraMap (Polynomial ℂ) (RatFunc ℂ) Q') := by
  classical
  have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  have hN1 : (1 : ℝ) < (N : ℝ) := by exact_mod_cast hN

  set e : ℕ := (m' - m).toNat with he
  set e' : ℕ := (m - m').toNat with he'
  set M : ℤ := max m m' with hM
  have hMe : (M : ℤ) - m = e := by
    simp only [he, hM]; rcases le_total m m' with hle | hle
    · rw [max_eq_right hle, Int.toNat_of_nonneg (sub_nonneg.2 hle)]
    · rw [max_eq_left hle, sub_self, Int.toNat_of_nonpos (sub_nonpos.2 hle)]; simp
  have hMe' : (M : ℤ) - m' = e' := by
    simp only [he', hM]; rcases le_total m m' with hle | hle
    · rw [max_eq_right hle, sub_self, Int.toNat_of_nonpos (sub_nonpos.2 hle)]; simp
    · rw [max_eq_left hle, Int.toNat_of_nonneg (sub_nonneg.2 hle)]

  have hx : ∀ (k : ℤ) (n : ℕ) (t : ℝ), (M : ℤ) - k = n →
      (N : ℂ) ^ ((k : ℂ) * (t : ℂ)) * (N : ℂ) ^ (-((M : ℂ) * (t : ℂ))) = ((N : ℂ) ^ (-(t : ℂ))) ^ n := by
    intro k n t hk
    rw [← Complex.cpow_add _ _ hN0, ← Complex.cpow_nat_mul]
    congr 1
    have : (n : ℂ) = (M : ℂ) - (k : ℂ) := by exact_mod_cast hk.symm
    rw [this]; ring

  have hA : ∀ t : ℝ, t < σ →
      (Polynomial.X ^ e * (P * Q')).eval ((N : ℂ) ^ (-(t : ℂ))) =
        (Polynomial.X ^ e' * (P' * Q)).eval ((N : ℂ) ^ (-(t : ℂ))) := by
    intro t ht
    have ht' : ((t : ℂ)).re < σ := by simpa using ht
    have h1 := h (t : ℂ) ht'
    have h2 := h' (t : ℂ) ht'
    have key : (N : ℂ) ^ ((m : ℂ) * (t : ℂ)) * P.eval ((N : ℂ) ^ (-(t : ℂ))) * Q'.eval ((N : ℂ) ^ (-(t : ℂ))) =
        (N : ℂ) ^ ((m' : ℂ) * (t : ℂ)) * P'.eval ((N : ℂ) ^ (-(t : ℂ))) * Q.eval ((N : ℂ) ^ (-(t : ℂ))) := by
      calc (N : ℂ) ^ ((m : ℂ) * (t : ℂ)) * P.eval ((N : ℂ) ^ (-(t : ℂ))) * Q'.eval ((N : ℂ) ^ (-(t : ℂ)))
          = (f t * Q.eval ((N : ℂ) ^ (-(t : ℂ)))) * Q'.eval ((N : ℂ) ^ (-(t : ℂ))) := by rw [h1]
        _ = (f t * Q'.eval ((N : ℂ) ^ (-(t : ℂ)))) * Q.eval ((N : ℂ) ^ (-(t : ℂ))) := by ring
        _ = (N : ℂ) ^ ((m' : ℂ) * (t : ℂ)) * P'.eval ((N : ℂ) ^ (-(t : ℂ))) * Q.eval ((N : ℂ) ^ (-(t : ℂ))) := by rw [h2]
    have key2 := congrArg (fun z => z * (N : ℂ) ^ (-((M : ℂ) * (t : ℂ)))) key
    beta_reduce at key2
    have l1 := hx m e t hMe
    have l2 := hx m' e' t hMe'
    simp only [Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_X]
    calc ((N : ℂ) ^ (-(t : ℂ))) ^ e * (P.eval ((N : ℂ) ^ (-(t : ℂ))) * Q'.eval ((N : ℂ) ^ (-(t : ℂ))))
        = ((N : ℂ) ^ ((m : ℂ) * (t : ℂ)) * P.eval ((N : ℂ) ^ (-(t : ℂ))) * Q'.eval ((N : ℂ) ^ (-(t : ℂ)))) *
            (N : ℂ) ^ (-((M : ℂ) * (t : ℂ))) := by rw [← l1]; ring
      _ = ((N : ℂ) ^ ((m' : ℂ) * (t : ℂ)) * P'.eval ((N : ℂ) ^ (-(t : ℂ))) * Q.eval ((N : ℂ) ^ (-(t : ℂ)))) *
            (N : ℂ) ^ (-((M : ℂ) * (t : ℂ))) := key2
      _ = ((N : ℂ) ^ (-(t : ℂ))) ^ e' * (P'.eval ((N : ℂ) ^ (-(t : ℂ))) * Q.eval ((N : ℂ) ^ (-(t : ℂ)))) := by rw [← l2]; ring

  have hinj : Function.Injective fun t : ℝ => (N : ℂ) ^ (-(t : ℂ)) := by
    intro t₁ t₂ ht
    have e1 : ∀ t : ℝ, (N : ℂ) ^ (-(t : ℂ)) = (((N : ℝ) ^ (-t) : ℝ) : ℂ) := by
      intro t
      rw [Complex.ofReal_cpow (by positivity : (0:ℝ) ≤ (N : ℝ))]
      push_cast
      rfl
    simp only [e1] at ht
    have ht2 : (N : ℝ) ^ (-t₁) = (N : ℝ) ^ (-t₂) := by exact_mod_cast ht
    have hmono : StrictMono fun t : ℝ => (N : ℝ) ^ t := fun a b hab => (Real.rpow_lt_rpow_left_iff hN1).2 hab
    have := hmono.injective ht2
    linarith
  have hB : Polynomial.X ^ e * (P * Q') = Polynomial.X ^ e' * (P' * Q) := by
    apply Polynomial.eq_of_infinite_eval_eq
    refine Set.Infinite.mono (s := (fun t : ℝ => (N : ℂ) ^ (-(t : ℂ))) '' Set.Iio σ) ?_ ?_
    · rintro x ⟨t, ht, rfl⟩; exact hA t ht
    · exact (Set.Iio_infinite σ).image hinj.injOn

  have hXne : (RatFunc.X : RatFunc ℂ) ≠ 0 := RatFunc.X_ne_zero
  have hQr : algebraMap (Polynomial ℂ) (RatFunc ℂ) Q ≠ 0 := RatFunc.algebraMap_ne_zero hQ
  have hQr' : algebraMap (Polynomial ℂ) (RatFunc ℂ) Q' ≠ 0 := RatFunc.algebraMap_ne_zero hQ'
  have hBr := congrArg (algebraMap (Polynomial ℂ) (RatFunc ℂ)) hB
  simp only [map_mul, map_pow, RatFunc.algebraMap_X] at hBr
  rw [mul_div_assoc', mul_div_assoc', div_eq_div_iff hQr hQr']
  apply mul_left_cancel₀ (zpow_ne_zero M hXne)
  calc (RatFunc.X : RatFunc ℂ) ^ M * ((RatFunc.X : RatFunc ℂ) ^ (-m) * algebraMap (Polynomial ℂ) (RatFunc ℂ) P * algebraMap (Polynomial ℂ) (RatFunc ℂ) Q')
      = (RatFunc.X : RatFunc ℂ) ^ (M + -m) * algebraMap (Polynomial ℂ) (RatFunc ℂ) P * algebraMap (Polynomial ℂ) (RatFunc ℂ) Q' := by
        rw [zpow_add₀ hXne]; ring
    _ = (RatFunc.X : RatFunc ℂ) ^ e * (algebraMap (Polynomial ℂ) (RatFunc ℂ) P * algebraMap (Polynomial ℂ) (RatFunc ℂ) Q') := by
        rw [show M + -m = (e : ℤ) by omega, zpow_natCast]; ring
    _ = (RatFunc.X : RatFunc ℂ) ^ e' * (algebraMap (Polynomial ℂ) (RatFunc ℂ) P' * algebraMap (Polynomial ℂ) (RatFunc ℂ) Q) := hBr
    _ = (RatFunc.X : RatFunc ℂ) ^ (M + -m') * algebraMap (Polynomial ℂ) (RatFunc ℂ) P' * algebraMap (Polynomial ℂ) (RatFunc ℂ) Q := by
        rw [show M + -m' = (e' : ℤ) by omega, zpow_natCast]; ring
    _ = (RatFunc.X : RatFunc ℂ) ^ M * ((RatFunc.X : RatFunc ℂ) ^ (-m') * algebraMap (Polynomial ℂ) (RatFunc ℂ) P' * algebraMap (Polynomial ℂ) (RatFunc ℂ) Q) := by
        rw [zpow_add₀ hXne]; ring

open Polynomial

def RepL (N : ℕ) (f : ℂ → ℂ) (r : RatFunc ℂ) : Prop :=
  ∃ (σ : ℝ) (P Q : Polynomial ℂ) (m : ℤ), Q ≠ 0 ∧
    r = (RatFunc.X : RatFunc ℂ) ^ (-m) *
      (algebraMap (Polynomial ℂ) (RatFunc ℂ) P / algebraMap (Polynomial ℂ) (RatFunc ℂ) Q) ∧
    ∀ s : ℂ, s.re < σ → f s * Q.eval ((N : ℂ) ^ (-s)) = (N : ℂ) ^ ((m : ℂ) * s) * P.eval ((N : ℂ) ^ (-s))

section RepL
variable {N : ℕ}

theorem RepL.unique (hN : 1 < N) {f : ℂ → ℂ} {r r' : RatFunc ℂ} (h : RepL N f r) (h' : RepL N f r') : r = r' := by
  obtain ⟨σ, P, Q, m, hQ, rfl, hf⟩ := h
  obtain ⟨σ', P', Q', m', hQ', rfl, hf'⟩ := h'
  exact X_zpow_mul_div_eq_of_forall_re_lt N hN (min σ σ') f P Q P' Q' m m' hQ hQ'
    (fun s hs => hf s (lt_of_lt_of_le hs (min_le_left _ _)))
    (fun s hs => hf' s (lt_of_lt_of_le hs (min_le_right _ _)))

theorem RepL.congr {f g : ℂ → ℂ} {r : RatFunc ℂ} (σ' : ℝ) (hfg : ∀ s : ℂ, s.re < σ' → f s = g s)
    (h : RepL N f r) : RepL N g r := by
  obtain ⟨σ, P, Q, m, hQ, rfl, hf⟩ := h
  refine ⟨min σ σ', P, Q, m, hQ, rfl, fun s hs => ?_⟩
  rw [← hfg s (lt_of_lt_of_le hs (min_le_right _ _))]
  exact hf s (lt_of_lt_of_le hs (min_le_left _ _))

theorem RepL.add (hN : 1 < N) {f g : ℂ → ℂ} {r r' : RatFunc ℂ} (h : RepL N f r) (h' : RepL N g r') :
    RepL N (fun s => f s + g s) (r + r') := by
  obtain ⟨σ, P, Q, m, hQ, rfl, hf⟩ := h
  obtain ⟨σ', P', Q', m', hQ', rfl, hf'⟩ := h'
  have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  set M : ℤ := max m m' with hM
  set e : ℕ := (m' - m).toNat with he
  set e' : ℕ := (m - m').toNat with he'
  have hMe : M - m = e := by
    simp only [he, hM]; rcases le_total m m' with hle | hle
    · rw [max_eq_right hle, Int.toNat_of_nonneg (sub_nonneg.2 hle)]
    · rw [max_eq_left hle, sub_self, Int.toNat_of_nonpos (sub_nonpos.2 hle)]; simp
  have hMe' : M - m' = e' := by
    simp only [he', hM]; rcases le_total m m' with hle | hle
    · rw [max_eq_right hle, sub_self, Int.toNat_of_nonpos (sub_nonpos.2 hle)]; simp
    · rw [max_eq_left hle, Int.toNat_of_nonneg (sub_nonneg.2 hle)]
  refine ⟨min σ σ', X ^ e * (P * Q') + X ^ e' * (P' * Q), Q * Q', M, mul_ne_zero hQ hQ', ?_, ?_⟩
  ·
    have hXne : (RatFunc.X : RatFunc ℂ) ≠ 0 := RatFunc.X_ne_zero
    have hQr : algebraMap (Polynomial ℂ) (RatFunc ℂ) Q ≠ 0 := RatFunc.algebraMap_ne_zero hQ
    have hQr' : algebraMap (Polynomial ℂ) (RatFunc ℂ) Q' ≠ 0 := RatFunc.algebraMap_ne_zero hQ'
    have hm : (-m : ℤ) = -M + (e : ℤ) := by omega
    have hm' : (-m' : ℤ) = -M + (e' : ℤ) := by omega
    rw [hm, hm', zpow_add₀ hXne, zpow_add₀ hXne, zpow_natCast, zpow_natCast]
    simp only [map_add, map_mul, map_pow, RatFunc.algebraMap_X]
    field_simp
  · intro s hs
    have h1 := hf s (lt_of_lt_of_le hs (min_le_left _ _))
    have h2 := hf' s (lt_of_lt_of_le hs (min_le_right _ _))
    have l1 := cpow_mul_cpow_neg_eq_pow hN0 m M e s hMe
    have l2 := cpow_mul_cpow_neg_eq_pow hN0 m' M e' s hMe'
    have hMs : (N : ℂ) ^ (-((M : ℂ) * s)) * (N : ℂ) ^ ((M : ℂ) * s) = 1 := by
      rw [← Complex.cpow_add _ _ hN0, neg_add_cancel, Complex.cpow_zero]
    have k1 : (N : ℂ) ^ ((m : ℂ) * s) = ((N : ℂ) ^ (-s)) ^ e * (N : ℂ) ^ ((M : ℂ) * s) := by
      rw [← l1, mul_assoc, hMs, mul_one]
    have k2 : (N : ℂ) ^ ((m' : ℂ) * s) = ((N : ℂ) ^ (-s)) ^ e' * (N : ℂ) ^ ((M : ℂ) * s) := by
      rw [← l2, mul_assoc, hMs, mul_one]
    simp only [eval_add, eval_mul, eval_pow, eval_X]
    calc (f s + g s) * (Q.eval ((N : ℂ) ^ (-s)) * Q'.eval ((N : ℂ) ^ (-s)))
        = f s * Q.eval ((N : ℂ) ^ (-s)) * Q'.eval ((N : ℂ) ^ (-s)) +
            g s * Q'.eval ((N : ℂ) ^ (-s)) * Q.eval ((N : ℂ) ^ (-s)) := by ring
      _ = (N : ℂ) ^ ((m : ℂ) * s) * P.eval ((N : ℂ) ^ (-s)) * Q'.eval ((N : ℂ) ^ (-s)) +
            (N : ℂ) ^ ((m' : ℂ) * s) * P'.eval ((N : ℂ) ^ (-s)) * Q.eval ((N : ℂ) ^ (-s)) := by rw [h1, h2]
      _ = _ := by rw [k1, k2]; ring

end RepL

section RepL2
variable {N : ℕ}
open Polynomial

theorem RepL.smul {f : ℂ → ℂ} {r : RatFunc ℂ} (c : ℂ) (h : RepL N f r) :
    RepL N (fun s => c * f s) (algebraMap ℂ (RatFunc ℂ) c * r) := by
  obtain ⟨σ, P, Q, m, hQ, rfl, hf⟩ := h
  refine ⟨σ, Polynomial.C c * P, Q, m, hQ, ?_, fun s hs => ?_⟩
  · simp only [map_mul]
    rw [show algebraMap (Polynomial ℂ) (RatFunc ℂ) (Polynomial.C c) = algebraMap ℂ (RatFunc ℂ) c from
      (IsScalarTower.algebraMap_apply ℂ (Polynomial ℂ) (RatFunc ℂ) c).symm ▸ by rw [Polynomial.algebraMap_eq]]
    ring
  · simp only [eval_mul, eval_C]
    rw [mul_assoc, hf s hs]; ring

theorem RepL.mulXzpow (hN : 1 < N) {f : ℂ → ℂ} {r : RatFunc ℂ} (κ : ℂ) (v : ℤ) (h : RepL N f r) :
    RepL N (fun s => κ * (N : ℂ) ^ ((v : ℂ) * s) * f s)
      (algebraMap ℂ (RatFunc ℂ) κ * (RatFunc.X : RatFunc ℂ) ^ (-v) * r) := by
  obtain ⟨σ, P, Q, m, hQ, rfl, hf⟩ := h
  have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  have hXne : (RatFunc.X : RatFunc ℂ) ≠ 0 := RatFunc.X_ne_zero
  refine ⟨σ, Polynomial.C κ * P, Q, m + v, hQ, ?_, fun s hs => ?_⟩
  · simp only [map_mul]
    rw [show algebraMap (Polynomial ℂ) (RatFunc ℂ) (Polynomial.C κ) = algebraMap ℂ (RatFunc ℂ) κ from
      (IsScalarTower.algebraMap_apply ℂ (Polynomial ℂ) (RatFunc ℂ) κ).symm ▸ by rw [Polynomial.algebraMap_eq]]
    rw [show (-(m + v) : ℤ) = -v + -m by ring, zpow_add₀ hXne]
    ring
  · simp only [eval_mul, eval_C]
    have := hf s hs
    push_cast
    rw [show ((m : ℂ) + (v : ℂ)) * s = (v : ℂ) * s + (m : ℂ) * s by ring, Complex.cpow_add _ _ hN0]
    calc κ * (N : ℂ) ^ ((v : ℂ) * s) * f s * Q.eval ((N : ℂ) ^ (-s))
        = κ * (N : ℂ) ^ ((v : ℂ) * s) * (f s * Q.eval ((N : ℂ) ^ (-s))) := by ring
      _ = κ * (N : ℂ) ^ ((v : ℂ) * s) * ((N : ℂ) ^ ((m : ℂ) * s) * P.eval ((N : ℂ) ^ (-s))) := by rw [this]
      _ = _ := by ring

theorem RepL.const (c : ℂ) : RepL N (fun _ => c) (algebraMap ℂ (RatFunc ℂ) c) := by
  refine ⟨0, Polynomial.C c, 1, 0, one_ne_zero, ?_, fun s _ => ?_⟩
  · rw [show algebraMap (Polynomial ℂ) (RatFunc ℂ) (Polynomial.C c) = algebraMap ℂ (RatFunc ℂ) c from
      (IsScalarTower.algebraMap_apply ℂ (Polynomial ℂ) (RatFunc ℂ) c).symm ▸ by rw [Polynomial.algebraMap_eq]]
    simp
  · simp

end RepL2

end ALLTWIST

namespace ALLTWIST
open Polynomial

section Functional
variable {N : ℕ} {M : Type*} [AddCommGroup M] [Module ℂ M]

theorem exists_linearMap_of_rep (hN : 1 < N) (V : Submodule ℂ M) (Zf : M → ℂ → ℂ)
    (hrep : ∀ w ∈ V, ∃ r : RatFunc ℂ, Rep N (Zf w) r)
    (hadd : ∀ w ∈ V, ∀ w' ∈ V, ∃ σ : ℝ, ∀ s : ℂ, σ < s.re → Zf (w + w') s = Zf w s + Zf w' s)
    (hsmul : ∀ (c : ℂ), ∀ w ∈ V, ∀ s : ℂ, Zf (c • w) s = c * Zf w s) :
    ∃ Λ : M →ₗ[ℂ] RatFunc ℂ, ∀ w ∈ V, ∀ r : RatFunc ℂ, Rep N (Zf w) r → Λ w = r := by
  classical
  choose rr hrr using fun (w : V) => hrep w w.2
  have hwd : ∀ (w : V) (r : RatFunc ℂ), Rep N (Zf w) r → rr w = r := fun w r hr => Rep.unique hN (hrr w) hr
  let A : V →ₗ[ℂ] RatFunc ℂ :=
    { toFun := rr
      map_add' := fun w w' => by
        obtain ⟨σ, hσ⟩ := hadd w w.2 w' w'.2
        apply hwd (w + w')
        exact Rep.congr σ (fun s hs => (hσ s hs).symm) (Rep.add hN (hrr w) (hrr w'))
      map_smul' := fun c w => by
        apply hwd (c • w)
        simp only [RingHom.id_apply, Algebra.smul_def]
        exact Rep.congr 0 (fun s _ => (hsmul c w w.2 s).symm) (Rep.smul c (hrr w)) }
  obtain ⟨Λ, hΛ⟩ := LinearMap.exists_extend A
  refine ⟨Λ, fun w hw r hr => ?_⟩
  have : Λ w = A ⟨w, hw⟩ := by
    have := LinearMap.congr_fun hΛ ⟨w, hw⟩; simpa using this
  rw [this]
  exact hwd ⟨w, hw⟩ r hr

theorem forall_cpow_mul_eval_eq_of_ratFunc_eq (hN : 1 < N) (A B : Polynomial ℂ) (k k' : ℤ)
    (h : (RatFunc.X : RatFunc ℂ) ^ (-k) * algebraMap (Polynomial ℂ) (RatFunc ℂ) A =
      (RatFunc.X : RatFunc ℂ) ^ (-k') * algebraMap (Polynomial ℂ) (RatFunc ℂ) B) :
    ∀ s : ℂ, (N : ℂ) ^ ((k : ℂ) * s) * A.eval ((N : ℂ) ^ (-s)) = (N : ℂ) ^ ((k' : ℂ) * s) * B.eval ((N : ℂ) ^ (-s)) := by
  have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  have hXne : (RatFunc.X : RatFunc ℂ) ≠ 0 := RatFunc.X_ne_zero
  set Mx : ℤ := max k k' with hM
  set e : ℕ := (k' - k).toNat with he
  set e' : ℕ := (k - k').toNat with he'
  have hMe : Mx - k = e := by
    simp only [he, hM]; rcases le_total k k' with hle | hle
    · rw [max_eq_right hle, Int.toNat_of_nonneg (sub_nonneg.2 hle)]
    · rw [max_eq_left hle, sub_self, Int.toNat_of_nonpos (sub_nonpos.2 hle)]; simp
  have hMe' : Mx - k' = e' := by
    simp only [he', hM]; rcases le_total k k' with hle | hle
    · rw [max_eq_right hle, sub_self, Int.toNat_of_nonpos (sub_nonpos.2 hle)]; simp
    · rw [max_eq_left hle, Int.toNat_of_nonneg (sub_nonneg.2 hle)]

  have hpoly : X ^ e * A = X ^ e' * B := by
    apply RatFunc.algebraMap_injective ℂ
    simp only [map_mul, map_pow, RatFunc.algebraMap_X]
    have h2 := congrArg (fun r => (RatFunc.X : RatFunc ℂ) ^ Mx * r) h
    beta_reduce at h2
    rw [← mul_assoc, ← mul_assoc, ← zpow_add₀ hXne, ← zpow_add₀ hXne,
      show Mx + -k = (e : ℤ) by omega, show Mx + -k' = (e' : ℤ) by omega, zpow_natCast, zpow_natCast] at h2
    exact h2
  intro s
  have hev := congrArg (fun q => Polynomial.eval ((N : ℂ) ^ (-s)) q) hpoly
  simp only [eval_mul, eval_pow, eval_X] at hev
  have l1 := cpow_mul_cpow_neg_eq_pow hN0 k Mx e s hMe
  have l2 := cpow_mul_cpow_neg_eq_pow hN0 k' Mx e' s hMe'
  have hMs : (N : ℂ) ^ (-((Mx : ℂ) * s)) * (N : ℂ) ^ ((Mx : ℂ) * s) = 1 := by
    rw [← Complex.cpow_add _ _ hN0, neg_add_cancel, Complex.cpow_zero]
  have k1 : (N : ℂ) ^ ((k : ℂ) * s) = ((N : ℂ) ^ (-s)) ^ e * (N : ℂ) ^ ((Mx : ℂ) * s) := by
    rw [← l1, mul_assoc, hMs, mul_one]
  have k2 : (N : ℂ) ^ ((k' : ℂ) * s) = ((N : ℂ) ^ (-s)) ^ e' * (N : ℂ) ^ ((Mx : ℂ) * s) := by
    rw [← l2, mul_assoc, hMs, mul_one]
  rw [k1, k2]
  calc ((N : ℂ) ^ (-s)) ^ e * (N : ℂ) ^ ((Mx : ℂ) * s) * A.eval ((N : ℂ) ^ (-s))
      = (N : ℂ) ^ ((Mx : ℂ) * s) * (((N : ℂ) ^ (-s)) ^ e * A.eval ((N : ℂ) ^ (-s))) := by ring
    _ = (N : ℂ) ^ ((Mx : ℂ) * s) * (((N : ℂ) ^ (-s)) ^ e' * B.eval ((N : ℂ) ^ (-s))) := by rw [hev]
    _ = _ := by ring

theorem transcendental_C_mul_X_inv (κ : ℂ) (hκ : κ ≠ 0) :
    Transcendental ℂ (algebraMap ℂ (RatFunc ℂ) κ * (RatFunc.X : RatFunc ℂ) ^ (-1 : ℤ)) := by
  have hX : Transcendental ℂ (RatFunc.X : RatFunc ℂ) := by
    rw [← RatFunc.algebraMap_X]
    exact (transcendental_algebraMap_iff (RatFunc.algebraMap_injective ℂ)).2 (Polynomial.transcendental_X ℂ)
  intro halg
  apply hX
  have hXne : (RatFunc.X : RatFunc ℂ) ≠ 0 := RatFunc.X_ne_zero
  have hκ' : algebraMap ℂ (RatFunc ℂ) κ ≠ 0 := by
    rw [Ne, map_eq_zero_iff _ (algebraMap ℂ (RatFunc ℂ)).injective]; exact hκ
  have h1 : IsAlgebraic ℂ ((algebraMap ℂ (RatFunc ℂ) κ * (RatFunc.X : RatFunc ℂ) ^ (-1 : ℤ))⁻¹) := halg.inv
  have h2 : IsAlgebraic ℂ (algebraMap ℂ (RatFunc ℂ) κ) := isAlgebraic_algebraMap κ
  have h3 := h2.mul h1
  have heq : algebraMap ℂ (RatFunc ℂ) κ * (algebraMap ℂ (RatFunc ℂ) κ * (RatFunc.X : RatFunc ℂ) ^ (-1 : ℤ))⁻¹ =
      RatFunc.X := by
    rw [zpow_neg, zpow_one]; field_simp
  rwa [heq] at h3

end Functional
end ALLTWIST

namespace ALLTWIST
section FunctionalL
variable {N : ℕ} {M : Type*} [AddCommGroup M] [Module ℂ M]

theorem exists_linearMap_of_repL (hN : 1 < N) (V : Submodule ℂ M) (Zf : M → ℂ → ℂ)
    (hrep : ∀ w ∈ V, ∃ r : RatFunc ℂ, RepL N (Zf w) r)
    (hadd : ∀ w ∈ V, ∀ w' ∈ V, ∃ σ : ℝ, ∀ s : ℂ, s.re < σ → Zf (w + w') s = Zf w s + Zf w' s)
    (hsmul : ∀ (c : ℂ), ∀ w ∈ V, ∀ s : ℂ, Zf (c • w) s = c * Zf w s) :
    ∃ Λ : M →ₗ[ℂ] RatFunc ℂ, ∀ w ∈ V, ∀ r : RatFunc ℂ, RepL N (Zf w) r → Λ w = r := by
  classical
  choose rr hrr using fun (w : V) => hrep w w.2
  have hwd : ∀ (w : V) (r : RatFunc ℂ), RepL N (Zf w) r → rr w = r := fun w r hr => RepL.unique hN (hrr w) hr
  let A : V →ₗ[ℂ] RatFunc ℂ :=
    { toFun := rr
      map_add' := fun w w' => by
        obtain ⟨σ, hσ⟩ := hadd w w.2 w' w'.2
        apply hwd (w + w')
        exact RepL.congr σ (fun s hs => (hσ s hs).symm) (RepL.add hN (hrr w) (hrr w'))
      map_smul' := fun c w => by
        apply hwd (c • w)
        simp only [RingHom.id_apply, Algebra.smul_def]
        exact RepL.congr 0 (fun s _ => (hsmul c w w.2 s).symm) (RepL.smul c (hrr w)) }
  obtain ⟨Λ, hΛ⟩ := LinearMap.exists_extend A
  refine ⟨Λ, fun w hw r hr => ?_⟩
  have : Λ w = A ⟨w, hw⟩ := by
    have := LinearMap.congr_fun hΛ ⟨w, hw⟩; simpa using this
  rw [this]
  exact hwd ⟨w, hw⟩ r hr

end FunctionalL

theorem translate_mem_span {G : Type*} [Group G] (w : G → ℂ)
    (v : G → ℂ) (hv : v ∈ Submodule.span ℂ (Set.range fun h : G => fun g : G => w (g * h))) (k : G) :
    (fun x => v (x * k)) ∈ Submodule.span ℂ (Set.range fun h : G => fun g : G => w (g * h)) := by
  induction hv using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨h, rfl⟩ := hx
    refine Submodule.subset_span ⟨k * h, ?_⟩
    funext g
    simp [mul_assoc]
  | zero =>
    have h0 : (fun x => (0 : G → ℂ) (x * k)) = 0 := by funext; simp
    rw [h0]; exact Submodule.zero_mem _
  | add x y _ _ hx hy =>
    have h1 : (fun g => (x + y) (g * k)) = (fun g => x (g * k)) + (fun g => y (g * k)) := by funext; simp
    rw [h1]; exact Submodule.add_mem _ hx hy
  | smul a x _ hx =>
    have h1 : (fun g => (a • x) (g * k)) = a • (fun g => x (g * k)) := by funext; simp
    rw [h1]; exact Submodule.smul_mem _ a hx
end ALLTWIST

noncomputable section

open MeasureTheory IsDedekindDomain NumberField NumberField.AdelicLevel LanglandsTunnell.TateLocal Topology
open scoped NNReal ENNReal

namespace ALLTWIST
namespace TSE

theorem borelSpace_units {G₀ : Type*} [GroupWithZero G₀] [TopologicalSpace G₀] [ContinuousInv₀ G₀]
    [MeasurableSpace G₀] [BorelSpace G₀] : BorelSpace G₀ˣ := by
  refine ⟨?_⟩
  have hind : (inferInstance : TopologicalSpace G₀ˣ) = TopologicalSpace.induced Units.val inferInstance :=
    (Units.isEmbedding_val₀ (G₀ := G₀)).eq_induced
  show MeasurableSpace.comap Units.val (inferInstance : MeasurableSpace G₀) = borel G₀ˣ
  rw [BorelSpace.measurable_eq (α := G₀), ← borel_comap, ← hind]

section Kv

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

theorem norm_eq_zpow_of_valued {x : (v.adicCompletion K)} {m : ℤ} (hx : Valued.v x = WithZero.exp m) :
    ‖x‖ = (Ideal.absNorm v.asIdeal : ℝ) ^ m := by
  rw [NumberField.FinitePlace.norm_def, hx,
    show (WithZero.exp m) = ((Multiplicative.ofAdd m : Multiplicative ℤ) : WithZero (Multiplicative ℤ))
      from rfl,
    WithZeroMulInt.toNNReal_neg_apply _ WithZero.coe_ne_zero, WithZero.unzero_coe, toAdd_ofAdd,
    NNReal.coe_zpow, NNReal.coe_natCast]

theorem coe_modulus_of_valued {x : (v.adicCompletion K)} {m : ℤ} (hx : Valued.v x = WithZero.exp m) :
    (modulus x : ℝ) = (Ideal.absNorm v.asIdeal : ℝ) ^ m := by
  rw [modulus_adicCompletion_eq_nnnorm K v x, coe_nnnorm, norm_eq_zpow_of_valued v hx]

theorem absNorm_pos : (0 : ℝ) < (Ideal.absNorm v.asIdeal : ℝ) := by
  have : Ideal.absNorm v.asIdeal ≠ 0 := Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot
  positivity

theorem one_lt_absNorm : (1 : ℝ) < (Ideal.absNorm v.asIdeal : ℝ) := by
  have h2 : 2 ≤ Ideal.absNorm v.asIdeal := by
    have hne1 : Ideal.absNorm v.asIdeal ≠ 1 := by
      rw [Ne, Ideal.absNorm_eq_one_iff]; exact v.isPrime.ne_top
    have hne0 : Ideal.absNorm v.asIdeal ≠ 0 := Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot
    omega
  exact_mod_cast h2

variable [MeasurableSpace (v.adicCompletion K)] [BorelSpace (v.adicCompletion K)]

scoped instance borelSpace_unitsKv : BorelSpace (v.adicCompletion K)ˣ := borelSpace_units

scoped instance measurableMul_unitsKv : MeasurableMul (v.adicCompletion K)ˣ := by infer_instance

variable (μ : Measure (v.adicCompletion K)) [μ.IsAddHaarMeasure]

def mulHaar : Measure (v.adicCompletion K)ˣ := Measure.comap Units.val (mulMeasure μ)

scoped instance isHaarMeasure_mulHaar : (mulHaar v μ).IsHaarMeasure :=
  isHaarMeasure_comap_val_mulMeasure K v μ

end Kv

section Span

variable {G : Type*} [Group G]

variable [TopologicalSpace G] [IsTopologicalGroup G]

end Span

theorem isAddHaarMeasure_selfDualHaarAt (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K)) :
    letI := localBorel K v
    (selfDualHaarAt K v).IsAddHaarMeasure := by
  letI := localBorel K v
  haveI : BorelSpace (v.adicCompletion K) := borelSpace_localBorel K v
  set c : ℝ≥0 := (Ideal.absNorm v.asIdeal : ℝ≥0) ^ (-(addCharLevel (NumberField.StandardAddChar.psiLocal K v) : ℝ) / 2)
    with hc
  have hc0 : c ≠ 0 := by
    rw [hc]
    exact (NNReal.rpow_pos
      (by exact_mod_cast Nat.pos_of_ne_zero (Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot))).ne'
  have hdef : selfDualHaarAt K v = (c : ℝ≥0∞) • Measure.addHaarMeasure (integersPositiveCompacts K v) := rfl
  rw [hdef]
  exact Measure.IsAddHaarMeasure.smul _ (by exact_mod_cast hc0) ENNReal.coe_ne_top

end ALLTWIST.TSE
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST.TSE"
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST"

end
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST.TSE"

namespace ALLTWIST
open MeasureTheory IsDedekindDomain NumberField NumberField.AdelicLevel LanglandsTunnell.TateLocal
open scoped NNReal ENNReal

section Analytic
variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => HeightOneSpectrum.adicCompletion ℚ p
local notation "G2" => GL (Fin 2) (HeightOneSpectrum.adicCompletion ℚ p)

attribute [local instance] LanglandsTunnell.TateLocal.localBorel

scoped instance borelSpace_F : BorelSpace F := borelSpace_localBorel ℚ p
scoped instance isAddHaar_selfDual : (selfDualHaarAt ℚ p).IsAddHaarMeasure := TSE.isAddHaarMeasure_selfDualHaarAt ℚ p

noncomputable abbrev μx : Measure Fˣ := Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))

scoped instance isHaar_μx : (μx p).IsHaarMeasure := isHaarMeasure_comap_val_mulMeasure ℚ p (selfDualHaarAt ℚ p)

theorem integral_comp_mul_right (Φ : Fˣ → ℂ) (a : Fˣ) :
    (∫ y, Φ (y * a) ∂(μx p)) = ∫ y, Φ y ∂(μx p) :=
  integral_mul_right_eq_self Φ a

theorem modulus_inv_coe {a : F} (ha0 : a ≠ 0) : (modulus a⁻¹ : ℝ) = (modulus a : ℝ)⁻¹ := by
  have h := modulus_mul a a⁻¹
  rw [mul_inv_cancel₀ ha0, modulus_one] at h
  have ha : (modulus a : ℝ) ≠ 0 := by exact_mod_cast (modulus_pos ha0).ne'
  have h' : (modulus a⁻¹ : ℝ) * (modulus a : ℝ) = 1 := by rw [mul_comm]; exact_mod_cast h.symm
  exact eq_inv_of_mul_eq_one_left h'

theorem cpow_modulus_mul (y a : F) (e : ℂ) :
    ((modulus (y * a) : ℝ) : ℂ) ^ e = ((modulus y : ℝ) : ℂ) ^ e * ((modulus a : ℝ) : ℂ) ^ e := by
  rw [modulus_mul, NNReal.coe_mul, Complex.ofReal_mul,
    Complex.mul_cpow_ofReal_nonneg (NNReal.coe_nonneg _) (NNReal.coe_nonneg _)]

theorem cpow_modulus_inv {a : F} (ha0 : a ≠ 0) (e : ℂ) :
    ((modulus a⁻¹ : ℝ) : ℂ) ^ e = ((modulus a : ℝ) : ℂ) ^ (-e) := by
  rw [modulus_inv_coe p ha0, Complex.ofReal_inv, Complex.inv_cpow _ _ ?_, Complex.cpow_neg]
  rw [Complex.arg_ofReal_of_nonneg (NNReal.coe_nonneg _)]
  exact Real.pi_ne_zero.symm

theorem integral_dilate_primal (η : Fˣ →* ℂˣ) (w : G2 → ℂ) (a : Fˣ) (s : ℂ) :
    (∫ y, w (diagOne y * diagOne a) * ((η y : ℂˣ) : ℂ) * ((modulus (y : F) : ℝ) : ℂ) ^ (s - 1 / 2) ∂(μx p)) =
      ((η a : ℂˣ) : ℂ)⁻¹ * ((modulus (a : F) : ℝ) : ℂ) ^ (1 / 2 - s) *
        ∫ y, w (diagOne y) * ((η y : ℂˣ) : ℂ) * ((modulus (y : F) : ℝ) : ℂ) ^ (s - 1 / 2) ∂(μx p) := by
  set Φ : Fˣ → ℂ := fun z => w (diagOne z) * ((η (z * a⁻¹) : ℂˣ) : ℂ) *
    ((modulus ((z * a⁻¹ : Fˣ) : F) : ℝ) : ℂ) ^ (s - 1 / 2) with hΦ
  have h1 : (fun y : Fˣ => w (diagOne y * diagOne a) * ((η y : ℂˣ) : ℂ) * ((modulus (y : F) : ℝ) : ℂ) ^ (s - 1 / 2)) =
      fun y => Φ (y * a) := by
    funext y
    simp only [hΦ, mul_inv_cancel_right, ← map_mul]
  rw [h1, integral_comp_mul_right p Φ a, ← integral_const_mul]
  congr 1
  funext z
  simp only [hΦ, map_mul, map_inv, Units.val_mul, Units.val_inv_eq_inv_val]
  rw [cpow_modulus_mul, cpow_modulus_inv p a.ne_zero, show -(s - 1 / 2) = 1 / 2 - s by ring]
  ring

end Analytic
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST.TSE"
end ALLTWIST
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST.TSE"

namespace ALLTWIST
open MeasureTheory IsDedekindDomain NumberField NumberField.AdelicLevel LanglandsTunnell.TateLocal
open scoped NNReal ENNReal

section Analytic2
variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => HeightOneSpectrum.adicCompletion ℚ p
local notation "G2" => GL (Fin 2) (HeightOneSpectrum.adicCompletion ℚ p)

attribute [local instance] LanglandsTunnell.TateLocal.localBorel

theorem diagOne_mul_wJ_mul_diagOne (wJ : G2) (hwJ : (wJ : Matrix (Fin 2) (Fin 2) F) = !![0, 1; -1, 0])
    (y a : Fˣ) :
    diagOne y * wJ * diagOne a =
      Matrix.GeneralLinearGroup.scalar (Fin 2) a * (diagOne (y * a⁻¹) * wJ) := by
  have e1 : ∀ b : Fˣ, ((diagOne b : G2) : Matrix (Fin 2) (Fin 2) F) = Matrix.diagonal ![(b : F), 1] := by
    intro b; ext i j : 1; rw [diagOne_coe_apply]
  have e4 : ((Matrix.GeneralLinearGroup.scalar (Fin 2) a : G2) : Matrix (Fin 2) (Fin 2) F) =
      Matrix.diagonal fun _ => (a : F) := rfl
  apply Units.ext
  simp only [Units.val_mul, e1, e4, hwJ, Units.val_inv_eq_inv_val]
  have ha : (a : F) ≠ 0 := a.ne_zero
  ext i j : 1
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Matrix.diagonal, ha] <;> field_simp

theorem central_of_mem_span (θ₀ : Fˣ →* ℂˣ) (w₂base : G2 → ℂ)
    (hcentral : ∀ (z : Fˣ) (g : G2),
      w₂base (Matrix.GeneralLinearGroup.scalar (Fin 2) z * g) = ((θ₀ z : ℂˣ) : ℂ) * w₂base g)
    (w : G2 → ℂ) (hw : w ∈ Submodule.span ℂ (Set.range fun h : G2 => fun g : G2 => w₂base (g * h)))
    (z : Fˣ) (g : G2) :
    w (Matrix.GeneralLinearGroup.scalar (Fin 2) z * g) = ((θ₀ z : ℂˣ) : ℂ) * w g := by
  induction hw using Submodule.span_induction generalizing g with
  | mem x hx =>
    obtain ⟨h, rfl⟩ := hx
    show w₂base (Matrix.GeneralLinearGroup.scalar (Fin 2) z * g * h) = ((θ₀ z : ℂˣ) : ℂ) * w₂base (g * h)
    rw [mul_assoc, hcentral]
  | zero => simp
  | add x y _ _ hx hy => simp only [Pi.add_apply, hx, hy]; ring
  | smul c x _ hx => simp only [Pi.smul_apply, smul_eq_mul, hx]; ring

theorem integral_dilate_dual (η θ₀ : Fˣ →* ℂˣ) (w₂base : G2 → ℂ)
    (hcentral : ∀ (z : Fˣ) (g : G2),
      w₂base (Matrix.GeneralLinearGroup.scalar (Fin 2) z * g) = ((θ₀ z : ℂˣ) : ℂ) * w₂base g)
    (wJ : G2) (hwJ : (wJ : Matrix (Fin 2) (Fin 2) F) = !![0, 1; -1, 0])
    (w : G2 → ℂ) (hw : w ∈ Submodule.span ℂ (Set.range fun h : G2 => fun g : G2 => w₂base (g * h)))
    (a : Fˣ) (s : ℂ) :
    (∫ y, w (diagOne y * wJ * diagOne a) * (((η y : ℂˣ) : ℂ))⁻¹ * (((θ₀ y : ℂˣ) : ℂ))⁻¹ *
        ((modulus (y : F) : ℝ) : ℂ) ^ (1 / 2 - s) ∂(μx p)) =
      ((η a : ℂˣ) : ℂ)⁻¹ * ((modulus (a : F) : ℝ) : ℂ) ^ (1 / 2 - s) *
        ∫ y, w (diagOne y * wJ) * (((η y : ℂˣ) : ℂ))⁻¹ * (((θ₀ y : ℂˣ) : ℂ))⁻¹ *
          ((modulus (y : F) : ℝ) : ℂ) ^ (1 / 2 - s) ∂(μx p) := by
  set Φ : Fˣ → ℂ := fun z => ((θ₀ a : ℂˣ) : ℂ) * w (diagOne z * wJ) * (((η (z * a) : ℂˣ) : ℂ))⁻¹ *
    (((θ₀ (z * a) : ℂˣ) : ℂ))⁻¹ * ((modulus ((z * a : Fˣ) : F) : ℝ) : ℂ) ^ (1 / 2 - s) with hΦ
  have h1 : (fun y : Fˣ => w (diagOne y * wJ * diagOne a) * (((η y : ℂˣ) : ℂ))⁻¹ * (((θ₀ y : ℂˣ) : ℂ))⁻¹ *
        ((modulus (y : F) : ℝ) : ℂ) ^ (1 / 2 - s)) = fun y => Φ (y * a⁻¹) := by
    funext y
    simp only [hΦ, inv_mul_cancel_right, diagOne_mul_wJ_mul_diagOne p wJ hwJ,
      central_of_mem_span p θ₀ w₂base hcentral w hw]
  rw [h1, integral_comp_mul_right p Φ a⁻¹, ← integral_const_mul]
  congr 1
  funext z
  simp only [hΦ, map_mul, Units.val_mul, mul_inv]
  rw [cpow_modulus_mul]
  have hθ : ((θ₀ a : ℂˣ) : ℂ) ≠ 0 := Units.ne_zero _
  field_simp

theorem exists_modulus_eq_zpow (a : Fˣ) :
    ∃ m : ℤ, (modulus (a : F) : ℝ) = (Ideal.absNorm p.asIdeal : ℝ) ^ m := by
  have h0 : Valued.v (a : F) ≠ 0 := (Valuation.ne_zero_iff _).2 a.ne_zero
  obtain ⟨u, hu⟩ := WithZero.ne_zero_iff_exists.1 h0
  refine ⟨Multiplicative.toAdd u, ?_⟩
  apply TSE.coe_modulus_of_valued p
  rw [← hu]
  rfl

theorem modulus_uniformizerUnit :
    (modulus ((uniformizerUnit ℚ p : Fˣ) : F) : ℝ) = (Ideal.absNorm p.asIdeal : ℝ) ^ (-1 : ℤ) :=
  TSE.coe_modulus_of_valued p (valued_uniformizerUnit ℚ p)

theorem cpow_absNorm_zpow (m : ℤ) (e : ℂ) :
    (((Ideal.absNorm p.asIdeal : ℝ) ^ m : ℝ) : ℂ) ^ e = (Ideal.absNorm p.asIdeal : ℂ) ^ ((m : ℂ) * e) := by
  have hN : (0 : ℝ) < (Ideal.absNorm p.asIdeal : ℝ) := TSE.absNorm_pos p
  have hpos : (0 : ℝ) < (Ideal.absNorm p.asIdeal : ℝ) ^ m := zpow_pos hN m
  have h1 : ((((Ideal.absNorm p.asIdeal : ℝ)) ^ m : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hpos.ne'
  have h2 : (Ideal.absNorm p.asIdeal : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  rw [Complex.cpow_def_of_ne_zero h1, Complex.cpow_def_of_ne_zero h2]
  congr 1
  rw [← Complex.ofReal_log hpos.le, Real.log_zpow,
    show ((Ideal.absNorm p.asIdeal : ℕ) : ℂ) = (((Ideal.absNorm p.asIdeal : ℕ) : ℝ) : ℂ) from
      (Complex.ofReal_natCast _).symm,
    ← Complex.ofReal_log hN.le]
  push_cast
  ring

end Analytic2
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST.TSE"
end ALLTWIST
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST P2MW.S_LanglandsTunnell_RankinSelberg_exists_rational_forall_torusZeta_fe_twist_of_irreducible_admissible.ALLTWIST.TSE"

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory LanglandsTunnell.TateLocal NumberField.TateGlobal UnramifiedWhittaker LanglandsTunnell.Converse LanglandsTunnell.CubicInduction

open scoped nonZeroDivisors
open NumberField.AdelicLevel (diagOne)
open scoped Classical

open ALLTWIST in
theorem solution
    (p : HeightOneSpectrum (𝓞 ℚ))
    (θ₀ : (p.adicCompletion ℚ)ˣ →* ℂˣ)
    (N : Ideal (𝓞 ℚ)) (hN : N ≠ ⊥)
    (w₂base : GL (Fin 2) (p.adicCompletion ℚ) → ℂ)
    (hw₂law : ∀ (x : p.adicCompletion ℚ) (g : GL (Fin 2) (p.adicCompletion ℚ)),
      w₂base (unipotent x * g) = NumberField.StandardAddChar.psiLocal ℚ p x * w₂base g)
    (hw₂K : ∀ k ∈ AdelicDock.localLevelOne (𝓞 ℚ) ℚ p N, ∀ g : GL (Fin 2) (p.adicCompletion ℚ), w₂base (g * k) = w₂base g)
    (hw₂ne : w₂base ≠ 0)
    (hw₂irr : ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)),
      w ≠ 0 → w₂base ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w (g * h)))
    (hw₂adm : ∀ U : Subgroup (GL (Fin 2) (p.adicCompletion ℚ)), IsOpen (U : Set (GL (Fin 2) (p.adicCompletion ℚ))) →
      ∃ B : Finset (GL (Fin 2) (p.adicCompletion ℚ) → ℂ),
        ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)),
          (∀ k ∈ U, ∀ g : GL (Fin 2) (p.adicCompletion ℚ), w (g * k) = w g) →
            w ∈ Submodule.span ℂ (B : Set (GL (Fin 2) (p.adicCompletion ℚ) → ℂ)))
    (hcentral : ∀ (z : (p.adicCompletion ℚ)ˣ) (g : GL (Fin 2) (p.adicCompletion ℚ)),
      w₂base (Matrix.GeneralLinearGroup.scalar (Fin 2) z * g) = ((θ₀ z : ℂˣ) : ℂ) * w₂base g)
    (wJ : GL (Fin 2) (p.adicCompletion ℚ)) (hwJ : (wJ : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) = !![0, 1; -1, 0])

    (η : (p.adicCompletion ℚ)ˣ →* ℂˣ) (hη : IsLocallyConstant η) :
    letI := localBorel ℚ p

    ∃ (Γn Γd : Polynomial ℂ) (a : ℤ), Γn ≠ 0 ∧ Γd ≠ 0 ∧
      ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)),
        ∃ (P Q Pd Qd : Polynomial ℂ) (m md : ℤ) (σ₀ σ₁ : ℝ), Q ≠ 0 ∧ Qd ≠ 0 ∧
          (∀ s : ℂ, σ₀ < s.re →
            Integrable (fun y : (p.adicCompletion ℚ)ˣ => w (diagOne y) * ((η y : ℂˣ) : ℂ) * ((modulus (y : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (s - 1 / 2)) (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)))) ∧
          (∀ s : ℂ, σ₀ < s.re →
            (∫ y : (p.adicCompletion ℚ)ˣ, w (diagOne y) * ((η y : ℂˣ) : ℂ) * ((modulus (y : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (s - 1 / 2) ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)))) * Q.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) =
              (Ideal.absNorm p.asIdeal : ℂ) ^ ((m : ℂ) * s) * P.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s))) ∧
          (∀ s : ℂ, s.re < σ₁ →
            Integrable (fun y : (p.adicCompletion ℚ)ˣ =>
              w (diagOne y * wJ) * (((η y : ℂˣ) : ℂ))⁻¹ * (((θ₀ y : ℂˣ) : ℂ))⁻¹ *
                ((modulus (y : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (1 / 2 - s)) (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)))) ∧
          (∀ s : ℂ, s.re < σ₁ →
            (∫ y : (p.adicCompletion ℚ)ˣ,
                w (diagOne y * wJ) * (((η y : ℂˣ) : ℂ))⁻¹ * (((θ₀ y : ℂˣ) : ℂ))⁻¹ *
                ((modulus (y : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (1 / 2 - s) ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)))) * Qd.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) =
              (Ideal.absNorm p.asIdeal : ℂ) ^ ((md : ℂ) * s) * Pd.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s))) ∧

          (∀ s : ℂ,
            Γd.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) * ((Ideal.absNorm p.asIdeal : ℂ) ^ ((md : ℂ) * s) * Pd.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s))) * Q.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) =
              Γn.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) * (Ideal.absNorm p.asIdeal : ℂ) ^ ((a : ℂ) * s) *
                ((Ideal.absNorm p.asIdeal : ℂ) ^ ((m : ℂ) * s) * P.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s))) * Qd.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s))) := by
  classical
  letI instMS : MeasurableSpace (p.adicCompletion ℚ) := localBorel ℚ p
  have hN1 : 1 < Ideal.absNorm p.asIdeal := by exact_mod_cast TSE.one_lt_absNorm p
  have hN0 : ((Ideal.absNorm p.asIdeal : ℕ) : ℂ) ≠ 0 := by exact_mod_cast (show Ideal.absNorm p.asIdeal ≠ 0 by omega)

  have hC1 := LanglandsTunnell.RankinSelberg.forall_mem_span_exists_rational_torusZeta_twist_and_dual_of_irreducible_admissible p θ₀ N hN w₂base hw₂law hw₂K hw₂ne hw₂irr hw₂adm hcentral wJ hwJ η hη
  obtain ⟨c₁, c₂, hc₁, hc₂, ⟨w₁, hw₁V, hw₁⟩, ⟨w₂, hw₂V, hw₂⟩⟩ :=
    LanglandsTunnell.RankinSelberg.exists_mem_span_forall_torusZeta_twist_eq_const_and_dual_of_irreducible_admissible p θ₀ N hN w₂base hw₂law hw₂K hw₂ne hw₂irr hw₂adm hcentral wJ hwJ η hη

  set Zf : (GL (Fin 2) (p.adicCompletion ℚ) → ℂ) → ℂ → ℂ := fun w s =>
    (∫ y : (p.adicCompletion ℚ)ˣ, w (diagOne y) * ((η y : ℂˣ) : ℂ) * ((modulus (y : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (s - 1 / 2) ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)))) with hZf
  set Zdf : (GL (Fin 2) (p.adicCompletion ℚ) → ℂ) → ℂ → ℂ := fun w s =>
    (∫ y : (p.adicCompletion ℚ)ˣ,
                w (diagOne y * wJ) * (((η y : ℂˣ) : ℂ))⁻¹ * (((θ₀ y : ℂˣ) : ℂ))⁻¹ *
                ((modulus (y : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (1 / 2 - s) ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)))) with hZdf

  have hrep : ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)), ∃ r : RatFunc ℂ, Rep (Ideal.absNorm p.asIdeal) (Zf w) r := by
    intro w hw
    obtain ⟨P, Q, Pd, Qd, m, md, σ₀, σ₁, hQ, hQd, h1, h2, h3, h4⟩ := hC1 w hw
    exact ⟨_, σ₀, P, Q, m, hQ, rfl, fun s hs => by simpa only [hZf] using h2 s hs⟩
  have hrepd : ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)), ∃ r : RatFunc ℂ, RepL (Ideal.absNorm p.asIdeal) (Zdf w) r := by
    intro w hw
    obtain ⟨P, Q, Pd, Qd, m, md, σ₀, σ₁, hQ, hQd, h1, h2, h3, h4⟩ := hC1 w hw
    exact ⟨_, σ₁, Pd, Qd, md, hQd, rfl, fun s hs => by simpa only [hZdf] using h4 s hs⟩
  have hadd : ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)), ∀ w' ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)), ∃ σ : ℝ, ∀ s : ℂ, σ < s.re →
      Zf (w + w') s = Zf w s + Zf w' s := by
    intro w hw w' hw'
    obtain ⟨P, Q, Pd, Qd, m, md, σ₀, σ₁, hQ, hQd, h1, -⟩ := hC1 w hw
    obtain ⟨P', Q', Pd', Qd', m', md', σ₀', σ₁', hQ', hQd', h1', -⟩ := hC1 w' hw'
    refine ⟨max σ₀ σ₀', fun s hs => ?_⟩
    have i1 := h1 s (lt_of_le_of_lt (le_max_left _ _) hs)
    have i2 := h1' s (lt_of_le_of_lt (le_max_right _ _) hs)
    simp only [hZf]
    rw [← integral_add i1 i2]
    congr 1
    funext y
    simp only [Pi.add_apply]
    ring
  have haddd : ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)), ∀ w' ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)), ∃ σ : ℝ, ∀ s : ℂ, s.re < σ →
      Zdf (w + w') s = Zdf w s + Zdf w' s := by
    intro w hw w' hw'
    obtain ⟨P, Q, Pd, Qd, m, md, σ₀, σ₁, hQ, hQd, h1, h2, h3, -⟩ := hC1 w hw
    obtain ⟨P', Q', Pd', Qd', m', md', σ₀', σ₁', hQ', hQd', h1', h2', h3', -⟩ := hC1 w' hw'
    refine ⟨min σ₁ σ₁', fun s hs => ?_⟩
    have i1 := h3 s (lt_of_lt_of_le hs (min_le_left _ _))
    have i2 := h3' s (lt_of_lt_of_le hs (min_le_right _ _))
    simp only [hZdf]
    rw [← integral_add i1 i2]
    congr 1
    funext y
    simp only [Pi.add_apply]
    ring
  have hsmul : ∀ (c : ℂ), ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)), ∀ s : ℂ, Zf (c • w) s = c * Zf w s := by
    intro c w _ s
    simp only [hZf, Pi.smul_apply, smul_eq_mul]
    rw [← integral_const_mul]
    congr 1
    funext y
    ring
  have hsmuld : ∀ (c : ℂ), ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)), ∀ s : ℂ, Zdf (c • w) s = c * Zdf w s := by
    intro c w _ s
    simp only [hZdf, Pi.smul_apply, smul_eq_mul]
    rw [← integral_const_mul]
    congr 1
    funext y
    ring
  obtain ⟨Λ, hΛ⟩ := exists_linearMap_of_rep hN1 _ Zf hrep hadd hsmul
  obtain ⟨Λd, hΛd⟩ := exists_linearMap_of_repL hN1 _ Zdf hrepd haddd hsmuld

  choose mv hmv using exists_modulus_eq_zpow p
  set κ : (p.adicCompletion ℚ)ˣ → ℂ := fun a =>
    ((η a : ℂˣ) : ℂ)⁻¹ * (Ideal.absNorm p.asIdeal : ℂ) ^ ((mv a : ℂ) * (1 / 2 : ℂ)) with hκ
  set cc : (p.adicCompletion ℚ)ˣ → RatFunc ℂ := fun a =>
    algebraMap ℂ (RatFunc ℂ) (κ a) * (RatFunc.X : RatFunc ℂ) ^ (-(-(mv a))) with hcc
  have hfactor : ∀ (a : (p.adicCompletion ℚ)ˣ) (s : ℂ),
      ((η a : ℂˣ) : ℂ)⁻¹ * ((modulus (a : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (1 / 2 - s) =
        κ a * (Ideal.absNorm p.asIdeal : ℂ) ^ (((-(mv a) : ℤ) : ℂ) * s) := by
    intro a s
    rw [hmv a, cpow_absNorm_zpow p (mv a) (1 / 2 - s), hκ,
      show ((mv a : ℤ) : ℂ) * (1 / 2 - s) = (mv a : ℂ) * (1 / 2 : ℂ) + ((-(mv a) : ℤ) : ℂ) * s by push_cast; ring,
      Complex.cpow_add _ _ hN0]
    ring
  have hL : ∀ (a : (p.adicCompletion ℚ)ˣ), ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)),
      Λ (fun g : GL (Fin 2) (p.adicCompletion ℚ) => w (g * diagOne a)) = cc a • Λ w := by
    intro a w hw
    have hwa := translate_mem_span w₂base w hw (diagOne a)
    obtain ⟨r, hr⟩ := hrep w hw
    have hr' : Rep (Ideal.absNorm p.asIdeal) (Zf (fun g : GL (Fin 2) (p.adicCompletion ℚ) => w (g * diagOne a))) (cc a * r) := by
      refine Rep.congr 0 (fun s _ => ?_) (Rep.mulXzpow hN1 (κ a) (-(mv a)) hr)
      simp only [hZf]
      rw [integral_dilate_primal p η w a s, hfactor a s]
    rw [hΛ _ hwa _ hr', hΛ w hw r hr, smul_eq_mul]
  have hL' : ∀ (a : (p.adicCompletion ℚ)ˣ), ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)),
      Λd (fun g : GL (Fin 2) (p.adicCompletion ℚ) => w (g * diagOne a)) = cc a • Λd w := by
    intro a w hw
    have hwa := translate_mem_span w₂base w hw (diagOne a)
    obtain ⟨r, hr⟩ := hrepd w hw
    have hr' : RepL (Ideal.absNorm p.asIdeal) (Zdf (fun g : GL (Fin 2) (p.adicCompletion ℚ) => w (g * diagOne a))) (cc a * r) := by
      refine RepL.congr 0 (fun s _ => ?_) (RepL.mulXzpow hN1 (κ a) (-(mv a)) hr)
      simp only [hZdf]
      rw [integral_dilate_dual p η θ₀ w₂base hcentral wJ hwJ w hw a s, hfactor a s]
    rw [hΛd _ hwa _ hr', hΛd w hw r hr, smul_eq_mul]

  have hmϖ : mv (NumberField.AdelicLevel.uniformizerUnit ℚ p) = -1 := by
    have h1 := hmv (NumberField.AdelicLevel.uniformizerUnit ℚ p)
    rw [modulus_uniformizerUnit p] at h1
    exact (zpow_right_injective₀ (TSE.absNorm_pos p) (TSE.one_lt_absNorm p).ne' h1).symm
  have hcc : Transcendental ℂ (cc (NumberField.AdelicLevel.uniformizerUnit ℚ p)) := by
    have hκ0 : κ (NumberField.AdelicLevel.uniformizerUnit ℚ p) ≠ 0 := by
      rw [hκ]; exact mul_ne_zero (inv_ne_zero (Units.ne_zero _)) (Complex.cpow_ne_zero_iff.2 (Or.inl hN0))
    simp only [hcc, hmϖ, neg_neg]
    exact transcendental_C_mul_X_inv _ hκ0

  have hX := AutomorphicForm.WhittakerModel.apply_mul_apply_eq_apply_mul_apply_of_forall_diagOne_eq_smul_of_transcendental p N hN w₂base hw₂law hw₂K hw₂ne hw₂irr hw₂adm
    (RatFunc ℂ) cc hcc Λ Λd hL hL'

  have hinj : Function.Injective (algebraMap ℂ (RatFunc ℂ)) := (algebraMap ℂ (RatFunc ℂ)).injective
  have eΛw₁ : Λ w₁ = algebraMap ℂ (RatFunc ℂ) c₁ :=
    hΛ w₁ hw₁V _ (Rep.congr 0 (fun s _ => by simp only [hZf]; exact ((hw₁ s).2).symm) (Rep.const c₁))
  have eΛdw₂ : Λd w₂ = algebraMap ℂ (RatFunc ℂ) c₂ :=
    hΛd w₂ hw₂V _ (RepL.congr 0 (fun s _ => by simp only [hZdf]; exact ((hw₂ s).2).symm) (RepL.const c₂))
  have hne1 : Λ w₁ ≠ 0 := by rw [eΛw₁, Ne, map_eq_zero_iff _ hinj]; exact hc₁
  have hne2 : Λd w₂ ≠ 0 := by rw [eΛdw₂, Ne, map_eq_zero_iff _ hinj]; exact hc₂
  have hned1 : Λd w₁ ≠ 0 := by
    intro h0
    have := hX w₂ hw₂V w₁ hw₁V
    rw [h0, mul_zero] at this
    exact mul_ne_zero hne1 hne2 this.symm

  obtain ⟨P₁, Q₁, Pd₁, Qd₁, m₁, md₁, τ₀, τ₁, hQ₁, hQd₁, h11, h12, h13, h14⟩ := hC1 w₁ hw₁V
  have eΛ1 : Λ w₁ = (RatFunc.X : RatFunc ℂ) ^ (-m₁) *
      (algebraMap (Polynomial ℂ) (RatFunc ℂ) P₁ / algebraMap (Polynomial ℂ) (RatFunc ℂ) Q₁) :=
    hΛ w₁ hw₁V _ ⟨τ₀, P₁, Q₁, m₁, hQ₁, rfl, fun s hs => by simpa only [hZf] using h12 s hs⟩
  have eΛd1 : Λd w₁ = (RatFunc.X : RatFunc ℂ) ^ (-md₁) *
      (algebraMap (Polynomial ℂ) (RatFunc ℂ) Pd₁ / algebraMap (Polynomial ℂ) (RatFunc ℂ) Qd₁) :=
    hΛd w₁ hw₁V _ ⟨τ₁, Pd₁, Qd₁, md₁, hQd₁, rfl, fun s hs => by simpa only [hZdf] using h14 s hs⟩
  have hXne : (RatFunc.X : RatFunc ℂ) ≠ 0 := RatFunc.X_ne_zero
  have hP₁ : P₁ ≠ 0 := by
    intro h0; apply hne1; rw [eΛ1, h0]; simp
  have hPd₁ : Pd₁ ≠ 0 := by
    intro h0; apply hned1; rw [eΛd1, h0]; simp
  refine ⟨Pd₁ * Q₁, P₁ * Qd₁, md₁ - m₁, mul_ne_zero hPd₁ hQ₁, mul_ne_zero hP₁ hQd₁, fun w hw => ?_⟩
  obtain ⟨P, Q, Pd, Qd, m, md, σ₀, σ₁, hQ, hQd, h1, h2, h3, h4⟩ := hC1 w hw
  refine ⟨P, Q, Pd, Qd, m, md, σ₀, σ₁, hQ, hQd, h1, h2, h3, h4, fun s => ?_⟩
  have eΛ : Λ w = (RatFunc.X : RatFunc ℂ) ^ (-m) *
      (algebraMap (Polynomial ℂ) (RatFunc ℂ) P / algebraMap (Polynomial ℂ) (RatFunc ℂ) Q) :=
    hΛ w hw _ ⟨σ₀, P, Q, m, hQ, rfl, fun s hs => by simpa only [hZf] using h2 s hs⟩
  have eΛd : Λd w = (RatFunc.X : RatFunc ℂ) ^ (-md) *
      (algebraMap (Polynomial ℂ) (RatFunc ℂ) Pd / algebraMap (Polynomial ℂ) (RatFunc ℂ) Qd) :=
    hΛd w hw _ ⟨σ₁, Pd, Qd, md, hQd, rfl, fun s hs => by simpa only [hZdf] using h4 s hs⟩
  have hx := hX w hw w₁ hw₁V
  rw [eΛ, eΛd1, eΛ1, eΛd] at hx

  have hQr : algebraMap (Polynomial ℂ) (RatFunc ℂ) Q ≠ 0 := RatFunc.algebraMap_ne_zero hQ
  have hQdr : algebraMap (Polynomial ℂ) (RatFunc ℂ) Qd ≠ 0 := RatFunc.algebraMap_ne_zero hQd
  have hQ1r : algebraMap (Polynomial ℂ) (RatFunc ℂ) Q₁ ≠ 0 := RatFunc.algebraMap_ne_zero hQ₁
  have hQd1r : algebraMap (Polynomial ℂ) (RatFunc ℂ) Qd₁ ≠ 0 := RatFunc.algebraMap_ne_zero hQd₁
  have hx2 : (RatFunc.X : RatFunc ℂ) ^ (-(m + md₁)) * algebraMap (Polynomial ℂ) (RatFunc ℂ) (P * Pd₁ * Q₁ * Qd) =
      (RatFunc.X : RatFunc ℂ) ^ (-(m₁ + md)) * algebraMap (Polynomial ℂ) (RatFunc ℂ) (P₁ * Pd * Q * Qd₁) := by
    have := congrArg (fun r => r * (algebraMap (Polynomial ℂ) (RatFunc ℂ) Q * algebraMap (Polynomial ℂ) (RatFunc ℂ) Qd₁ *
      algebraMap (Polynomial ℂ) (RatFunc ℂ) Q₁ * algebraMap (Polynomial ℂ) (RatFunc ℂ) Qd)) hx
    beta_reduce at this
    rw [neg_add, neg_add, zpow_add₀ hXne, zpow_add₀ hXne]
    simp only [map_mul]
    field_simp at this
    field_simp
    linear_combination this
  have key := forall_cpow_mul_eval_eq_of_ratFunc_eq hN1 _ _ _ _ hx2 s

  have eA : (Ideal.absNorm p.asIdeal : ℂ) ^ (((m + md₁ : ℤ) : ℂ) * s) =
      (Ideal.absNorm p.asIdeal : ℂ) ^ ((m : ℂ) * s) * (Ideal.absNorm p.asIdeal : ℂ) ^ ((md₁ : ℂ) * s) := by
    rw [← Complex.cpow_add _ _ hN0]; congr 1; push_cast; ring
  have eB : (Ideal.absNorm p.asIdeal : ℂ) ^ (((m₁ + md : ℤ) : ℂ) * s) =
      (Ideal.absNorm p.asIdeal : ℂ) ^ ((m₁ : ℂ) * s) * (Ideal.absNorm p.asIdeal : ℂ) ^ ((md : ℂ) * s) := by
    rw [← Complex.cpow_add _ _ hN0]; congr 1; push_cast; ring
  have eC : (Ideal.absNorm p.asIdeal : ℂ) ^ (((md₁ - m₁ : ℤ) : ℂ) * s) * (Ideal.absNorm p.asIdeal : ℂ) ^ ((m₁ : ℂ) * s) =
      (Ideal.absNorm p.asIdeal : ℂ) ^ ((md₁ : ℂ) * s) := by
    rw [← Complex.cpow_add _ _ hN0]; congr 1; push_cast; ring
  have hC : (Ideal.absNorm p.asIdeal : ℂ) ^ ((m₁ : ℂ) * s) ≠ 0 :=
    Complex.cpow_ne_zero_iff.2 (Or.inl hN0)
  rw [eA, eB] at key
  simp only [Polynomial.eval_mul] at key ⊢
  apply mul_left_cancel₀ hC
  linear_combination (-1 : ℂ) * key -
    ((Ideal.absNorm p.asIdeal : ℂ) ^ ((m : ℂ) * s) * P.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) *
      Pd₁.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) * Q₁.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) *
      Qd.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s))) * eC

