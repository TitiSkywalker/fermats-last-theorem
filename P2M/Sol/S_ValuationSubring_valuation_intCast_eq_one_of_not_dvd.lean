module

public import Mathlib.RingTheory.Valuation.ValuationSubring
public import Mathlib.Data.Nat.Prime.Basic
public import P2M.Sol.S_ValuationSubring_valuation_natCast_eq_one_of_not_dvd
public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_valuation_intCast_eq_one_of_not_dvd

set_option autoImplicit false

theorem solution {K : Type*} [Field K]
    (A : ValuationSubring K) {q : ℕ} (hq : q.Prime) (hA : A.valuation (q : K) < 1)
    {a : ℤ} (hqa : ¬ (q : ℤ) ∣ a) : A.valuation (a : K) = 1 := by
  have hn : ¬ q ∣ a.natAbs := fun h => hqa (Int.natCast_dvd.mpr h)
  have h1 := ValuationSubring.valuation_natCast_eq_one_of_not_dvd A hq hA hn
  rcases Int.natAbs_eq a with h | h
  · rw [h, Int.cast_natCast]; exact h1
  · rw [h, Int.cast_neg, Int.cast_natCast, Valuation.map_neg]; exact h1

end S_ValuationSubring_valuation_intCast_eq_one_of_not_dvd
end P2MW
end

-- merged from Theorems/Thm_ValuationSubring_valuation_intCast_eq_one_of_not_dvd.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.valuation_intCast_eq_one_of_not_dvd {K : Type*} [Field K]
    (A : ValuationSubring K) {q : ℕ} (hq : q.Prime) (hA : A.valuation (q : K) < 1)
    {a : ℤ} (hqa : ¬ (q : ℤ) ∣ a) : A.valuation (a : K) = 1 := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_valuation_intCast_eq_one_of_not_dvd.solution

end
