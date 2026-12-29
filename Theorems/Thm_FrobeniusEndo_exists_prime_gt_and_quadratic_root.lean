module
public import Mathlib.Data.ZMod.Basic
public import P2M.Util
public import P2M.Sol.S_FrobeniusEndo_exists_prime_gt_and_quadratic_root
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FrobeniusEndo.exists_prime_gt_and_quadratic_root (a q : ℤ) (hq : 1 ≤ q) (N : ℕ) : ∃ r : ℕ, N < r ∧ r.Prime ∧ ∃ c : ZMod r, c ^ 2 - (a : ZMod r) * c + (q : ZMod r) = 0 := by p2m_exact_reverting @_root_.P2MW.S_FrobeniusEndo_exists_prime_gt_and_quadratic_root.solution
