module

public import Mathlib.RingTheory.Valuation.ValuationSubring
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import P2M.Sol.S_ValuationSubring_valuation_intCast_eq_pow_padicValInt
public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_valuation_intCast_eq_pow_pow_of_dvd

set_option autoImplicit false

theorem solution {K : Type*} [Field K]
    (A : ValuationSubring K) {q : ℕ} (hq : q.Prime) (hA : A.valuation (q : K) < 1)
    {z : ℤ} (hz : z ≠ 0) {ℓ : ℕ} (hℓ : ℓ ∣ padicValInt q z) :
    A.valuation (z : K) = (A.valuation (q : K) ^ (padicValInt q z / ℓ)) ^ ℓ := by
  rw [ValuationSubring.valuation_intCast_eq_pow_padicValInt A hq hA hz, ← pow_mul,
    Nat.div_mul_cancel hℓ]

end S_ValuationSubring_valuation_intCast_eq_pow_pow_of_dvd
end P2MW
end

-- merged from Theorems/Thm_ValuationSubring_valuation_intCast_eq_pow_pow_of_dvd.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.valuation_intCast_eq_pow_pow_of_dvd {K : Type*} [Field K]
    (A : ValuationSubring K) {q : ℕ} (hq : q.Prime) (hA : A.valuation (q : K) < 1)
    {z : ℤ} (hz : z ≠ 0) {ℓ : ℕ} (hℓ : ℓ ∣ padicValInt q z) :
    A.valuation (z : K) = (A.valuation (q : K) ^ (padicValInt q z / ℓ)) ^ ℓ := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_valuation_intCast_eq_pow_pow_of_dvd.solution

end
