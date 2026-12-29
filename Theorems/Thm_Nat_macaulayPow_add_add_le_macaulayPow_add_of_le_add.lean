module
public import Mathlib
public import Definitions.Def_Nat_MacaulayPow
public import P2M.Util
public import P2M.Sol.S_Nat_macaulayPow_add_add_le_macaulayPow_add_of_le_add
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem Nat.macaulayPow_add_add_le_macaulayPow_add_of_le_add
    (d x y u v : ℕ) (hd : 1 ≤ d) (hx : x ≤ u + v)
    (hu : Nat.macaulayPow d u + y ≤ Nat.macaulayPow d y)
    (hv : Nat.macaulayPow (d + 1) v + x ≤ Nat.macaulayPow (d + 1) x) :
    Nat.macaulayPow (d + 1) x + (x + y) ≤ Nat.macaulayPow (d + 1) (x + y) := by p2m_exact_reverting @_root_.P2MW.S_Nat_macaulayPow_add_add_le_macaulayPow_add_of_le_add.solution
