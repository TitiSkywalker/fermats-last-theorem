module

public import Mathlib.NumberTheory.ModularForms.Basic
public import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_eq_zero_of_odd_gamma0

set_option autoImplicit false

theorem solution (N : ℕ) (k : ℤ) (hk : Odd k)
    (f : CuspForm (CongruenceSubgroup.Gamma0 N) k) : f = 0 := by
  have hΓ : (-1 : GL (Fin 2) ℝ) ∈ (CongruenceSubgroup.Gamma0 N : Subgroup (GL (Fin 2) ℝ)) := by
    refine ⟨-1, ?_, ?_⟩
    · simp
    · ext i j
      simp
  ext z
  have hf := SlashInvariantForm.slash_action_eqn'' f hΓ z
  rw [UpperHalfPlane.neg_smul, one_smul, UpperHalfPlane.denom_neg, UpperHalfPlane.denom_one,
    Odd.neg_one_zpow hk] at hf
  have h2 : (2 : ℂ) * f z = 0 := by linear_combination hf
  rw [CuspForm.zero_apply]
  exact (mul_eq_zero.mp h2).resolve_left two_ne_zero

end S_CuspForm_eq_zero_of_odd_gamma0
end P2MW
end

-- merged from Theorems/Thm_CuspForm_eq_zero_of_odd_gamma0.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem CuspForm.eq_zero_of_odd_gamma0 (N : ℕ) (k : ℤ) (hk : Odd k)
    (f : CuspForm (CongruenceSubgroup.Gamma0 N) k) : f = 0 := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_eq_zero_of_odd_gamma0.solution

end
