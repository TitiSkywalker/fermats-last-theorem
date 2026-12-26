module
public import Mathlib.NumberTheory.ArithmeticFunction.Moebius
public import Mathlib.Data.Nat.Totient
public import P2M.Util
public import P2M.Sol.S_FrobeniusDensity_sum_moebius_mul_eq_totient
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FrobeniusDensity.sum_moebius_mul_eq_totient (n : ℕ) (hn : 0 < n) :
    ∑ f ∈ n.divisors, (ArithmeticFunction.moebius (n / f)) * (f : ℤ) = (Nat.totient n : ℤ) := by p2m_exact_reverting @_root_.P2MW.S_FrobeniusDensity_sum_moebius_mul_eq_totient.solution
