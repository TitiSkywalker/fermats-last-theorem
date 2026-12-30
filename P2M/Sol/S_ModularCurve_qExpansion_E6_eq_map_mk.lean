module

public import Mathlib.NumberTheory.ModularForms.EisensteinSeries.QExpansion
public import Mathlib.NumberTheory.Bernoulli
public import P2M.Util
public import Definitions.Def_ModularCurve_X0

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_qExpansion_E6_eq_map_mk

open UpperHalfPlane ModularForm Finset

private lemma bernoulli'_five_s18 : bernoulli' 5 = 0 :=
  bernoulli'_eq_zero_of_odd (by decide) (by norm_num)

private lemma bernoulli'_six_s18 : bernoulli' 6 = 1 / 42 := by
  rw [bernoulli'_def]
  norm_num [Finset.sum_range_succ, bernoulli'_zero, bernoulli'_one, bernoulli'_two,
    bernoulli'_three, bernoulli'_four, bernoulli'_five_s18, Nat.choose]

private lemma bernoulli_six_s18 : bernoulli 6 = 1 / 42 := by
  rw [bernoulli_eq_bernoulli'_of_ne_one (by norm_num), bernoulli'_six_s18]

theorem solution :
    UpperHalfPlane.qExpansion 1 ⇑ModularForm.E₆ =
      PowerSeries.map (Int.castRingHom ℂ)
        (PowerSeries.mk fun n => if n = 0 then 1 else -504 * ∑ d ∈ n.divisors, (d : ℤ) ^ 5) := by
  ext m
  rw [show (ModularForm.E₆ : ModularForm _ 6) = E (by norm_num : 3 ≤ 6) from rfl]
  rw [EisensteinSeries.E_qExpansion_coeff (by norm_num : 3 ≤ 6) (by decide) m]
  simp only [PowerSeries.coeff_map, PowerSeries.coeff_mk]
  split_ifs with hm
  · simp
  · have hB : (bernoulli 6 : ℂ) = 1 / 42 := by
      rw [bernoulli_six_s18]; push_cast; ring
    rw [ArithmeticFunction.sigma_apply]
    push_cast
    rw [hB]
    norm_num

end S_ModularCurve_qExpansion_E6_eq_map_mk
end P2MW
end

-- merged from Theorems/Thm_ModularCurve_qExpansion_E6_eq_map_mk.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open UpperHalfPlane ModularForm Finset
theorem ModularCurve.qExpansion_E6_eq_map_mk :
    UpperHalfPlane.qExpansion 1 ⇑ModularForm.E₆ =
      PowerSeries.map (Int.castRingHom ℂ)
        (PowerSeries.mk fun n => if n = 0 then 1 else -504 * ∑ d ∈ n.divisors, (d : ℤ) ^ 5) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_qExpansion_E6_eq_map_mk.solution

end
