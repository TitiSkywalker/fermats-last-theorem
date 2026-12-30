module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IntermediateField_adjoin_rootsOfUnity_padic_mono

set_option autoImplicit false
set_option maxHeartbeats 1600000
open IntermediateField

theorem solution (q : ℕ) [Fact q.Prime]
    (K : IntermediateField ℚ_[q] (PadicAlgCl q)) {N N' : ℕ} (h : N ∣ N') :
    IntermediateField.adjoin K {ζ : PadicAlgCl q | ζ ^ (q ^ N - 1) = 1} ≤
      IntermediateField.adjoin K {ζ : PadicAlgCl q | ζ ^ (q ^ N' - 1) = 1} := by
  apply IntermediateField.adjoin.mono
  intro ζ hζ
  obtain ⟨k, rfl⟩ := h
  obtain ⟨c, hc⟩ : q ^ N - 1 ∣ q ^ (N * k) - 1 := by
    rw [pow_mul]
    exact Nat.sub_one_dvd_pow_sub_one (q ^ N) k
  change ζ ^ (q ^ (N * k) - 1) = 1
  rw [hc, pow_mul, show ζ ^ (q ^ N - 1) = 1 from hζ, one_pow]

end S_IntermediateField_adjoin_rootsOfUnity_padic_mono
end P2MW
end

-- merged from Theorems/Thm_IntermediateField_adjoin_rootsOfUnity_padic_mono.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open IntermediateField
theorem IntermediateField.adjoin_rootsOfUnity_padic_mono (q : ℕ) [Fact q.Prime]
    (K : IntermediateField ℚ_[q] (PadicAlgCl q)) {N N' : ℕ} (h : N ∣ N') :
    IntermediateField.adjoin K {ζ : PadicAlgCl q | ζ ^ (q ^ N - 1) = 1} ≤
      IntermediateField.adjoin K {ζ : PadicAlgCl q | ζ ^ (q ^ N' - 1) = 1} := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_adjoin_rootsOfUnity_padic_mono.solution

end
