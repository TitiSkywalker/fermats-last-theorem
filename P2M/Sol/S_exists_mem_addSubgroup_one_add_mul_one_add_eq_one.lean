module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_exists_mem_addSubgroup_one_add_mul_one_add_eq_one

set_option autoImplicit false

set_option maxHeartbeats 1600000 in
theorem solution
    {L : Type*} [NormedField L] [CompleteSpace L]
    (M : AddSubgroup L) (hMclosed : IsClosed (M : Set L)) (hMmul : ∀ x y : L, x ∈ M → y ∈ M → x * y ∈ M)
    (hMnorm : ∀ x ∈ M, ‖x‖ < 1) {x : L} (hx : x ∈ M) :
    ∃ y ∈ M, (1 + x) * (1 + y) = 1 := by
  have hx1 : ‖-x‖ < 1 := by rw [norm_neg]; exact hMnorm x hx

  have hS : HasSum (fun n : ℕ => (-x) ^ n) (1 - -x)⁻¹ := hasSum_geometric_of_norm_lt_one hx1
  have hS' : HasSum (fun n : ℕ => (-x) ^ (n + 1)) ((1 - -x)⁻¹ - 1) := by
    have h := (hasSum_nat_add_iff' 1).2 hS
    simpa only [Finset.sum_range_one, pow_zero] using h

  have hpow : ∀ n : ℕ, (-x) ^ (n + 1) ∈ M := by
    intro n
    induction n with
    | zero => rw [zero_add, pow_one]; exact M.neg_mem hx
    | succ n ih => rw [pow_succ]; exact hMmul _ _ ih (M.neg_mem hx)

  have hyM : (1 - -x)⁻¹ - 1 ∈ M :=
    hMclosed.mem_of_tendsto hS'.tendsto_sum_nat
      (Filter.Eventually.of_forall fun N => M.sum_mem fun i _ => hpow i)
  have hne : (1 + x : L) ≠ 0 := by
    intro h
    have hx' : x = -1 := by linear_combination h
    have h1 := hMnorm x hx
    rw [hx', norm_neg, norm_one] at h1
    exact lt_irrefl _ h1
  refine ⟨(1 - -x)⁻¹ - 1, hyM, ?_⟩
  have e : (1 : L) + ((1 - -x)⁻¹ - 1) = (1 + x)⁻¹ := by ring
  rw [e, mul_inv_cancel₀ hne]

end S_exists_mem_addSubgroup_one_add_mul_one_add_eq_one
end P2MW
end

-- merged from Theorems/Thm_exists_mem_addSubgroup_one_add_mul_one_add_eq_one.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem exists_mem_addSubgroup_one_add_mul_one_add_eq_one
    {L : Type*} [NormedField L] [CompleteSpace L]
    (M : AddSubgroup L) (hMclosed : IsClosed (M : Set L)) (hMmul : ∀ x y : L, x ∈ M → y ∈ M → x * y ∈ M)
    (hMnorm : ∀ x ∈ M, ‖x‖ < 1) {x : L} (hx : x ∈ M) :
    ∃ y ∈ M, (1 + x) * (1 + y) = 1 := by p2m_exact_reverting @_root_.P2MW.S_exists_mem_addSubgroup_one_add_mul_one_add_eq_one.solution

end
