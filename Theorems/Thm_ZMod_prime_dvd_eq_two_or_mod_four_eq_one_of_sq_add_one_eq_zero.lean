module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_ZMod_prime_dvd_eq_two_or_mod_four_eq_one_of_sq_add_one_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ZMod.prime_dvd_eq_two_or_mod_four_eq_one_of_sq_add_one_eq_zero
    {M : ℕ} (x : ZMod M) (hx : x ^ 2 + 1 = 0)
    {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓM : ℓ ∣ M) :
    ℓ = 2 ∨ ℓ % 4 = 1 := by p2m_exact_reverting @_root_.P2MW.S_ZMod_prime_dvd_eq_two_or_mod_four_eq_one_of_sq_add_one_eq_zero.solution
