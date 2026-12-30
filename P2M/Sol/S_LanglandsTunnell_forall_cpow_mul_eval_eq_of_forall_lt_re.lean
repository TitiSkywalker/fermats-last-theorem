module

public import Mathlib.Analysis.Complex.CauchyIntegral
public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Analysis.Analytic.Uniqueness
public import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Analysis.Calculus.Deriv.Polynomial
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_forall_cpow_mul_eval_eq_of_forall_lt_re

theorem solution
    (N : ℕ) (hN : 1 < N) (P Q : Polynomial ℂ) (m n : ℤ) (c : ℝ)
    (h : ∀ u : ℂ, c < u.re →
      (N : ℂ) ^ ((m : ℂ) * u) * P.eval ((N : ℂ) ^ (-u)) = (N : ℂ) ^ ((n : ℂ) * u) * Q.eval ((N : ℂ) ^ (-u))) :
    ∀ u : ℂ, (N : ℂ) ^ ((m : ℂ) * u) * P.eval ((N : ℂ) ^ (-u)) = (N : ℂ) ^ ((n : ℂ) * u) * Q.eval ((N : ℂ) ^ (-u)) := by
  have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast (by omega : N ≠ 0)

  have hdcpow : ∀ a : ℂ, Differentiable ℂ (fun u : ℂ => (N : ℂ) ^ (a * u)) := by
    intro a
    have : (fun u : ℂ => (N : ℂ) ^ (a * u)) = fun u => Complex.exp (Complex.log (N : ℂ) * (a * u)) := by
      funext u; rw [Complex.cpow_def_of_ne_zero hN0]
    rw [this]
    exact Complex.differentiable_exp.comp ((differentiable_const _).mul ((differentiable_const _).mul differentiable_id))
  have hdneg : Differentiable ℂ (fun u : ℂ => (N : ℂ) ^ (-u)) := by
    have := hdcpow (-1); simpa using this
  have hdeval : ∀ R : Polynomial ℂ, Differentiable ℂ (fun u : ℂ => R.eval ((N : ℂ) ^ (-u))) := fun R =>
    (Polynomial.differentiable R).comp hdneg
  set f : ℂ → ℂ := fun u => (N : ℂ) ^ ((m : ℂ) * u) * P.eval ((N : ℂ) ^ (-u)) -
    (N : ℂ) ^ ((n : ℂ) * u) * Q.eval ((N : ℂ) ^ (-u)) with hf
  have hdf : Differentiable ℂ f := ((hdcpow m).mul (hdeval P)).sub ((hdcpow n).mul (hdeval Q))
  have han : AnalyticOnNhd ℂ f Set.univ := (hdf.differentiableOn).analyticOnNhd isOpen_univ

  set z₀ : ℂ := ((c + 1 : ℝ) : ℂ) with hz₀
  have hopen : IsOpen {u : ℂ | c < u.re} := isOpen_lt continuous_const Complex.continuous_re
  have hz₀mem : z₀ ∈ {u : ℂ | c < u.re} := by
    show c < z₀.re
    rw [hz₀, Complex.ofReal_re]; linarith
  have hev : ∀ᶠ u in nhds z₀, f u = (0 : ℂ → ℂ) u := by
    filter_upwards [hopen.mem_nhds hz₀mem] with u hu
    simp only [hf, Pi.zero_apply, sub_eq_zero]
    exact h u hu
  have hzero := han.eqOn_of_preconnected_of_eventuallyEq analyticOnNhd_const isPreconnected_univ (Set.mem_univ z₀) hev
  intro u
  have := hzero (Set.mem_univ u)
  simp only at this
  exact sub_eq_zero.1 this

end S_LanglandsTunnell_forall_cpow_mul_eval_eq_of_forall_lt_re
end P2MW
end

-- merged from Theorems/Thm_LanglandsTunnell_forall_cpow_mul_eval_eq_of_forall_lt_re.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem LanglandsTunnell.forall_cpow_mul_eval_eq_of_forall_lt_re
    (N : ℕ) (hN : 1 < N) (P Q : Polynomial ℂ) (m n : ℤ) (c : ℝ)
    (h : ∀ u : ℂ, c < u.re →
      (N : ℂ) ^ ((m : ℂ) * u) * P.eval ((N : ℂ) ^ (-u)) = (N : ℂ) ^ ((n : ℂ) * u) * Q.eval ((N : ℂ) ^ (-u))) :
    ∀ u : ℂ, (N : ℂ) ^ ((m : ℂ) * u) * P.eval ((N : ℂ) ^ (-u)) = (N : ℂ) ^ ((n : ℂ) * u) * Q.eval ((N : ℂ) ^ (-u)) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_forall_cpow_mul_eval_eq_of_forall_lt_re.solution

end
