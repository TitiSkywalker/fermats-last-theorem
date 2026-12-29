module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_ZMod_natCard_dvd_of_forall_pow_eq_one_units_prime_pow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ZMod.natCard_dvd_of_forall_pow_eq_one_units_prime_pow
    (p : ℕ) (hp : p.Prime) (q : ℕ) (hq : q ≠ 0)
    (H : Subgroup (ZMod (p ^ (padicValNat p q + 1)))ˣ) (hH : ∀ x ∈ H, x ^ q = 1) :
    Nat.card H ∣ q := by p2m_exact_reverting @_root_.P2MW.S_ZMod_natCard_dvd_of_forall_pow_eq_one_units_prime_pow.solution
