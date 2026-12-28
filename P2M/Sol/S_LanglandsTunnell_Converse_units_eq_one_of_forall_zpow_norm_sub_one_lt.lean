module

public import Mathlib.Analysis.Complex.Basic
public import Definitions.Def_LanglandsTunnell_ConverseData
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_Converse_units_eq_one_of_forall_zpow_norm_sub_one_lt

set_option autoImplicit false

namespace LanglandsTunnell
namespace Converse
p2m_open "LanglandsTunnell.Converse LanglandsTunnell"

p2m_open "LanglandsTunnell.Converse P2MW.S_LanglandsTunnell_Converse_units_eq_one_of_forall_zpow_norm_sub_one_lt.LanglandsTunnell.Converse"

private theorem norm_le_one_of_forall_pow_norm_sub_one_lt (u : ℂ)
    (hu : ∀ n : ℕ, ‖u ^ n - 1‖ < 1) : ‖u‖ ≤ 1 := by
  by_contra h
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (2 : ℝ) (not_le.mp h)
  have h1 := hu n
  have h2 : ‖u‖ ^ n - 1 ≤ ‖u ^ n - 1‖ := by
    simpa only [norm_pow, norm_one] using norm_sub_norm_le (u ^ n) 1
  linarith

private theorem eq_zero_of_abs_le_pi_of_forall_cos_pos (t : ℝ) (htpi : |t| ≤ Real.pi)
    (h : ∀ n : ℕ, 0 < Real.cos (n * t)) : t = 0 := by
  by_contra hne
  have ht : 0 < |t| := abs_pos.mpr hne
  have hcos : ∀ n : ℕ, 0 < Real.cos (n * |t|) := by
    intro n
    have hn := h n
    rwa [← Real.cos_abs, abs_mul, Nat.abs_cast] at hn
  have hex : ∃ n : ℕ, Real.pi / 2 ≤ n * |t| := by
    obtain ⟨n, hn⟩ := exists_nat_ge (Real.pi / 2 / |t|)
    exact ⟨n, (div_le_iff₀ ht).mp hn⟩
  classical
  have hspec : Real.pi / 2 ≤ (Nat.find hex : ℝ) * |t| := Nat.find_spec hex
  have hpos : 0 < Nat.find hex := by
    rcases Nat.eq_zero_or_pos (Nat.find hex) with h0 | h0
    · exfalso
      rw [h0] at hspec
      simp only [Nat.cast_zero, zero_mul] at hspec
      linarith [Real.pi_pos]
    · exact h0
  have hprev : ¬ Real.pi / 2 ≤ ((Nat.find hex - 1 : ℕ) : ℝ) * |t| :=
    Nat.find_min hex (Nat.sub_lt hpos Nat.one_pos)
  rw [Nat.cast_sub hpos, Nat.cast_one] at hprev
  have hlt : (Nat.find hex : ℝ) * |t| < Real.pi / 2 + |t| := by
    have := not_le.mp hprev
    linarith
  have hle : (Nat.find hex : ℝ) * |t| ≤ Real.pi + Real.pi / 2 := by linarith
  have := Real.cos_nonpos_of_pi_div_two_le_of_le hspec hle
  linarith [hcos (Nat.find hex)]

end LanglandsTunnell.Converse

open _root_.LanglandsTunnell.Converse _root_.P2MW.S_LanglandsTunnell_Converse_units_eq_one_of_forall_zpow_norm_sub_one_lt.LanglandsTunnell.Converse in

theorem solution
    (z : ℂˣ)
    (hz : ∀ n : ℤ, ‖((z ^ n : ℂˣ) : ℂ) - 1‖ < 1) : z = 1 := by
  have hpow : ∀ n : ℤ, ‖(z : ℂ) ^ n - 1‖ < 1 := fun n => by
    simpa only [Units.val_zpow_eq_zpow_val] using hz n
  have hz1 : ‖(z : ℂ)‖ ≤ 1 :=
    norm_le_one_of_forall_pow_norm_sub_one_lt _ fun n => by
      simpa only [zpow_natCast] using hpow n
  have hz2 : ‖((z : ℂ))⁻¹‖ ≤ 1 :=
    norm_le_one_of_forall_pow_norm_sub_one_lt _ fun n => by
      have h := hpow (-(n : ℤ))
      rwa [zpow_neg, zpow_natCast, ← inv_pow] at h
  have hzpos : 0 < ‖(z : ℂ)‖ := norm_pos_iff.mpr z.ne_zero
  have hnorm : ‖(z : ℂ)‖ = 1 := by
    rw [norm_inv, inv_le_one₀ hzpos] at hz2
    exact le_antisymm hz1 hz2
  have hcos : ∀ n : ℕ, 0 < Real.cos (n * Complex.arg (z : ℂ)) := by
    intro n
    have h1 := hpow n
    rw [zpow_natCast] at h1
    have hre : ((z : ℂ) ^ n).re = Real.cos (n * Complex.arg (z : ℂ)) := by
      conv_lhs => rw [← Complex.norm_mul_exp_arg_mul_I (z : ℂ)]
      rw [hnorm, Complex.ofReal_one, one_mul, ← Complex.exp_nat_mul, ← mul_assoc]
      have hc : ((n : ℂ) * ((Complex.arg (z : ℂ) : ℝ) : ℂ))
          = (((n : ℝ) * Complex.arg (z : ℂ) : ℝ) : ℂ) := by
        push_cast
        ring
      rw [hc, Complex.exp_ofReal_mul_I_re]
    have h2 : |((z : ℂ) ^ n - 1).re| ≤ ‖(z : ℂ) ^ n - 1‖ := Complex.abs_re_le_norm _
    rw [Complex.sub_re, Complex.one_re, hre] at h2
    have h3 := (abs_lt.mp (lt_of_le_of_lt h2 h1)).1
    linarith
  have harg : Complex.arg (z : ℂ) = 0 :=
    eq_zero_of_abs_le_pi_of_forall_cos_pos _ (Complex.abs_arg_le_pi _) hcos
  have h := Complex.norm_mul_exp_arg_mul_I (z : ℂ)
  rw [hnorm, harg] at h
  simpa using h.symm

