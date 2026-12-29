module
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Data.ZMod.Basic
public import P2M.Util
public import P2M.Sol.S_Ihara_prime_dvd_card_SL2_ZMod_two_pow_mul_three_pow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups
theorem Ihara.prime_dvd_card_SL2_ZMod_two_pow_mul_three_pow (a b : ℕ) {ℓ : ℕ} (hℓ : ℓ.Prime)
    (hdvd : ℓ ∣ Nat.card (SL(2, ZMod (2 ^ a * 3 ^ b)))) : ℓ = 2 ∨ ℓ = 3 := by p2m_exact_reverting @_root_.P2MW.S_Ihara_prime_dvd_card_SL2_ZMod_two_pow_mul_three_pow.solution
