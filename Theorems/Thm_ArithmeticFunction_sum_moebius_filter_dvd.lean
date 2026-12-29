module
public import Mathlib.NumberTheory.ArithmeticFunction.Moebius
public import P2M.Util
public import P2M.Sol.S_ArithmeticFunction_sum_moebius_filter_dvd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped ArithmeticFunction.Moebius
theorem ArithmeticFunction.sum_moebius_filter_dvd {n m : ℕ} (hn : n ≠ 0) (hm : m ∣ n) :
    ∑ f ∈ n.divisors, ArithmeticFunction.moebius (n / f) * (if m ∣ f then 1 else 0)
      = if m = n then 1 else 0 := by p2m_exact_reverting @_root_.P2MW.S_ArithmeticFunction_sum_moebius_filter_dvd.solution