end S_LanglandsTunnell_Converse_units_eq_one_of_forall_zpow_norm_sub_one_lt
end P2MW
end

-- merged from Theorems/Thm_LanglandsTunnell_Converse_units_eq_one_of_forall_zpow_norm_sub_one_lt.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] NumberField.AdelicHaar.locallyCompactSpace_adeleRing NumberField.AdelicHaar.finite_residueField_adicCompletionIntegers NumberField.AdelicHaar.locallyCompactSpace_gl_adeleRing NumberField.AdelicHaar.locallyCompactSpace_finiteAdeleRing NumberField.AdelicHaar.compactSpace_adicCompletionIntegers NumberField.AdelicHaar.t2Space_finiteAdeleRing NumberField.AdelicHaar.t2Space_matrix_adeleRing NumberField.AdelicHaar.t2Space_adeleRing NumberField.AdelicHaar.fact_isOpen_adicCompletionIntegers NumberField.AdelicHaar.t2Space_gl_adeleRing NumberField.AdelicHaar.locallyCompactSpace_matrix_adeleRing NumberField.AdelicHaar.t2Space_infiniteAdeleRing NumberField.AdelicHaar.properSpace_adicCompletion NumberField.AdelicCentre.locallyCompactSpace_adelicPGL2 NumberField.AdelicCentre.isTopologicalGroup_adelicPGL2 NumberField.AdelicCentre.t2Space_adelicPGL2 NumberField.AdelicCentre.isClosed_center FixedPoints.instMulActionElemFixedPointsOfSMulCommClass_definitions FixedPoints.module FixedPoints.instSMulElemFixedPointsOfSMulCommClass_definitions FixedPoints.instAddCommMonoidElemFixedPoints_definitions
attribute [-simp] NumberField.StandardAddChar.ratArchLine_apply NumberField.StandardAddChar.AdelicTraceData.mk.sizeOf_spec NumberField.StandardAddChar.AdelicTraceData.mk.injEq AutomorphicForm.whittakerCoefficient_zero AutomorphicForm.CarrierPins.mk.injEq AutomorphicForm.CarrierPins.mk.sizeOf_spec AutomorphicForm.unipotentGL2_zero AutomorphicForm.constantTerm_const AutomorphicForm.constantTerm_zero AutomorphicForm.unipotentGL2_coe NumberField.AdelicTrace.traceDiag_apply NumberField.AdelicTrace.diag_apply LanglandsTunnell.TateLocal.conductorExponentAt_one LanglandsTunnell.TateLocal.charExt_coe_units LanglandsTunnell.TateLocal.modulus_one LanglandsTunnell.TateLocal.modulus_zero LanglandsTunnell.TateLocal.modulus_coe_units LanglandsTunnell.TateLocal.charExt_zero LanglandsTunnell.signEpsilon_one LanglandsTunnell.RealArchParam.epsilonFactor_principal LanglandsTunnell.RealArchParam.epsilonFactor_discrete LanglandsTunnell.signEpsilon_zero LanglandsTunnell.signShift_zero LanglandsTunnell.RealArchParam.twist_zero LanglandsTunnell.RealArchParam.discrete.sizeOf_spec LanglandsTunnell.RealArchParam.principal.injEq LanglandsTunnell.ComplexArchParam.dual_dual LanglandsTunnell.ComplexArchParam.mk.sizeOf_spec LanglandsTunnell.RealArchParam.dual_dual LanglandsTunnell.RealArchParam.discrete.injEq LanglandsTunnell.ComplexArchParam.twist_zero LanglandsTunnell.RealArchParam.principal.sizeOf_spec LanglandsTunnell.signShift_one LanglandsTunnell.ComplexArchParam.mk.injEq LanglandsTunnell.LDatum.mk.sizeOf_spec LanglandsTunnell.LDatum.badFactor_zero LanglandsTunnell.LDatum.mk.injEq AutomorphicForm.rightTranslationEmbed_smul_apply AutomorphicForm.CuspidalityNotion.mk.injEq AutomorphicForm.HeckeEigensystem.twist_b
attribute [-simp] AutomorphicForm.satakePow_zero AutomorphicForm.HeckeEigensystem.twist_a AutomorphicForm.HeckeEigensystem.mk.injEq AutomorphicForm.HeckeEigensystem.mk.sizeOf_spec AutomorphicForm.DescentPackage.mk.injEq AutomorphicForm.DescentPackage.mk.sizeOf_spec AutomorphicForm.CuspidalityNotion.mk.sizeOf_spec AutomorphicForm.satakePow_one FixedPoints.coe_zero FixedPoints.coe_smul FixedPoints.coe_add

set_option autoImplicit false

theorem LanglandsTunnell.Converse.units_eq_one_of_forall_zpow_norm_sub_one_lt
    (z : ℂˣ)
    (hz : ∀ n : ℤ, ‖((z ^ n : ℂˣ) : ℂ) - 1‖ < 1) : z = 1 := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_Converse_units_eq_one_of_forall_zpow_norm_sub_one_lt.solution

end
