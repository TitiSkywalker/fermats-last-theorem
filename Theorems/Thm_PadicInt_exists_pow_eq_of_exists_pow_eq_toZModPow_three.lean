module
public import Mathlib.NumberTheory.Padics.Hensel
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.FieldTheory.Finite.Basic
public import P2M.Util
public import P2M.Sol.S_PadicInt_exists_pow_eq_of_exists_pow_eq_toZModPow_three
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Polynomial
theorem PadicInt.exists_pow_eq_of_exists_pow_eq_toZModPow_three {p : ℕ} [hp : Fact p.Prime] {u : ℤ_[p]} (hu : ‖u‖ = 1) (hres : ∃ c : ZMod (p ^ 3), c ^ p = PadicInt.toZModPow 3 u) :
    ∃ z : ℤ_[p], z ^ p = u := by p2m_exact_reverting @_root_.P2MW.S_PadicInt_exists_pow_eq_of_exists_pow_eq_toZModPow_three.solution
