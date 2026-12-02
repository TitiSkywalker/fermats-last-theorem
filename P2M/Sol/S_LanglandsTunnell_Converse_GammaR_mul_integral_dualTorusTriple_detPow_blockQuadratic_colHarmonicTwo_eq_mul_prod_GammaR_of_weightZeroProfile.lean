import Mathlib
import Definitions.Def_LanglandsTunnell_CubicInduction_JacquetVector3
import Definitions.Def_AutomorphicForm_ArchWeightChar
import Definitions.Def_LanglandsTunnell_ArchBaseChange
import Mathlib.Analysis.MellinTransform
import Mathlib.Analysis.SpecialFunctions.Gamma.Deligne

import Theorems.Thm_LanglandsTunnell_integral_prod_eq_setIntegral_Ioi_setIntegral_Ioi_sum_reflections
import Theorems.Thm_LanglandsTunnell_integral_mulConvGaussian_torusGauss_eq_GammaR_prod_div_of_balance
import Theorems.Thm_LanglandsTunnell_Converse_exists_forall_integrable_dualQuadruple_and_torusTriple_detPow_blockQuadratic_colHarmonic_of_evenSheet
import P2M.Util
namespace P2MW.S_LanglandsTunnell_Converse_GammaR_mul_integral_dualTorusTriple_detPow_blockQuadratic_colHarmonicTwo_eq_mul_prod_GammaR_of_weightZeroProfile

set_option autoImplicit false

open NumberField AutomorphicForm LanglandsTunnell LanglandsTunnell.Converse MeasureTheory

open Set

namespace S2M9

theorem ofReal_cpow_eq_exp {x : ℝ} (hx : 0 < x) (z : ℂ) :
    ((x : ℝ) : ℂ) ^ z = Complex.exp (z * ((Real.log x : ℝ) : ℂ)) := by
  rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.2 hx.ne'), Complex.ofReal_log hx.le, mul_comm]

theorem ofReal_eq_exp_log {x : ℝ} (hx : 0 < x) : ((x : ℝ) : ℂ) = Complex.exp ((Real.log x : ℝ) : ℂ) := by
  rw [← Complex.ofReal_exp, Real.exp_log hx]

theorem quasiChar_of_pos (u : ℂ) (a : ZMod 2) {x : ℝ} (hx : 0 < x) : ArchR.quasiChar u a x = ((x : ℝ) : ℂ) ^ u := by
  unfold ArchR.quasiChar
  rw [abs_of_pos hx]
  split_ifs
  · rw [mul_one]
  · rw [sign_pos hx]; simp

theorem quasiChar_neg (u : ℂ) (a : ZMod 2) (x : ℝ) (hx : x ≠ 0) :
    ArchR.quasiChar u a (-x) = (-1 : ℂ) ^ a.val * ArchR.quasiChar u a x := by
  unfold ArchR.quasiChar
  rw [abs_neg]
  have ha : a = 0 ∨ a = 1 := (by decide : ∀ a : ZMod 2, a = 0 ∨ a = 1) a
  rcases ha with h | h
  · subst h; simp
  · subst h
    simp only [one_ne_zero, if_false, ZMod.val_one, pow_one, Left.sign_neg, SignType.coe_neg]
    push_cast
    ring

theorem quasiChar_zero_pos (a : ZMod 2) {x : ℝ} (hx : 0 < x) : ArchR.quasiChar 0 a x = 1 := by
  rw [quasiChar_of_pos _ _ hx, Complex.cpow_zero]

theorem v0 : (0 : ZMod 2).val = 0 := rfl
theorem v1 : (1 : ZMod 2).val = 1 := rfl

