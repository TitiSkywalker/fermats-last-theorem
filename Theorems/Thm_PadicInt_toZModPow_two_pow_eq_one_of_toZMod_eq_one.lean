module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_PadicInt_toZModPow_two_pow_eq_one_of_toZMod_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem PadicInt.toZModPow_two_pow_eq_one_of_toZMod_eq_one {p : ℕ} [hp : Fact p.Prime]
    {z : ℤ_[p]} (hz : PadicInt.toZMod z = 1) :
    PadicInt.toZModPow 2 (z ^ p) = 1 := by p2m_exact_reverting @_root_.P2MW.S_PadicInt_toZModPow_two_pow_eq_one_of_toZMod_eq_one.solution
