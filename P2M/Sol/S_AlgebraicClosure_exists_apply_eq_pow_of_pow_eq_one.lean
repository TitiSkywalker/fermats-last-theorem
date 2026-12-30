module

public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.NumberTheory.Cyclotomic.CyclotomicCharacter
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicClosure_exists_apply_eq_pow_of_pow_eq_one

theorem solution (n : ℕ) (hn : n ≠ 0)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    ∃ a : ℕ, ∀ μ : AlgebraicClosure ℚ, μ ^ n = 1 → σ μ = μ ^ a := by
  haveI : NeZero n := ⟨hn⟩
  refine ⟨(modularCyclotomicCharacter.toFun n
    (σ : AlgebraicClosure ℚ ≃+* AlgebraicClosure ℚ)).val, fun μ hμ => ?_⟩
  have hμ0 : μ ≠ 0 := by
    rintro rfl
    rw [zero_pow hn] at hμ
    exact zero_ne_one hμ
  have hmem : Units.mk0 μ hμ0 ∈ rootsOfUnity n (AlgebraicClosure ℚ) := by
    rw [mem_rootsOfUnity']
    exact hμ
  have h := modularCyclotomicCharacter.toFun_spec'
    (σ : AlgebraicClosure ℚ ≃+* AlgebraicClosure ℚ) hmem
  exact h

end S_AlgebraicClosure_exists_apply_eq_pow_of_pow_eq_one
end P2MW
end

-- merged from Theorems/Thm_AlgebraicClosure_exists_apply_eq_pow_of_pow_eq_one.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgebraicClosure.exists_apply_eq_pow_of_pow_eq_one (n : ℕ) (hn : n ≠ 0)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    ∃ a : ℕ, ∀ μ : AlgebraicClosure ℚ, μ ^ n = 1 → σ μ = μ ^ a := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicClosure_exists_apply_eq_pow_of_pow_eq_one.solution

end
