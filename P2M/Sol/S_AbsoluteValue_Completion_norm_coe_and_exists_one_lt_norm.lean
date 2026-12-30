module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AbsoluteValue_Completion_norm_coe_and_exists_one_lt_norm

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000

theorem solution
    {K : Type*} [Field K] (v : AbsoluteValue K ℝ) :
    (∀ x : K, ‖(x : v.Completion)‖ = v x) ∧ (v.IsNontrivial → ∃ x : v.Completion, 1 < ‖x‖) := by
  have h : ∀ x : K, ‖(x : v.Completion)‖ = v x := fun x => by
    rw [UniformSpace.Completion.norm_coe, WithAbs.norm_eq_apply_ofAbs]
  refine ⟨h, fun hnt => ?_⟩
  obtain ⟨x, hx⟩ := hnt.exists_abv_gt_one
  exact ⟨x, by rwa [h]⟩

end S_AbsoluteValue_Completion_norm_coe_and_exists_one_lt_norm
end P2MW
end

-- merged from Theorems/Thm_AbsoluteValue_Completion_norm_coe_and_exists_one_lt_norm.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem AbsoluteValue.Completion.norm_coe_and_exists_one_lt_norm
    {K : Type*} [Field K] (v : AbsoluteValue K ℝ) :
    (∀ x : K, ‖(x : v.Completion)‖ = v x) ∧ (v.IsNontrivial → ∃ x : v.Completion, 1 < ‖x‖) := by p2m_exact_reverting @_root_.P2MW.S_AbsoluteValue_Completion_norm_coe_and_exists_one_lt_norm.solution

end
