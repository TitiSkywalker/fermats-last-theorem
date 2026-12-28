module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_QuotientGroup_eq_one_of_pow_char_pow_eq_one_pi_units_quotient_constRange

set_option autoImplicit false

universe u

theorem solution
    (K : Type u) [Field K] (p : ℕ) [Fact p.Prime] [CharP K p] (n s : ℕ)
    (ξ : (Fin s → Kˣ) ⧸ (Pi.constMonoidHom (Fin s) Kˣ).range) (hξ : ξ ^ (p ^ n) = 1) : ξ = 1 := by
  induction ξ using QuotientGroup.induction_on with
  | H lam =>
    rw [← QuotientGroup.mk_pow, QuotientGroup.eq_one_iff] at hξ
    rw [QuotientGroup.eq_one_iff]
    obtain ⟨c, hc⟩ := hξ
    rcases Nat.eq_zero_or_pos s with hs | hs
    · subst hs
      exact ⟨1, funext fun i => i.elim0⟩
    · obtain ⟨i₀⟩ : Nonempty (Fin s) := ⟨⟨0, hs⟩⟩
      refine ⟨lam i₀, funext fun i => ?_⟩

      have hi : (lam i) ^ (p ^ n) = c := by
        have := congrFun hc i; exact this.symm
      have hi₀ : (lam i₀) ^ (p ^ n) = c := by
        have := congrFun hc i₀; exact this.symm
      change lam i₀ = lam i
      apply Units.ext
      apply (iterateFrobenius_inj K p n)
      rw [iterateFrobenius_def, iterateFrobenius_def, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, hi, hi₀]

end S_QuotientGroup_eq_one_of_pow_char_pow_eq_one_pi_units_quotient_constRange
end P2MW
end

-- merged from Theorems/Thm_QuotientGroup_eq_one_of_pow_char_pow_eq_one_pi_units_quotient_constRange.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

theorem QuotientGroup.eq_one_of_pow_char_pow_eq_one_pi_units_quotient_constRange
    (K : Type u) [Field K] (p : ℕ) [Fact p.Prime] [CharP K p] (n s : ℕ)
    (ξ : (Fin s → Kˣ) ⧸ (Pi.constMonoidHom (Fin s) Kˣ).range) (hξ : ξ ^ (p ^ n) = 1) : ξ = 1 := by p2m_exact_reverting @_root_.P2MW.S_QuotientGroup_eq_one_of_pow_char_pow_eq_one_pi_units_quotient_constRange.solution

end
