module

public import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
public import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
public import P2M.Util
public import Mathlib.NumberTheory.ModularForms.Basic

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_eq_zero_of_gamma0_one_weight_two

set_option autoImplicit false

open scoped MatrixGroups
open CongruenceSubgroup

theorem Gamma0_one_eq_top : Gamma0 1 = ⊤ := by
  ext A
  simp only [Subgroup.mem_top, iff_true]
  exact Subsingleton.elim _ _

theorem Gamma0_one_coe_eq_SL : (↑(Gamma0 1) : Subgroup (GL (Fin 2) ℝ)) = 𝒮ℒ := by
  rw [Gamma0_one_eq_top]
  simp [MonoidHom.range_eq_map]

theorem cuspForm_eq_zero_of_eq_SL {Γ : Subgroup (GL (Fin 2) ℝ)} (hΓ : Γ = 𝒮ℒ) {k : ℤ} (hk : k < 12)
    (f : CuspForm Γ k) : f = 0 := by
  subst hΓ
  exact rank_zero_iff_forall_zero.mp (CuspForm.rank_eq_zero_of_weight_lt_twelve hk) f

theorem solution (f : CuspForm (CongruenceSubgroup.Gamma0 1) 2) : f = 0 :=
  cuspForm_eq_zero_of_eq_SL Gamma0_one_coe_eq_SL (by norm_num) f

end S_CuspForm_eq_zero_of_gamma0_one_weight_two
end P2MW
end

-- merged from Theorems/Thm_CuspForm_eq_zero_of_gamma0_one_weight_two.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.eq_zero_of_gamma0_one_weight_two (f : CuspForm (CongruenceSubgroup.Gamma0 1) 2) : f = 0 := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_eq_zero_of_gamma0_one_weight_two.solution

end
