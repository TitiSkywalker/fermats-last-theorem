module

public import Mathlib
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_GenusNumerics
public import Theorems.Thm_CuspForm_gamma0_eq_zero_of_mul_dedekindPsi_lt_twelve
public import Theorems.Thm_CuspForm_gamma0_weight_two_eq_zero_of_genusFormula_eq_zero
public import P2M.Sol.S_CuspForm_finiteDimensional_cuspForm
public import Theorems.Thm_ModularCurve_genusFormula_four
public import Theorems.Thm_ModularCurve_genusFormula_nine
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_eq_zero_of_level_dvd_four_or_dvd_nine
attribute [-instance] ModularCurve.instFiniteProjectiveLine ModularCurve.unimodularRowSetoid ModularCurve.PhiGen.instNeZeroPhiGenCosetA HeckeEis.instFiniteIndexHeckeUpper ModularCurve.CuspSpace.instNonempty ModularCurve.CuspSpace.instSubsingletonOfOne ModularCurve.CuspSpace.instFinite
attribute [-simp] ModularCurve.ProjectiveLine.map_mk ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularCurve.coeffEmb_coeff ModularCurve.coeffMap_coeff ModularCurve.coeffMap_id ModularCurve.coeffMap_single ModularCurve.Period.IsEquivariantPrimitive.periodHom_apply ModularCurve.Period.IsEquivariantPrimitive.period_one ModularCurve.Period.jConjMat_apply_zero_one ModularCurve.Period.jConjSL_coe ModularCurve.Period.jConjMat_apply_one_zero ModularCurve.Period.jConjMat_apply_one_one ModularCurve.Period.jConjGamma0_coe ModularCurve.Period.charInvolution_apply ModularCurve.Period.jConjMat_apply_zero_zero HeckeEis.heckeConjMat_apply_one_one HeckeEis.coe_heckeConjSL HeckeEis.mem_heckeUpperSL HeckeEis.resHom_apply HeckeEis.heckeConjMat_apply_zero_one HeckeEis.coe_transferAux HeckeEis.coe_heckeConj HeckeEis.alphaMat_apply_one_one HeckeEis.heckeConjMat_apply_one_zero HeckeEis.alphaMat_apply_zero_one HeckeEis.pullbackHom_apply HeckeEis.alphaMat_apply_one_zero HeckeEis.alphaMat_apply_zero_zero HeckeEis.heckeConjMat_apply_zero_zero ModularCurve.CuspSpace.cuspDenomAux_infty
attribute [-simp] ModularCurve.CuspSpace.cuspDenomAux_coe ModularCurve.CuspSpace.cuspDenom_mk_zero ModularCurve.CuspSpace.cuspDenom_mk_infty ModularCurve.mapGL_apply_coe ModularCurve.ratPoint_one_zero ModularCurve.ratPoint_zero_right ModularCurve.CuspSpace.fromCoset_mk ModularCurve.CuspSpace.cuspDenom_mk ModularCurve.ratPoint_zero_one

set_option autoImplicit false

namespace Ws23
namespace SmallLevelVanishing
open ModularCurve

theorem dedekindPsi_two : dedekindPsi 2 = 3 := by
  rw [dedekindPsi, show Nat.divisors 2 = {1, 2} from by decide]
  have h1 : Squarefree (1 : ℕ) := squarefree_one
  have h2 : Squarefree (2 : ℕ) := Nat.prime_two.prime.squarefree
  rw [Finset.filter_insert, if_pos h1, Finset.filter_singleton, if_pos h2]
  decide

theorem dedekindPsi_three : dedekindPsi 3 = 4 := by
  rw [dedekindPsi, show Nat.divisors 3 = {1, 3} from by decide]
  have h1 : Squarefree (1 : ℕ) := squarefree_one
  have h3 : Squarefree (3 : ℕ) := Nat.prime_three.prime.squarefree
  rw [Finset.filter_insert, if_pos h1, Finset.filter_singleton, if_pos h3]
  decide

theorem eq_of_dvd_four_or_dvd_nine {N : ℕ} (hN : N ∣ 4 ∨ N ∣ 9) :
    N = 1 ∨ N = 2 ∨ N = 3 ∨ N = 4 ∨ N = 9 := by
  rcases hN with h | h
  · have hm : N ∈ Nat.divisors 4 := Nat.mem_divisors.2 ⟨h, by norm_num⟩
    rw [show Nat.divisors 4 = {1, 2, 4} from by decide] at hm
    simp only [Finset.mem_insert, Finset.mem_singleton] at hm
    omega
  · have hm : N ∈ Nat.divisors 9 := Nat.mem_divisors.2 ⟨h, by norm_num⟩
    rw [show Nat.divisors 9 = {1, 3, 9} from by decide] at hm
    simp only [Finset.mem_insert, Finset.mem_singleton] at hm
    omega