theorem qpw (ν₁ ν₂ : ℂ) (b c : ZMod 2) (hc : c = b + 1)
    (W : ℝ → ℂ) (μ₁ μ₂ : ℂ) {P₂ : RealArchParam} (D : ArchDatumR P₂)
    (hP₂ : P₂ = RealArchParam.principal μ₁ c μ₂ c) (ρ : ℂ)
    (hρ : ∀ τ : ℝ, 0 < τ →
      D.W (ArchR.diagOne τ) = ρ * (τ : ℂ) *
        ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (μ₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              (((τ / r : ℝ) : ℂ) ^ (μ₂) * (Real.exp (-(Real.pi * (τ / r) ^ 2)) : ℂ)) / (r : ℂ)))
    (hDpar : ∀ τ : ℝ, 0 < τ → D.W (ArchR.diagOne (-τ)) = (-1 : ℂ) ^ c.val * D.W (ArchR.diagOne τ))
    (a : ℝ) (ha1 : a = -1) (u₀ cP : ℂ) (a₀ sP : ZMod 2) (hsP : sP = b + b) (n : ℕ) (hn : n = 2)
    (δ : ℕ) (hδ : δ = 0 ∨ δ = 1) (hδpar : ((δ : ℕ) : ZMod 2) = a₀ + b) (s : ℂ)
    (t q p : ℝ) (ht : 0 < t) (hq : 0 < q) (hp0 : 0 < p)
    (hW0 : W t + (-1 : ℂ) ^ b.val * W (-t) = (t : ℂ) * ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (ν₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              ((((t) / r : ℝ) : ℂ) ^ (ν₂) * (Real.exp (-(Real.pi * ((t) / r) ^ 2)) : ℂ)) / (r : ℂ)))
    (hWpar : ∀ t : ℝ, W (-t) = (-1 : ℂ) ^ b.val * W t) :
    (ArchR.quasiChar 0 sP (-t) * ArchR.quasiChar 0 a₀ (-t) * ArchR.quasiChar 0 1 t * ArchR.quasiChar 0 (n : ZMod 2) q * ArchR.quasiChar 0 a₀ q) *
          (W (-t) * (((((p : ℝ) : ℂ) * ArchR.quasiChar 0 1 t) * ((a : ℂ) ^ 2 * ArchR.quasiChar 0 1 t * (((p * q)⁻¹ : ℝ) : ℂ)) ^ δ) *
              (-(((t : ℝ) : ℂ) ^ 2 * ((p : ℝ) : ℂ) ^ 2) + (a : ℂ) ^ 2 * ((p⁻¹ : ℝ) : ℂ) ^ 2 + 1 / (2 * (Real.pi : ℂ)) - (a : ℂ) ^ 2 * ((q⁻¹ : ℝ) : ℂ) ^ 2 + 2 * (a : ℂ) * ((|t| : ℝ) : ℂ) * ((p : ℝ) : ℂ) * ((q⁻¹ : ℝ) : ℂ))) * D.W (ArchR.diagOne (a * |t| * p / q))) *
          ((((|t| : ℝ) : ℂ) ^ (s - 5 / 2 - cP - P₂.centralExponent)) * (((|q| : ℝ) : ℂ) ^ (u₀ + cP + P₂.centralExponent - 2 * s - 1)) *
            (((p : ℝ) : ℂ) ^ (u₀ - P₂.centralExponent - 3))) *
          ((Real.exp (-(Real.pi * t ^ 2 * p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * a ^ 2 / p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * a ^ 2 / q ^ 2)) : ℂ)) +
    (ArchR.quasiChar 0 sP (-(-t : ℝ)) * ArchR.quasiChar 0 a₀ (-(-t : ℝ)) * ArchR.quasiChar 0 1 (-t : ℝ) * ArchR.quasiChar 0 (n : ZMod 2) q * ArchR.quasiChar 0 a₀ q) *
          (W (-(-t : ℝ)) * (((((p : ℝ) : ℂ) * ArchR.quasiChar 0 1 (-t : ℝ)) * ((a : ℂ) ^ 2 * ArchR.quasiChar 0 1 (-t : ℝ) * (((p * q)⁻¹ : ℝ) : ℂ)) ^ δ) *
              (-((((-t : ℝ) : ℝ) : ℂ) ^ 2 * ((p : ℝ) : ℂ) ^ 2) + (a : ℂ) ^ 2 * ((p⁻¹ : ℝ) : ℂ) ^ 2 + 1 / (2 * (Real.pi : ℂ)) - (a : ℂ) ^ 2 * ((q⁻¹ : ℝ) : ℂ) ^ 2 + 2 * (a : ℂ) * ((|(-t : ℝ)| : ℝ) : ℂ) * ((p : ℝ) : ℂ) * ((q⁻¹ : ℝ) : ℂ))) * D.W (ArchR.diagOne (a * |(-t : ℝ)| * p / q))) *
          ((((|(-t : ℝ)| : ℝ) : ℂ) ^ (s - 5 / 2 - cP - P₂.centralExponent)) * (((|q| : ℝ) : ℂ) ^ (u₀ + cP + P₂.centralExponent - 2 * s - 1)) *
            (((p : ℝ) : ℂ) ^ (u₀ - P₂.centralExponent - 3))) *
          ((Real.exp (-(Real.pi * (-t : ℝ) ^ 2 * p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * a ^ 2 / p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * a ^ 2 / q ^ 2)) : ℂ)) +
    (ArchR.quasiChar 0 sP (-t) * ArchR.quasiChar 0 a₀ (-t) * ArchR.quasiChar 0 1 t * ArchR.quasiChar 0 (n : ZMod 2) (-q : ℝ) * ArchR.quasiChar 0 a₀ (-q : ℝ)) *
          (W (-t) * (((((p : ℝ) : ℂ) * ArchR.quasiChar 0 1 t) * ((a : ℂ) ^ 2 * ArchR.quasiChar 0 1 t * (((p * (-q : ℝ))⁻¹ : ℝ) : ℂ)) ^ δ) *
              (-(((t : ℝ) : ℂ) ^ 2 * ((p : ℝ) : ℂ) ^ 2) + (a : ℂ) ^ 2 * ((p⁻¹ : ℝ) : ℂ) ^ 2 + 1 / (2 * (Real.pi : ℂ)) - (a : ℂ) ^ 2 * (((-q : ℝ)⁻¹ : ℝ) : ℂ) ^ 2 + 2 * (a : ℂ) * ((|t| : ℝ) : ℂ) * ((p : ℝ) : ℂ) * (((-q : ℝ)⁻¹ : ℝ) : ℂ))) * D.W (ArchR.diagOne (a * |t| * p / (-q : ℝ)))) *
          ((((|t| : ℝ) : ℂ) ^ (s - 5 / 2 - cP - P₂.centralExponent)) * (((|(-q : ℝ)| : ℝ) : ℂ) ^ (u₀ + cP + P₂.centralExponent - 2 * s - 1)) *
            (((p : ℝ) : ℂ) ^ (u₀ - P₂.centralExponent - 3))) *
          ((Real.exp (-(Real.pi * t ^ 2 * p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * a ^ 2 / p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * a ^ 2 / (-q : ℝ) ^ 2)) : ℂ)) +
    (ArchR.quasiChar 0 sP (-(-t : ℝ)) * ArchR.quasiChar 0 a₀ (-(-t : ℝ)) * ArchR.quasiChar 0 1 (-t : ℝ) * ArchR.quasiChar 0 (n : ZMod 2) (-q : ℝ) * ArchR.quasiChar 0 a₀ (-q : ℝ)) *
          (W (-(-t : ℝ)) * (((((p : ℝ) : ℂ) * ArchR.quasiChar 0 1 (-t : ℝ)) * ((a : ℂ) ^ 2 * ArchR.quasiChar 0 1 (-t : ℝ) * (((p * (-q : ℝ))⁻¹ : ℝ) : ℂ)) ^ δ) *
              (-((((-t : ℝ) : ℝ) : ℂ) ^ 2 * ((p : ℝ) : ℂ) ^ 2) + (a : ℂ) ^ 2 * ((p⁻¹ : ℝ) : ℂ) ^ 2 + 1 / (2 * (Real.pi : ℂ)) - (a : ℂ) ^ 2 * (((-q : ℝ)⁻¹ : ℝ) : ℂ) ^ 2 + 2 * (a : ℂ) * ((|(-t : ℝ)| : ℝ) : ℂ) * ((p : ℝ) : ℂ) * (((-q : ℝ)⁻¹ : ℝ) : ℂ))) * D.W (ArchR.diagOne (a * |(-t : ℝ)| * p / (-q : ℝ)))) *
          ((((|(-t : ℝ)| : ℝ) : ℂ) ^ (s - 5 / 2 - cP - P₂.centralExponent)) * (((|(-q : ℝ)| : ℝ) : ℂ) ^ (u₀ + cP + P₂.centralExponent - 2 * s - 1)) *
            (((p : ℝ) : ℂ) ^ (u₀ - P₂.centralExponent - 3))) *
          ((Real.exp (-(Real.pi * (-t : ℝ) ^ 2 * p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * a ^ 2 / p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * a ^ 2 / (-q : ℝ) ^ 2)) : ℂ)) =
    (4 * (-1 : ℂ) ^ a₀.val * ρ) * (((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (ν₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              (((t / r : ℝ) : ℂ) ^ (ν₂) * (Real.exp (-(Real.pi * (t / r) ^ 2)) : ℂ)) / (r : ℂ)) *
          ((t : ℝ) : ℂ) ^ (s + 1 / 2 - cP - (μ₁ + μ₂)) *
          ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (μ₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              ((((t * p / q) / r : ℝ) : ℂ) ^ (μ₂) * (Real.exp (-(Real.pi * ((t * p / q) / r) ^ 2)) : ℂ)) / (r : ℂ)) *
          ((p : ℝ) : ℂ) ^ (u₀ - (μ₁ + μ₂) - (δ : ℂ)) * ((q : ℝ) : ℂ) ^ (u₀ + cP + (μ₁ + μ₂) - 2 * s - 3 - (δ : ℂ)) *
          (Real.exp (-(Real.pi / p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * t ^ 2 * p ^ 2)) : ℂ) *
          (Real.exp (-(Real.pi / q ^ 2)) : ℂ)) := by
  subst ha1 hn hsP hc
  rcases (by decide : ∀ z : ZMod 2, z = 0 ∨ z = 1) b with rfl | rfl <;> rcases hδ with rfl | rfl
  · have ha₀ : a₀ = 0 := (by decide : ∀ x : ZMod 2, (((0 : ℕ) : ZMod 2) = x + 0) → x = 0) a₀ hδpar
    subst ha₀
    rw [show ((0 : ZMod 2) + 1 : ZMod 2) = 1 by decide] at hDpar hP₂
    subst hP₂
    have hce : (RealArchParam.principal μ₁ 1 μ₂ 1).centralExponent = μ₁ + μ₂ := rfl
    rw [hce]
    rw [show ((0 : ZMod 2) + 0 : ZMod 2) = 0 by decide, show ((2 : ℕ) : ZMod 2) = 0 by decide]
    simp only [v0, v1, pow_zero, pow_one, neg_neg, Nat.cast_zero, Nat.cast_one, one_mul, mul_one] at hDpar hW0 hWpar ⊢
    set SA : ℂ := ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (ν₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              ((((t) / r : ℝ) : ℂ) ^ (ν₂) * (Real.exp (-(Real.pi * ((t) / r) ^ 2)) : ℂ)) / (r : ℂ)) with hSA
    have r8 : |t| = t := abs_of_pos ht
    have r9 : |(-t)| = t := by rw [abs_neg, r8]
    rw [r9, r8]
    rw [show (-1 : ℝ) * t * p / q = -(t * p / q) by ring,
      show (-1 : ℝ) * t * p / -q = t * p / q by ring]
    have eτ : 0 < t * p / q := by positivity
    rw [hDpar _ eτ, hρ _ eτ]
    set QA : ℂ := ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (μ₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              (((t * p / q / r : ℝ) : ℂ) ^ (μ₂) * (Real.exp (-(Real.pi * (t * p / q / r) ^ 2)) : ℂ)) / (r : ℂ)) with hQA
    set τc : ℂ := ((t * p / q : ℝ) : ℂ) with hτc
    rw [hWpar t]
    have hWp : W t = ((t : ℂ) * SA) / 2 := by
      have h := hW0
      rw [hWpar t] at h
      linear_combination h / 2
    rw [hWp]
    simp only [quasiChar_neg _ _ _ ht.ne', quasiChar_neg _ _ _ hq.ne', quasiChar_zero_pos _ ht, quasiChar_zero_pos _ hq,
      v0, v1, pow_zero, pow_one]
    have r5 : |q| = q := abs_of_pos hq
    have r7 : |(-q)| = q := by rw [abs_neg, r5]
    rw [r7, r5, neg_sq t, neg_sq q]
    simp only [mul_neg, inv_neg]
    have he1 : ((Real.exp (-(Real.pi * (-1) ^ 2 / p ^ 2)) : ℝ) : ℂ) = ((Real.exp (-(Real.pi / p ^ 2)) : ℝ) : ℂ) := by
      congr 1; congr 1; ring
    have he2 : ((Real.exp (-(Real.pi * (-1) ^ 2 / q ^ 2)) : ℝ) : ℂ) = ((Real.exp (-(Real.pi / q ^ 2)) : ℝ) : ℂ) := by
      congr 1; congr 1; ring
    rw [he1, he2]
    set tA : ℂ := ((t : ℝ) : ℂ) ^ (s - 5 / 2 - cP - (μ₁ + μ₂)) with htA
    set qC : ℂ := ((q : ℝ) : ℂ) ^ (u₀ + cP + (μ₁ + μ₂) - 2 * s - 1) with hqC
    set pE : ℂ := ((p : ℝ) : ℂ) ^ (u₀ - (μ₁ + μ₂) - 3) with hpE
    set tα : ℂ := ((t : ℝ) : ℂ) ^ (s + 1 / 2 - cP - (μ₁ + μ₂)) with htα
    set pβ : ℂ := ((p : ℝ) : ℂ) ^ (u₀ - (μ₁ + μ₂) - 0) with hpβ
    set qγ : ℂ := ((q : ℝ) : ℂ) ^ (u₀ + cP + (μ₁ + μ₂) - 2 * s - 3 - 0) with hqγ
    set E1 : ℂ := ((Real.exp (-(Real.pi / p ^ 2)) : ℝ) : ℂ) with hE1
    set Et : ℂ := ((Real.exp (-(Real.pi * t ^ 2 * p ^ 2)) : ℝ) : ℂ) with hEt
    set E2 : ℂ := ((Real.exp (-(Real.pi / q ^ 2)) : ℝ) : ℂ) with hE2
    have hτc' : τc = (t : ℂ) * (p : ℂ) / (q : ℂ) := by rw [hτc]; push_cast; ring
    have R1 : tA * ((t : ℝ) : ℂ) * ((t : ℝ) : ℂ) * ((t : ℝ) : ℂ) * (pE * ((p : ℝ) : ℂ) * ((p : ℝ) : ℂ) * ((p : ℝ) : ℂ)) * (qC * ((q : ℝ) : ℂ)⁻¹ * ((q : ℝ) : ℂ)⁻¹) = tα * pβ * qγ := by
      rw [htA, hpE, hqC, htα, hpβ, hqγ, ofReal_cpow_eq_exp ht, ofReal_cpow_eq_exp hp0, ofReal_cpow_eq_exp hq,
        ofReal_cpow_eq_exp ht, ofReal_cpow_eq_exp hp0, ofReal_cpow_eq_exp hq,
        ofReal_eq_exp_log ht, ofReal_eq_exp_log hp0, ofReal_eq_exp_log hq]
      simp only [← Complex.exp_neg, ← Complex.exp_add]
      congr 1
      ring
    rw [hτc']
    clear_value SA QA tA qC pE tα pβ qγ E1 Et E2 τc
    push_cast
    linear_combination (4 * (1 : ℂ) * ρ * SA * QA * E1 * Et * E2) * R1
  · have ha₀ : a₀ = 1 := (by decide : ∀ x : ZMod 2, (((1 : ℕ) : ZMod 2) = x + 0) → x = 1) a₀ hδpar
    subst ha₀
    rw [show ((0 : ZMod 2) + 1 : ZMod 2) = 1 by decide] at hDpar hP₂
    subst hP₂
    have hce : (RealArchParam.principal μ₁ 1 μ₂ 1).centralExponent = μ₁ + μ₂ := rfl
    rw [hce]
    rw [show ((0 : ZMod 2) + 0 : ZMod 2) = 0 by decide, show ((2 : ℕ) : ZMod 2) = 0 by decide]
    simp only [v0, v1, pow_zero, pow_one, neg_neg, Nat.cast_zero, Nat.cast_one, one_mul, mul_one] at hDpar hW0 hWpar ⊢
    set SA : ℂ := ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (ν₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              ((((t) / r : ℝ) : ℂ) ^ (ν₂) * (Real.exp (-(Real.pi * ((t) / r) ^ 2)) : ℂ)) / (r : ℂ)) with hSA
    have r8 : |t| = t := abs_of_pos ht
    have r9 : |(-t)| = t := by rw [abs_neg, r8]
    rw [r9, r8]
    rw [show (-1 : ℝ) * t * p / q = -(t * p / q) by ring,
      show (-1 : ℝ) * t * p / -q = t * p / q by ring]
    have eτ : 0 < t * p / q := by positivity
    rw [hDpar _ eτ, hρ _ eτ]
    set QA : ℂ := ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (μ₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              (((t * p / q / r : ℝ) : ℂ) ^ (μ₂) * (Real.exp (-(Real.pi * (t * p / q / r) ^ 2)) : ℂ)) / (r : ℂ)) with hQA
    set τc : ℂ := ((t * p / q : ℝ) : ℂ) with hτc
    rw [hWpar t]
    have hWp : W t = ((t : ℂ) * SA) / 2 := by
      have h := hW0
      rw [hWpar t] at h
      linear_combination h / 2
    rw [hWp]
    simp only [quasiChar_neg _ _ _ ht.ne', quasiChar_neg _ _ _ hq.ne', quasiChar_zero_pos _ ht, quasiChar_zero_pos _ hq,
      v0, v1, pow_zero, pow_one]
    have r5 : |q| = q := abs_of_pos hq
    have r7 : |(-q)| = q := by rw [abs_neg, r5]
    rw [r7, r5, neg_sq t, neg_sq q]
    simp only [mul_neg, inv_neg]
    have he1 : ((Real.exp (-(Real.pi * (-1) ^ 2 / p ^ 2)) : ℝ) : ℂ) = ((Real.exp (-(Real.pi / p ^ 2)) : ℝ) : ℂ) := by
      congr 1; congr 1; ring
    have he2 : ((Real.exp (-(Real.pi * (-1) ^ 2 / q ^ 2)) : ℝ) : ℂ) = ((Real.exp (-(Real.pi / q ^ 2)) : ℝ) : ℂ) := by
      congr 1; congr 1; ring
    rw [he1, he2]
    set tA : ℂ := ((t : ℝ) : ℂ) ^ (s - 5 / 2 - cP - (μ₁ + μ₂)) with htA
    set qC : ℂ := ((q : ℝ) : ℂ) ^ (u₀ + cP + (μ₁ + μ₂) - 2 * s - 1) with hqC
    set pE : ℂ := ((p : ℝ) : ℂ) ^ (u₀ - (μ₁ + μ₂) - 3) with hpE
    set tα : ℂ := ((t : ℝ) : ℂ) ^ (s + 1 / 2 - cP - (μ₁ + μ₂)) with htα
    set pβ : ℂ := ((p : ℝ) : ℂ) ^ (u₀ - (μ₁ + μ₂) - 1) with hpβ
    set qγ : ℂ := ((q : ℝ) : ℂ) ^ (u₀ + cP + (μ₁ + μ₂) - 2 * s - 3 - 1) with hqγ
    set E1 : ℂ := ((Real.exp (-(Real.pi / p ^ 2)) : ℝ) : ℂ) with hE1
    set Et : ℂ := ((Real.exp (-(Real.pi * t ^ 2 * p ^ 2)) : ℝ) : ℂ) with hEt
    set E2 : ℂ := ((Real.exp (-(Real.pi / q ^ 2)) : ℝ) : ℂ) with hE2
    have hτc' : τc = (t : ℂ) * (p : ℂ) / (q : ℂ) := by rw [hτc]; push_cast; ring
    have R1 : tA * ((t : ℝ) : ℂ) * ((t : ℝ) : ℂ) * ((t : ℝ) : ℂ) * (pE * ((p : ℝ) : ℂ) * ((p : ℝ) : ℂ) * ((p : ℝ) : ℂ) * ((p : ℝ) : ℂ)⁻¹) * (qC * ((q : ℝ) : ℂ)⁻¹ * ((q : ℝ) : ℂ)⁻¹ * ((q : ℝ) : ℂ)⁻¹) = tα * pβ * qγ := by
      rw [htA, hpE, hqC, htα, hpβ, hqγ, ofReal_cpow_eq_exp ht, ofReal_cpow_eq_exp hp0, ofReal_cpow_eq_exp hq,
        ofReal_cpow_eq_exp ht, ofReal_cpow_eq_exp hp0, ofReal_cpow_eq_exp hq,
        ofReal_eq_exp_log ht, ofReal_eq_exp_log hp0, ofReal_eq_exp_log hq]
      simp only [← Complex.exp_neg, ← Complex.exp_add]
      congr 1
      ring
    rw [hτc']
    clear_value SA QA tA qC pE tα pβ qγ E1 Et E2 τc
    push_cast
    linear_combination (4 * (-1 : ℂ) * ρ * SA * QA * E1 * Et * E2) * R1
  · have ha₀ : a₀ = 1 := (by decide : ∀ x : ZMod 2, (((0 : ℕ) : ZMod 2) = x + 1) → x = 1) a₀ hδpar
    subst ha₀
    rw [show ((1 : ZMod 2) + 1 : ZMod 2) = 0 by decide] at hDpar hP₂
    subst hP₂
    have hce : (RealArchParam.principal μ₁ 0 μ₂ 0).centralExponent = μ₁ + μ₂ := rfl
    rw [hce]
    rw [show ((1 : ZMod 2) + 1 : ZMod 2) = 0 by decide, show ((2 : ℕ) : ZMod 2) = 0 by decide]
    simp only [v0, v1, pow_zero, pow_one, neg_neg, Nat.cast_zero, Nat.cast_one, one_mul, mul_one] at hDpar hW0 hWpar ⊢
    set SA : ℂ := ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (ν₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              ((((t) / r : ℝ) : ℂ) ^ (ν₂) * (Real.exp (-(Real.pi * ((t) / r) ^ 2)) : ℂ)) / (r : ℂ)) with hSA
    have r8 : |t| = t := abs_of_pos ht
    have r9 : |(-t)| = t := by rw [abs_neg, r8]
    rw [r9, r8]
    rw [show (-1 : ℝ) * t * p / q = -(t * p / q) by ring,
      show (-1 : ℝ) * t * p / -q = t * p / q by ring]
    have eτ : 0 < t * p / q := by positivity
    rw [hDpar _ eτ, hρ _ eτ]
    set QA : ℂ := ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (μ₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              (((t * p / q / r : ℝ) : ℂ) ^ (μ₂) * (Real.exp (-(Real.pi * (t * p / q / r) ^ 2)) : ℂ)) / (r : ℂ)) with hQA
    set τc : ℂ := ((t * p / q : ℝ) : ℂ) with hτc
    rw [hWpar t]
    have hWp : W t = ((t : ℂ) * SA) / 2 := by
      have h := hW0
      rw [hWpar t] at h
      linear_combination h / 2
    rw [hWp]
    simp only [quasiChar_neg _ _ _ ht.ne', quasiChar_neg _ _ _ hq.ne', quasiChar_zero_pos _ ht, quasiChar_zero_pos _ hq,
      v0, v1, pow_zero, pow_one]
    have r5 : |q| = q := abs_of_pos hq
    have r7 : |(-q)| = q := by rw [abs_neg, r5]
    rw [r7, r5, neg_sq t, neg_sq q]
    simp only [mul_neg, inv_neg]
    have he1 : ((Real.exp (-(Real.pi * (-1) ^ 2 / p ^ 2)) : ℝ) : ℂ) = ((Real.exp (-(Real.pi / p ^ 2)) : ℝ) : ℂ) := by
      congr 1; congr 1; ring
    have he2 : ((Real.exp (-(Real.pi * (-1) ^ 2 / q ^ 2)) : ℝ) : ℂ) = ((Real.exp (-(Real.pi / q ^ 2)) : ℝ) : ℂ) := by
      congr 1; congr 1; ring
    rw [he1, he2]
    set tA : ℂ := ((t : ℝ) : ℂ) ^ (s - 5 / 2 - cP - (μ₁ + μ₂)) with htA
    set qC : ℂ := ((q : ℝ) : ℂ) ^ (u₀ + cP + (μ₁ + μ₂) - 2 * s - 1) with hqC
    set pE : ℂ := ((p : ℝ) : ℂ) ^ (u₀ - (μ₁ + μ₂) - 3) with hpE
    set tα : ℂ := ((t : ℝ) : ℂ) ^ (s + 1 / 2 - cP - (μ₁ + μ₂)) with htα
    set pβ : ℂ := ((p : ℝ) : ℂ) ^ (u₀ - (μ₁ + μ₂) - 0) with hpβ
    set qγ : ℂ := ((q : ℝ) : ℂ) ^ (u₀ + cP + (μ₁ + μ₂) - 2 * s - 3 - 0) with hqγ
    set E1 : ℂ := ((Real.exp (-(Real.pi / p ^ 2)) : ℝ) : ℂ) with hE1
    set Et : ℂ := ((Real.exp (-(Real.pi * t ^ 2 * p ^ 2)) : ℝ) : ℂ) with hEt
    set E2 : ℂ := ((Real.exp (-(Real.pi / q ^ 2)) : ℝ) : ℂ) with hE2
    have hτc' : τc = (t : ℂ) * (p : ℂ) / (q : ℂ) := by rw [hτc]; push_cast; ring
    have R1 : tA * ((t : ℝ) : ℂ) * ((t : ℝ) : ℂ) * ((t : ℝ) : ℂ) * (pE * ((p : ℝ) : ℂ) * ((p : ℝ) : ℂ) * ((p : ℝ) : ℂ)) * (qC * ((q : ℝ) : ℂ)⁻¹ * ((q : ℝ) : ℂ)⁻¹) = tα * pβ * qγ := by
      rw [htA, hpE, hqC, htα, hpβ, hqγ, ofReal_cpow_eq_exp ht, ofReal_cpow_eq_exp hp0, ofReal_cpow_eq_exp hq,
        ofReal_cpow_eq_exp ht, ofReal_cpow_eq_exp hp0, ofReal_cpow_eq_exp hq,
        ofReal_eq_exp_log ht, ofReal_eq_exp_log hp0, ofReal_eq_exp_log hq]
      simp only [← Complex.exp_neg, ← Complex.exp_add]
      congr 1
      ring
    rw [hτc']
    clear_value SA QA tA qC pE tα pβ qγ E1 Et E2 τc
    push_cast
    linear_combination (4 * (-1 : ℂ) * ρ * SA * QA * E1 * Et * E2) * R1
  · have ha₀ : a₀ = 0 := (by decide : ∀ x : ZMod 2, (((1 : ℕ) : ZMod 2) = x + 1) → x = 0) a₀ hδpar
    subst ha₀
    rw [show ((1 : ZMod 2) + 1 : ZMod 2) = 0 by decide] at hDpar hP₂
    subst hP₂
    have hce : (RealArchParam.principal μ₁ 0 μ₂ 0).centralExponent = μ₁ + μ₂ := rfl
    rw [hce]
    rw [show ((1 : ZMod 2) + 1 : ZMod 2) = 0 by decide, show ((2 : ℕ) : ZMod 2) = 0 by decide]
    simp only [v0, v1, pow_zero, pow_one, neg_neg, Nat.cast_zero, Nat.cast_one, one_mul, mul_one] at hDpar hW0 hWpar ⊢
    set SA : ℂ := ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (ν₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              ((((t) / r : ℝ) : ℂ) ^ (ν₂) * (Real.exp (-(Real.pi * ((t) / r) ^ 2)) : ℂ)) / (r : ℂ)) with hSA
    have r8 : |t| = t := abs_of_pos ht
    have r9 : |(-t)| = t := by rw [abs_neg, r8]
    rw [r9, r8]
    rw [show (-1 : ℝ) * t * p / q = -(t * p / q) by ring,
      show (-1 : ℝ) * t * p / -q = t * p / q by ring]
    have eτ : 0 < t * p / q := by positivity
    rw [hDpar _ eτ, hρ _ eτ]
    set QA : ℂ := ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (μ₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              (((t * p / q / r : ℝ) : ℂ) ^ (μ₂) * (Real.exp (-(Real.pi * (t * p / q / r) ^ 2)) : ℂ)) / (r : ℂ)) with hQA
    set τc : ℂ := ((t * p / q : ℝ) : ℂ) with hτc
    rw [hWpar t]
    have hWp : W t = ((t : ℂ) * SA) / 2 := by
      have h := hW0
      rw [hWpar t] at h
      linear_combination h / 2
    rw [hWp]
    simp only [quasiChar_neg _ _ _ ht.ne', quasiChar_neg _ _ _ hq.ne', quasiChar_zero_pos _ ht, quasiChar_zero_pos _ hq,
      v0, v1, pow_zero, pow_one]
    have r5 : |q| = q := abs_of_pos hq
    have r7 : |(-q)| = q := by rw [abs_neg, r5]
    rw [r7, r5, neg_sq t, neg_sq q]
    simp only [mul_neg, inv_neg]
    have he1 : ((Real.exp (-(Real.pi * (-1) ^ 2 / p ^ 2)) : ℝ) : ℂ) = ((Real.exp (-(Real.pi / p ^ 2)) : ℝ) : ℂ) := by
      congr 1; congr 1; ring
    have he2 : ((Real.exp (-(Real.pi * (-1) ^ 2 / q ^ 2)) : ℝ) : ℂ) = ((Real.exp (-(Real.pi / q ^ 2)) : ℝ) : ℂ) := by
      congr 1; congr 1; ring
    rw [he1, he2]
    set tA : ℂ := ((t : ℝ) : ℂ) ^ (s - 5 / 2 - cP - (μ₁ + μ₂)) with htA
    set qC : ℂ := ((q : ℝ) : ℂ) ^ (u₀ + cP + (μ₁ + μ₂) - 2 * s - 1) with hqC
    set pE : ℂ := ((p : ℝ) : ℂ) ^ (u₀ - (μ₁ + μ₂) - 3) with hpE
    set tα : ℂ := ((t : ℝ) : ℂ) ^ (s + 1 / 2 - cP - (μ₁ + μ₂)) with htα
    set pβ : ℂ := ((p : ℝ) : ℂ) ^ (u₀ - (μ₁ + μ₂) - 1) with hpβ
    set qγ : ℂ := ((q : ℝ) : ℂ) ^ (u₀ + cP + (μ₁ + μ₂) - 2 * s - 3 - 1) with hqγ
    set E1 : ℂ := ((Real.exp (-(Real.pi / p ^ 2)) : ℝ) : ℂ) with hE1
    set Et : ℂ := ((Real.exp (-(Real.pi * t ^ 2 * p ^ 2)) : ℝ) : ℂ) with hEt
    set E2 : ℂ := ((Real.exp (-(Real.pi / q ^ 2)) : ℝ) : ℂ) with hE2
    have hτc' : τc = (t : ℂ) * (p : ℂ) / (q : ℂ) := by rw [hτc]; push_cast; ring
    have R1 : tA * ((t : ℝ) : ℂ) * ((t : ℝ) : ℂ) * ((t : ℝ) : ℂ) * (pE * ((p : ℝ) : ℂ) * ((p : ℝ) : ℂ) * ((p : ℝ) : ℂ) * ((p : ℝ) : ℂ)⁻¹) * (qC * ((q : ℝ) : ℂ)⁻¹ * ((q : ℝ) : ℂ)⁻¹ * ((q : ℝ) : ℂ)⁻¹) = tα * pβ * qγ := by
      rw [htA, hpE, hqC, htα, hpβ, hqγ, ofReal_cpow_eq_exp ht, ofReal_cpow_eq_exp hp0, ofReal_cpow_eq_exp hq,
        ofReal_cpow_eq_exp ht, ofReal_cpow_eq_exp hp0, ofReal_cpow_eq_exp hq,
        ofReal_eq_exp_log ht, ofReal_eq_exp_log hp0, ofReal_eq_exp_log hq]
      simp only [← Complex.exp_neg, ← Complex.exp_add]
      congr 1
      ring
    rw [hτc']
    clear_value SA QA tA qC pE tα pβ qγ E1 Et E2 τc
    push_cast
    linear_combination (4 * (1 : ℂ) * ρ * SA * QA * E1 * Et * E2) * R1

theorem ss_cc (c : ZMod 2) : signShift (c + c) = 0 := by
  rw [show c + c = 0 from by revert c; decide]; unfold signShift; simp
theorem ss_cc1 (c : ZMod 2) : signShift (c + (c + 1)) = 1 := by
  rw [show c + (c + 1) = 1 from by revert c; decide]; unfold signShift; simp

end S2M9

namespace FE9
open MeasureTheory

theorem fold_eval (F : ℝ → ℝ → ℝ → ℂ) (X : ℝ → ℝ → ℝ → ℂ) (C : ℂ)
    (hFint : Integrable (fun x : ℝ × ℝ × ℝ => F x.1 x.2.1 x.2.2)
      ((volume : Measure ℝ).prod ((volume : Measure ℝ).prod ((volume : Measure ℝ).restrict (Set.Ioi 0)))))
    (hpt : ∀ t q p : ℝ, 0 < t → 0 < q → 0 < p →
      F t q p + F (-t) q p + F t (-q) p + F (-t) (-q) p = C * X t p q) :
    ∫ x, F x.1 x.2.1 x.2.2 ∂((volume : Measure ℝ).prod ((volume : Measure ℝ).prod ((volume : Measure ℝ).restrict (Set.Ioi 0)))) =
      C * ∫ t in Set.Ioi (0 : ℝ), ∫ p in Set.Ioi (0 : ℝ), ∫ q in Set.Ioi (0 : ℝ), X t p q := by
  set ν : Measure ℝ := (volume : Measure ℝ).restrict (Set.Ioi 0) with hν

  have hΦ : MeasurePreserving (⇑(MeasurableEquiv.prodAssoc : (ℝ × ℝ) × ℝ ≃ᵐ ℝ × ℝ × ℝ))
      (((volume : Measure ℝ).prod (volume : Measure ℝ)).prod ν) ((volume : Measure ℝ).prod ((volume : Measure ℝ).prod ν)) :=
    measurePreserving_prodAssoc _ _ _
  have hFa : Integrable ((fun x : ℝ × ℝ × ℝ => F x.1 x.2.1 x.2.2) ∘ ⇑(MeasurableEquiv.prodAssoc : (ℝ × ℝ) × ℝ ≃ᵐ ℝ × ℝ × ℝ))
      (((volume : Measure ℝ).prod (volume : Measure ℝ)).prod ν) :=
    (hΦ.integrable_comp hFint.aestronglyMeasurable).2 hFint
  have step0 : ∫ x, F x.1 x.2.1 x.2.2 ∂((volume : Measure ℝ).prod ((volume : Measure ℝ).prod ν)) =
      ∫ pr : (ℝ × ℝ) × ℝ, F pr.1.1 pr.1.2 pr.2 ∂(((volume : Measure ℝ).prod (volume : Measure ℝ)).prod ν) := by
    rw [← hΦ.integral_comp (MeasurableEquiv.prodAssoc).measurableEmbedding]
    rfl
  have step1 : ∫ pr : (ℝ × ℝ) × ℝ, F pr.1.1 pr.1.2 pr.2 ∂(((volume : Measure ℝ).prod (volume : Measure ℝ)).prod ν) =
      ∫ pq : ℝ × ℝ, (∫ p, F pq.1 pq.2 p ∂ν) ∂((volume : Measure ℝ).prod (volume : Measure ℝ)) :=
    integral_prod (f := fun pr : (ℝ × ℝ) × ℝ => F pr.1.1 pr.1.2 pr.2) hFa
  have hh : Integrable (fun pq : ℝ × ℝ => ∫ p, F pq.1 pq.2 p ∂ν) ((volume : Measure ℝ).prod (volume : Measure ℝ)) :=
    hFa.integral_prod_left
  have step2 := LanglandsTunnell.integral_prod_eq_setIntegral_Ioi_setIntegral_Ioi_sum_reflections
    (fun pq : ℝ × ℝ => ∫ p, F pq.1 pq.2 p ∂ν) hh
  have hsl : ∀ᵐ pq : ℝ × ℝ ∂((volume : Measure ℝ).prod (volume : Measure ℝ)), Integrable (fun p => F pq.1 pq.2 p) ν :=
    hFa.prod_right_ae
  have hmp1 : MeasurePreserving (fun pq : ℝ × ℝ => (-pq.1, pq.2)) ((volume : Measure ℝ).prod (volume : Measure ℝ))
      ((volume : Measure ℝ).prod (volume : Measure ℝ)) :=
    (Measure.measurePreserving_neg (volume : Measure ℝ)).prod (MeasurePreserving.id (volume : Measure ℝ))
  have hmp2 : MeasurePreserving (fun pq : ℝ × ℝ => (pq.1, -pq.2)) ((volume : Measure ℝ).prod (volume : Measure ℝ))
      ((volume : Measure ℝ).prod (volume : Measure ℝ)) :=
    (MeasurePreserving.id (volume : Measure ℝ)).prod (Measure.measurePreserving_neg (volume : Measure ℝ))
  have hsl2 := hmp1.quasiMeasurePreserving.ae hsl
  have hsl3 := hmp2.quasiMeasurePreserving.ae hsl
  have hsl4 := hmp1.quasiMeasurePreserving.ae hsl3
  simp only at hsl2 hsl3 hsl4

  have key : ∀ᵐ pq : ℝ × ℝ ∂((volume : Measure ℝ).prod (volume : Measure ℝ)), 0 < pq.1 → 0 < pq.2 →
      (∫ p, F pq.1 pq.2 p ∂ν) + (∫ p, F (-pq.1) pq.2 p ∂ν) + (∫ p, F pq.1 (-pq.2) p ∂ν) + (∫ p, F (-pq.1) (-pq.2) p ∂ν) =
      C * ∫ p in Set.Ioi (0 : ℝ), X pq.1 p pq.2 := by
    filter_upwards [hsl, hsl2, hsl3, hsl4] with pq i1 i2 i3 i4 ht hq
    have i12 : Integrable (fun p => F pq.1 pq.2 p + F (-pq.1) pq.2 p) ν := i1.add i2
    have i123 : Integrable (fun p => F pq.1 pq.2 p + F (-pq.1) pq.2 p + F pq.1 (-pq.2) p) ν := i12.add i3
    rw [← integral_add i1 i2, ← integral_add i12 i3, ← integral_add i123 i4, hν, ← integral_const_mul]
    refine setIntegral_congr_fun measurableSet_Ioi fun p hp => ?_
    have hp : 0 < p := hp
    exact hpt pq.1 pq.2 p ht hq hp
  have key' := Measure.ae_ae_of_ae_prod key
  dsimp only at key' step2
  rw [step0, step1, step2]
  have step3 : ∫ t in Set.Ioi (0 : ℝ), ∫ q in Set.Ioi (0 : ℝ),
      ((∫ p, F t q p ∂ν) + (∫ p, F (-t) q p ∂ν) + (∫ p, F t (-q) p ∂ν) + (∫ p, F (-t) (-q) p ∂ν)) =
      ∫ t in Set.Ioi (0 : ℝ), ∫ q in Set.Ioi (0 : ℝ),
        C * ∫ p in Set.Ioi (0 : ℝ), X t p q := by
    refine integral_congr_ae ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi, ae_restrict_of_ae key'] with t ht hk
    refine integral_congr_ae ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi, ae_restrict_of_ae hk] with q hq hk2
    exact hk2 ht hq
  rw [step3]
  simp only [integral_const_mul]
  rcases eq_or_ne C 0 with hC0 | hCst
  · simp [hC0]
  have hswap : ∀ᵐ t : ℝ ∂(volume : Measure ℝ), 0 < t →
      (∫ q in Set.Ioi (0 : ℝ), ∫ p in Set.Ioi (0 : ℝ), X t p q) =
      ∫ p in Set.Ioi (0 : ℝ), ∫ q in Set.Ioi (0 : ℝ), X t p q := by
    have hst : ∀ᵐ t : ℝ ∂(volume : Measure ℝ), Integrable (fun qp : ℝ × ℝ => F t qp.1 qp.2) ((volume : Measure ℝ).prod ν) :=
      hFint.prod_right_ae
    have hst' : ∀ᵐ t : ℝ ∂(volume : Measure ℝ), Integrable (fun qp : ℝ × ℝ => F (-t) qp.1 qp.2) ((volume : Measure ℝ).prod ν) :=
      (Measure.measurePreserving_neg (volume : Measure ℝ)).quasiMeasurePreserving.ae hst
    have hmq : MeasurePreserving (fun qp : ℝ × ℝ => (-qp.1, qp.2)) ((volume : Measure ℝ).prod ν) ((volume : Measure ℝ).prod ν) :=
      (Measure.measurePreserving_neg (volume : Measure ℝ)).prod (MeasurePreserving.id ν)
    filter_upwards [hst, hst'] with t i1 i2 ht
    have i3 : Integrable (fun qp : ℝ × ℝ => F t (-qp.1) qp.2) ((volume : Measure ℝ).prod ν) :=
      (hmq.integrable_comp i1.aestronglyMeasurable).mpr i1
    have i4 : Integrable (fun qp : ℝ × ℝ => F (-t) (-qp.1) qp.2) ((volume : Measure ℝ).prod ν) :=
      (hmq.integrable_comp i2.aestronglyMeasurable).mpr i2
    have hsum0 : Integrable (fun qp : ℝ × ℝ => C⁻¹ *
        (F t qp.1 qp.2 + F (-t) qp.1 qp.2 + F t (-qp.1) qp.2 + F (-t) (-qp.1) qp.2))
        ((volume : Measure ℝ).prod ν) := (((i1.add i2).add i3).add i4).const_mul _
    have hmeas_eq : ((volume : Measure ℝ).prod ν) = ((volume : Measure ℝ).prod (volume : Measure ℝ)).restrict (Set.univ ×ˢ Set.Ioi 0) := by
      rw [hν, ← Measure.prod_restrict, Measure.restrict_univ]
    have hsum : Integrable (fun qp : ℝ × ℝ => C⁻¹ *
        (F t qp.1 qp.2 + F (-t) qp.1 qp.2 + F t (-qp.1) qp.2 + F (-t) (-qp.1) qp.2))
        (((volume : Measure ℝ).prod (volume : Measure ℝ)).restrict (Set.Ioi 0 ×ˢ Set.Ioi 0)) := by
      rw [hmeas_eq] at hsum0
      exact hsum0.mono_measure (Measure.restrict_mono (Set.prod_mono (Set.subset_univ _) subset_rfl) le_rfl)
    have hK : Integrable (Function.uncurry fun (q p : ℝ) => X t p q)
        (((volume : Measure ℝ).restrict (Set.Ioi 0)).prod ((volume : Measure ℝ).restrict (Set.Ioi 0))) := by
      rw [Measure.prod_restrict]
      refine hsum.congr ?_
      filter_upwards [ae_restrict_mem (measurableSet_Ioi.prod measurableSet_Ioi)] with qp hqp
      obtain ⟨hq, hp⟩ := hqp
      have hq : 0 < qp.1 := hq
      have hp : 0 < qp.2 := hp
      have e := hpt t qp.1 qp.2 ht hq hp
      dsimp only [Function.uncurry]
      rw [e, ← mul_assoc, inv_mul_cancel₀ hCst, one_mul]
    exact integral_integral_swap hK
  have step4 : ∫ t in Set.Ioi (0 : ℝ), ∫ q in Set.Ioi (0 : ℝ), ∫ p in Set.Ioi (0 : ℝ), X t p q =
      ∫ t in Set.Ioi (0 : ℝ), ∫ p in Set.Ioi (0 : ℝ), ∫ q in Set.Ioi (0 : ℝ), X t p q := by
    refine integral_congr_ae ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi, ae_restrict_of_ae hswap] with t ht hk
    exact hk ht
  rw [step4]

end FE9

open S2M9 Set in

theorem solution
    (ν₁ ν₂ : ℂ) (b c : ZMod 2) (hc : c = b + 1)
    (W : ℝ → ℂ) (hWc : ContinuousOn W {t : ℝ | t ≠ 0})
    (hW : ∀ t : ℝ, 0 < t →
      W t + (-1 : ℂ) ^ b.val * W (-t) =
        (t : ℂ) * ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (ν₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              ((((t) / r : ℝ) : ℂ) ^ (ν₂) * (Real.exp (-(Real.pi * ((t) / r) ^ 2)) : ℂ)) / (r : ℂ)))
    (hWpar : ∀ t : ℝ, W (-t) = (-1 : ℂ) ^ b.val * W t)
    (μ₁ μ₂ : ℂ) {P₂ : RealArchParam} (D : ArchDatumR P₂) (hP₂ : P₂ = RealArchParam.principal μ₁ c μ₂ c)
    (ρ : ℂ)
    (hρ : ∀ τ : ℝ, 0 < τ →
      D.W (ArchR.diagOne τ) = ρ * (τ : ℂ) *
        ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (μ₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              (((τ / r : ℝ) : ℂ) ^ (μ₂) * (Real.exp (-(Real.pi * (τ / r) ^ 2)) : ℂ)) / (r : ℂ)))
    (hDpar : ∀ τ : ℝ, 0 < τ → D.W (ArchR.diagOne (-τ)) = (-1 : ℂ) ^ c.val * D.W (ArchR.diagOne τ))
    (a : ℝ) (ha1 : a = -1) (u₀ cP : ℂ) (hcP : cP = ν₁ + ν₂) (a₀ sP : ZMod 2) (hsP : sP = b + b)
    (n : ℕ) (hn : n = 2) (δ : ℕ) (hδ : δ = 0 ∨ δ = 1) (hδpar : ((δ : ℕ) : ZMod 2) = a₀ + b) :
    ∃ σ : ℝ, ∀ s : ℂ, σ < s.re →
      Complex.Gammaℝ (2 * s - cP - P₂.centralExponent + n + 1) *
        (∫ t : ℝ, ∫ q : ℝ, ∫ p in Set.Ioi (0 : ℝ),
          (ArchR.quasiChar 0 sP (-t) * ArchR.quasiChar 0 a₀ (-t) * ArchR.quasiChar 0 1 t * ArchR.quasiChar 0 (n : ZMod 2) q * ArchR.quasiChar 0 a₀ q) *
          (W (-t) * (((((p : ℝ) : ℂ) * ArchR.quasiChar 0 1 t) * ((a : ℂ) ^ 2 * ArchR.quasiChar 0 1 t * (((p * q)⁻¹ : ℝ) : ℂ)) ^ δ) *
              (-(((t : ℝ) : ℂ) ^ 2 * ((p : ℝ) : ℂ) ^ 2) + (a : ℂ) ^ 2 * ((p⁻¹ : ℝ) : ℂ) ^ 2 + 1 / (2 * (Real.pi : ℂ)) - (a : ℂ) ^ 2 * ((q⁻¹ : ℝ) : ℂ) ^ 2 + 2 * (a : ℂ) * ((|t| : ℝ) : ℂ) * ((p : ℝ) : ℂ) * ((q⁻¹ : ℝ) : ℂ))) * D.W (ArchR.diagOne (a * |t| * p / q))) *
          ((((|t| : ℝ) : ℂ) ^ (s - 5 / 2 - cP - P₂.centralExponent)) * (((|q| : ℝ) : ℂ) ^ (u₀ + cP + P₂.centralExponent - 2 * s - 1)) *
            (((p : ℝ) : ℂ) ^ (u₀ - P₂.centralExponent - 3))) *
          ((Real.exp (-(Real.pi * t ^ 2 * p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * a ^ 2 / p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * a ^ 2 / q ^ 2)) : ℂ))) =
      (-1 : ℂ) ^ (b.val + δ) * 2 * ρ * ((Complex.Gammaℝ (s + 1 / 2 + ((-ν₁ + -u₀) + signShift (b + a₀))) *
          Complex.Gammaℝ (s + 1 / 2 + ((-ν₂ + -u₀) + signShift (b + a₀)))) *
          ((Complex.Gammaℝ (s + 1 / 2 + ((-ν₁ + -μ₁) + signShift (b + c))) *
            Complex.Gammaℝ (s + 1 / 2 + ((-ν₂ + -μ₁) + signShift (b + c)))) *
            (Complex.Gammaℝ (s + 1 / 2 + ((-ν₁ + -μ₂) + signShift (b + c))) *
              Complex.Gammaℝ (s + 1 / 2 + ((-ν₂ + -μ₂) + signShift (b + c)))))) := by
  have ha : a ≠ 0 := by rw [ha1]; norm_num
  have hW' : ∀ t : ℝ, 0 < t → W t + (-1 : ℂ) ^ b.val * W (-t) = (t : ℂ) * ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (ν₁ + signShift (b + b)) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              ((((t) / r : ℝ) : ℂ) ^ (ν₂ + signShift (b + b)) * (Real.exp (-(Real.pi * ((t) / r) ^ 2)) : ℂ)) / (r : ℂ)) := by
    intro t ht; rw [S2M9.ss_cc, add_zero, add_zero]; exact hW t ht
  obtain ⟨σI, hI⟩ :=
    LanglandsTunnell.Converse.exists_forall_integrable_dualQuadruple_and_torusTriple_detPow_blockQuadratic_colHarmonic_of_evenSheet
      ν₁ ν₂ b W hWc hWpar hW' D a ha u₀ cP a₀ sP n δ hδ
  have hce : P₂.centralExponent = μ₁ + μ₂ := by rw [hP₂]; rfl
  set R : ℝ := |u₀.re| + |ν₁.re| + |ν₂.re| + |μ₁.re| + |μ₂.re| + |cP.re| + 6 with hR
  refine ⟨max σI R, fun s hs => ?_⟩
  have hsI : σI < s.re := lt_of_le_of_lt (le_max_left _ _) hs
  have hsR : R < s.re := lt_of_le_of_lt (le_max_right _ _) hs
  have habs : ∀ x : ℝ, -|x| ≤ x ∧ x ≤ |x| := fun x => ⟨neg_abs_le x, le_abs_self x⟩
  obtain ⟨hu1, hu2⟩ := habs u₀.re
  obtain ⟨hn11, hn12⟩ := habs ν₁.re
  obtain ⟨hn21, hn22⟩ := habs ν₂.re
  obtain ⟨hm11, hm12⟩ := habs μ₁.re
  obtain ⟨hm21, hm22⟩ := habs μ₂.re
  obtain ⟨hc1, hc2⟩ := habs cP.re
  have hR' : |u₀.re| + |ν₁.re| + |ν₂.re| + |μ₁.re| + |μ₂.re| + |cP.re| + 6 < s.re := by rw [hR] at hsR; exact hsR
  have hcPre : cP.re = ν₁.re + ν₂.re := by rw [hcP, Complex.add_re]
  have hδr : (0 : ℝ) ≤ (δ : ℝ) := δ.cast_nonneg
  have hδr1 : (δ : ℝ) ≤ 1 := by rcases hδ with h | h <;> simp [h]

  obtain ⟨F, hF⟩ : ∃ F : ℝ → ℝ → ℝ → ℂ, ∀ t q p : ℝ, F t q p =
        (ArchR.quasiChar 0 sP (-t) * ArchR.quasiChar 0 a₀ (-t) * ArchR.quasiChar 0 1 t * ArchR.quasiChar 0 (n : ZMod 2) q * ArchR.quasiChar 0 a₀ q) *
          (W (-t) * (((((p : ℝ) : ℂ) * ArchR.quasiChar 0 1 t) * ((a : ℂ) ^ 2 * ArchR.quasiChar 0 1 t * (((p * q)⁻¹ : ℝ) : ℂ)) ^ δ) *
              (-(((t : ℝ) : ℂ) ^ 2 * ((p : ℝ) : ℂ) ^ 2) + (a : ℂ) ^ 2 * ((p⁻¹ : ℝ) : ℂ) ^ 2 + 1 / (2 * (Real.pi : ℂ)) - (a : ℂ) ^ 2 * ((q⁻¹ : ℝ) : ℂ) ^ 2 + 2 * (a : ℂ) * ((|t| : ℝ) : ℂ) * ((p : ℝ) : ℂ) * ((q⁻¹ : ℝ) : ℂ))) * D.W (ArchR.diagOne (a * |t| * p / q))) *
          ((((|t| : ℝ) : ℂ) ^ (s - 5 / 2 - cP - P₂.centralExponent)) * (((|q| : ℝ) : ℂ) ^ (u₀ + cP + P₂.centralExponent - 2 * s - 1)) *
            (((p : ℝ) : ℂ) ^ (u₀ - P₂.centralExponent - 3))) *
          ((Real.exp (-(Real.pi * t ^ 2 * p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * a ^ 2 / p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * a ^ 2 / q ^ 2)) : ℂ)) := ⟨_, fun _ _ _ => rfl⟩
  set ν : Measure ℝ := (volume : Measure ℝ).restrict (Set.Ioi 0) with hν
  have hFint : Integrable (fun x : ℝ × ℝ × ℝ => F x.1 x.2.1 x.2.2)
      ((volume : Measure ℝ).prod ((volume : Measure ℝ).prod ((volume : Measure ℝ).restrict (Set.Ioi 0)))) := by
    have h := (hI s hsI).2 (-1) 1 (1 / (2 * (Real.pi : ℂ))) (-1) 2
    refine h.congr (ae_of_all _ fun x => ?_)
    simp only [hF]
    ring
  simp only [← hF]
  have hiter : (∫ t : ℝ, ∫ q : ℝ, ∫ p in Set.Ioi (0 : ℝ), F t q p) =
      ∫ x, F x.1 x.2.1 x.2.2 ∂((volume : Measure ℝ).prod ((volume : Measure ℝ).prod ν)) := by
    rw [integral_prod (f := fun x : ℝ × ℝ × ℝ => F x.1 x.2.1 x.2.2) hFint]
    refine integral_congr_ae ?_
    filter_upwards [hFint.prod_right_ae] with t ht
    exact (integral_prod (f := fun yz : ℝ × ℝ => F t yz.1 yz.2) ht).symm
  rw [hiter]
  have f1 := FE9.fold_eval F (fun t p q => ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (ν₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              (((t / r : ℝ) : ℂ) ^ (ν₂) * (Real.exp (-(Real.pi * (t / r) ^ 2)) : ℂ)) / (r : ℂ)) *
          ((t : ℝ) : ℂ) ^ (s + 1 / 2 - cP - (μ₁ + μ₂)) *
          ((4 : ℂ) * ∫ r in Set.Ioi (0 : ℝ),
            ((r : ℂ) ^ (μ₁) * (Real.exp (-(Real.pi * r ^ 2)) : ℂ)) *
              ((((t * p / q) / r : ℝ) : ℂ) ^ (μ₂) * (Real.exp (-(Real.pi * ((t * p / q) / r) ^ 2)) : ℂ)) / (r : ℂ)) *
          ((p : ℝ) : ℂ) ^ (u₀ - (μ₁ + μ₂) - (δ : ℂ)) * ((q : ℝ) : ℂ) ^ (u₀ + cP + (μ₁ + μ₂) - 2 * s - 3 - (δ : ℂ)) *
          (Real.exp (-(Real.pi / p ^ 2)) : ℂ) * (Real.exp (-(Real.pi * t ^ 2 * p ^ 2)) : ℂ) *
          (Real.exp (-(Real.pi / q ^ 2)) : ℂ)) (4 * (-1 : ℂ) ^ a₀.val * ρ) hFint (by
    intro t q p ht hq hp
    rw [hF, hF, hF, hF]
    exact S2M9.qpw ν₁ ν₂ b c hc W μ₁ μ₂ D hP₂ ρ hρ hDpar a ha1 u₀ cP a₀ sP hsP n hn δ hδ hδpar s t q p ht hq hp (hW t ht) hWpar)
  rw [f1]

  have hbal : (u₀ - (μ₁ + μ₂) - (δ : ℂ)) - (u₀ + cP + (μ₁ + μ₂) - 2 * s - 3 - (δ : ℂ)) = 2 * (s + 1 / 2 - cP - (μ₁ + μ₂)) + 2 + ν₁ + ν₂ := by rw [hcP]; ring
  have hK8 := LanglandsTunnell.integral_mulConvGaussian_torusGauss_eq_GammaR_prod_div_of_balance
    ν₁ ν₂ μ₁ μ₂ (s + 1 / 2 - cP - (μ₁ + μ₂)) (u₀ - (μ₁ + μ₂) - (δ : ℂ)) (u₀ + cP + (μ₁ + μ₂) - 2 * s - 3 - (δ : ℂ)) hbal
    (by simp only [Complex.add_re, Complex.sub_re, Complex.neg_re, Complex.one_re, Complex.div_ofNat_re, Complex.mul_re, Complex.re_ofNat, Complex.im_ofNat, Complex.natCast_re, zero_mul, sub_zero]; linarith only [hR', hcPre, hδr, hδr1, hu1, hu2, hn11, hn12, hn21, hn22, hm11, hm12, hm21, hm22, hc1, hc2]) (by simp only [Complex.add_re, Complex.sub_re, Complex.neg_re, Complex.one_re, Complex.div_ofNat_re, Complex.mul_re, Complex.re_ofNat, Complex.im_ofNat, Complex.natCast_re, zero_mul, sub_zero]; linarith only [hR', hcPre, hδr, hδr1, hu1, hu2, hn11, hn12, hn21, hn22, hm11, hm12, hm21, hm22, hc1, hc2]) (by simp only [Complex.add_re, Complex.sub_re, Complex.neg_re, Complex.one_re, Complex.div_ofNat_re, Complex.mul_re, Complex.re_ofNat, Complex.im_ofNat, Complex.natCast_re, zero_mul, sub_zero]; linarith only [hR', hcPre, hδr, hδr1, hu1, hu2, hn11, hn12, hn21, hn22, hm11, hm12, hm21, hm22, hc1, hc2]) (by simp only [Complex.add_re, Complex.sub_re, Complex.neg_re, Complex.one_re, Complex.div_ofNat_re, Complex.mul_re, Complex.re_ofNat, Complex.im_ofNat, Complex.natCast_re, zero_mul, sub_zero]; linarith only [hR', hcPre, hδr, hδr1, hu1, hu2, hn11, hn12, hn21, hn22, hm11, hm12, hm21, hm22, hc1, hc2]) (by simp only [Complex.add_re, Complex.sub_re, Complex.neg_re, Complex.one_re, Complex.div_ofNat_re, Complex.mul_re, Complex.re_ofNat, Complex.im_ofNat, Complex.natCast_re, zero_mul, sub_zero]; linarith only [hR', hcPre, hδr, hδr1, hu1, hu2, hn11, hn12, hn21, hn22, hm11, hm12, hm21, hm22, hc1, hc2]) (by simp only [Complex.add_re, Complex.sub_re, Complex.neg_re, Complex.one_re, Complex.div_ofNat_re, Complex.mul_re, Complex.re_ofNat, Complex.im_ofNat, Complex.natCast_re, zero_mul, sub_zero]; linarith only [hR', hcPre, hδr, hδr1, hu1, hu2, hn11, hn12, hn21, hn22, hm11, hm12, hm21, hm22, hc1, hc2])
  rw [hK8]

  subst hc
  have hss : signShift (b + a₀) = (δ : ℂ) := by
    rcases hδ with rfl | rfl
    · have h0 : b + a₀ = 0 := by rw [add_comm]; exact_mod_cast hδpar.symm
      rw [h0]; unfold signShift; simp
    · have h1 : b + a₀ = 1 := by rw [add_comm]; exact_mod_cast hδpar.symm
      rw [h1]; unfold signShift; simp
  have hsign : (-1 : ℂ) ^ (b.val + δ) = (-1 : ℂ) ^ a₀.val := by
    rcases (by decide : ∀ z : ZMod 2, z = 0 ∨ z = 1) b with rfl | rfl <;> rcases hδ with rfl | rfl
    · rw [(by decide : ∀ x : ZMod 2, (((0 : ℕ) : ZMod 2) = x + 0) → x = 0) a₀ hδpar]; simp
    · rw [(by decide : ∀ x : ZMod 2, (((1 : ℕ) : ZMod 2) = x + 0) → x = 1) a₀ hδpar]; simp [S2M9.v1]
    · rw [(by decide : ∀ x : ZMod 2, (((0 : ℕ) : ZMod 2) = x + 1) → x = 1) a₀ hδpar]; simp [S2M9.v1]
    · rw [(by decide : ∀ x : ZMod 2, (((1 : ℕ) : ZMod 2) = x + 1) → x = 0) a₀ hδpar]; simp [S2M9.v1]
  simp only [S2M9.ss_cc1, hss]
  have e1 : Complex.Gammaℝ ((s + 1 / 2 - cP - (μ₁ + μ₂)) - (u₀ - (μ₁ + μ₂) - (δ : ℂ)) + ν₁) = Complex.Gammaℝ (s + 1 / 2 - ν₂ - u₀ + (δ : ℂ)) :=
    congrArg Complex.Gammaℝ (by linear_combination (-1 : ℂ) * hcP)
  have e2 : Complex.Gammaℝ ((s + 1 / 2 - cP - (μ₁ + μ₂)) - (u₀ - (μ₁ + μ₂) - (δ : ℂ)) + ν₂) = Complex.Gammaℝ (s + 1 / 2 - ν₁ - u₀ + (δ : ℂ)) :=
    congrArg Complex.Gammaℝ (by linear_combination (-1 : ℂ) * hcP)
  have e3 : Complex.Gammaℝ ((s + 1 / 2 - cP - (μ₁ + μ₂)) + 1 + ν₁ + μ₁) = Complex.Gammaℝ (s + 1 / 2 - ν₂ - μ₂ + 1) :=
    congrArg Complex.Gammaℝ (by linear_combination (-1 : ℂ) * hcP)
  have e4 : Complex.Gammaℝ ((s + 1 / 2 - cP - (μ₁ + μ₂)) + 1 + ν₁ + μ₂) = Complex.Gammaℝ (s + 1 / 2 - ν₂ - μ₁ + 1) :=
    congrArg Complex.Gammaℝ (by linear_combination (-1 : ℂ) * hcP)
  have e5 : Complex.Gammaℝ ((s + 1 / 2 - cP - (μ₁ + μ₂)) + 1 + ν₂ + μ₁) = Complex.Gammaℝ (s + 1 / 2 - ν₁ - μ₂ + 1) :=
    congrArg Complex.Gammaℝ (by linear_combination (-1 : ℂ) * hcP)
  have e6 : Complex.Gammaℝ ((s + 1 / 2 - cP - (μ₁ + μ₂)) + 1 + ν₂ + μ₂) = Complex.Gammaℝ (s + 1 / 2 - ν₁ - μ₁ + 1) :=
    congrArg Complex.Gammaℝ (by linear_combination (-1 : ℂ) * hcP)
  have ed : Complex.Gammaℝ ((u₀ - (μ₁ + μ₂) - (δ : ℂ)) - (u₀ + cP + (μ₁ + μ₂) - 2 * s - 3 - (δ : ℂ)) + μ₁ + μ₂) = Complex.Gammaℝ (2 * s - cP - (μ₁ + μ₂) + 2 + 1) :=
    congrArg Complex.Gammaℝ (by ring)
  have ew : Complex.Gammaℝ (2 * s - cP - P₂.centralExponent + (n : ℂ) + 1) = Complex.Gammaℝ (2 * s - cP - (μ₁ + μ₂) + 2 + 1) :=
    congrArg Complex.Gammaℝ (by rw [hn, hce]; push_cast; ring)
  have et1 : Complex.Gammaℝ (s + 1 / 2 + ((-ν₁ + -u₀) + (δ : ℂ))) = Complex.Gammaℝ (s + 1 / 2 - ν₁ - u₀ + (δ : ℂ)) :=
    congrArg Complex.Gammaℝ (by ring)
  have et2 : Complex.Gammaℝ (s + 1 / 2 + ((-ν₂ + -u₀) + (δ : ℂ))) = Complex.Gammaℝ (s + 1 / 2 - ν₂ - u₀ + (δ : ℂ)) :=
    congrArg Complex.Gammaℝ (by ring)
  have et3 : Complex.Gammaℝ (s + 1 / 2 + ((-ν₁ + -μ₁) + 1)) = Complex.Gammaℝ (s + 1 / 2 - ν₁ - μ₁ + 1) :=
    congrArg Complex.Gammaℝ (by ring)
  have et4 : Complex.Gammaℝ (s + 1 / 2 + ((-ν₂ + -μ₁) + 1)) = Complex.Gammaℝ (s + 1 / 2 - ν₂ - μ₁ + 1) :=
    congrArg Complex.Gammaℝ (by ring)
  have et5 : Complex.Gammaℝ (s + 1 / 2 + ((-ν₁ + -μ₂) + 1)) = Complex.Gammaℝ (s + 1 / 2 - ν₁ - μ₂ + 1) :=
    congrArg Complex.Gammaℝ (by ring)
  have et6 : Complex.Gammaℝ (s + 1 / 2 + ((-ν₂ + -μ₂) + 1)) = Complex.Gammaℝ (s + 1 / 2 - ν₂ - μ₂ + 1) :=
    congrArg Complex.Gammaℝ (by ring)
  rw [e1, e2, e3, e4, e5, e6, ed, ew, et1, et2, et3, et4, et5, et6, hsign]
  have hwre : 0 < (2 * s - cP - (μ₁ + μ₂) + 2 + 1).re := (by simp only [Complex.add_re, Complex.sub_re, Complex.neg_re, Complex.one_re, Complex.div_ofNat_re, Complex.mul_re, Complex.re_ofNat, Complex.im_ofNat, Complex.natCast_re, zero_mul, sub_zero]; linarith only [hR', hcPre, hδr, hδr1, hu1, hu2, hn11, hn12, hn21, hn22, hm11, hm12, hm21, hm22, hc1, hc2])
  have hΓ : Complex.Gammaℝ (2 * s - cP - (μ₁ + μ₂) + 2 + 1) ≠ 0 := Complex.Gammaℝ_ne_zero_of_re_pos hwre
  generalize ((-1 : ℂ) ^ a₀.val) = ε
  field_simp
  ring