theorem main (N : ℕ) (hN : N ∣ 4 ∨ N ∣ 9) (g : CuspForm (CongruenceSubgroup.Gamma0 N) 2) : g = 0 := by
  haveI : NeZero N := ⟨by rintro rfl; simp at hN⟩
  rcases eq_of_dvd_four_or_dvd_nine hN with rfl | rfl | rfl | rfl | rfl
  · exact CuspForm.gamma0_eq_zero_of_mul_dedekindPsi_lt_twelve 1 2 (by rw [dedekindPsi_one]; norm_num) g
  · exact CuspForm.gamma0_eq_zero_of_mul_dedekindPsi_lt_twelve 2 2 (by rw [dedekindPsi_two]; norm_num) g
  · exact CuspForm.gamma0_eq_zero_of_mul_dedekindPsi_lt_twelve 3 2 (by rw [dedekindPsi_three]; norm_num) g
  · exact CuspForm.gamma0_weight_two_eq_zero_of_genusFormula_eq_zero 4 genusFormula_four g
  · exact CuspForm.gamma0_weight_two_eq_zero_of_genusFormula_eq_zero 9 genusFormula_nine g

end Ws23.SmallLevelVanishing

theorem solution
    (N : ℕ) [NeZero N] (hN : N ∣ 4 ∨ N ∣ 9) (g : CuspForm (CongruenceSubgroup.Gamma0 N) 2) : g = 0 :=
  Ws23.SmallLevelVanishing.main N hN g

end S_CuspForm_eq_zero_of_level_dvd_four_or_dvd_nine
end P2MW
end

-- merged from Theorems/Thm_CuspForm_eq_zero_of_level_dvd_four_or_dvd_nine.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] ModularCurve.instFiniteProjectiveLine ModularCurve.unimodularRowSetoid ModularCurve.PhiGen.instNeZeroPhiGenCosetA HeckeEis.instFiniteIndexHeckeUpper ModularCurve.CuspSpace.instNonempty ModularCurve.CuspSpace.instSubsingletonOfOne ModularCurve.CuspSpace.instFinite
attribute [-simp] ModularCurve.qExpand_coeff_mul ModularCurve.qExpandₐ_apply ModularCurve.jqN_one ModularCurve.qExpand_single ModularCurve.dedekindPsi_one ModularCurve.ModularPolynomialData.mk.sizeOf_spec ModularCurve.evalAtJ_X ModularCurve.ModularPolynomialData.mk.injEq ModularCurve.constantCoeff_jNum ModularCurve.constantCoeff_eisenstein4 ModularCurve.qExpand_C ModularCurve.coeff_jq_neg_one ModularCurve.constantCoeff_jNumQ ModularCurve.cuspCount_one ModularCurve.ProjectiveLine.map_mk ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularCurve.coeffEmb_coeff ModularCurve.coeffMap_coeff ModularCurve.coeffMap_id ModularCurve.coeffMap_single ModularCurve.Period.IsEquivariantPrimitive.periodHom_apply ModularCurve.Period.IsEquivariantPrimitive.period_one ModularCurve.Period.jConjMat_apply_zero_one ModularCurve.Period.jConjSL_coe ModularCurve.Period.jConjMat_apply_one_zero ModularCurve.Period.jConjMat_apply_one_one ModularCurve.Period.jConjGamma0_coe ModularCurve.Period.charInvolution_apply ModularCurve.Period.jConjMat_apply_zero_zero HeckeEis.heckeConjMat_apply_one_one
attribute [-simp] HeckeEis.coe_heckeConjSL HeckeEis.mem_heckeUpperSL HeckeEis.resHom_apply HeckeEis.heckeConjMat_apply_zero_one HeckeEis.coe_transferAux HeckeEis.coe_heckeConj HeckeEis.alphaMat_apply_one_one HeckeEis.heckeConjMat_apply_one_zero HeckeEis.alphaMat_apply_zero_one HeckeEis.pullbackHom_apply HeckeEis.alphaMat_apply_one_zero HeckeEis.alphaMat_apply_zero_zero HeckeEis.heckeConjMat_apply_zero_zero ModularCurve.CuspSpace.cuspDenomAux_infty ModularCurve.CuspSpace.cuspDenomAux_coe ModularCurve.CuspSpace.cuspDenom_mk_zero ModularCurve.CuspSpace.cuspDenom_mk_infty ModularCurve.mapGL_apply_coe ModularCurve.ratPoint_one_zero ModularCurve.ratPoint_zero_right ModularCurve.CuspSpace.fromCoset_mk ModularCurve.CuspSpace.cuspDenom_mk ModularCurve.ratPoint_zero_one

set_option autoImplicit false

theorem CuspForm.eq_zero_of_level_dvd_four_or_dvd_nine
    (N : ℕ) [NeZero N] (hN : N ∣ 4 ∨ N ∣ 9) (g : CuspForm (CongruenceSubgroup.Gamma0 N) 2) : g = 0 := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_eq_zero_of_level_dvd_four_or_dvd_nine.solution

end
