module
public import Definitions.Def_NumberTheory_DedekindSum
public import Mathlib.Data.Int.ModEq
public import P2M.Util
public import P2M.Sol.S_rademacher_phi_level_congruence
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.LinearCombination
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem rademacher_phi_level_congruence (ℓ c' : ℕ) (hℓ : 1 ≤ ℓ) (a d : ℤ) (h1 : Int.ModEq ((ℓ * c' : ℕ) : ℤ) (a * d) 1) : ∃ z : ℤ, 12 * (((a + d : ℤ) : ℚ) * (1 - (ℓ : ℚ)) / (12 * ((ℓ * c' : ℕ) : ℚ)) + dedekindSum d c' - dedekindSum d (ℓ * c')) = ((Nat.gcd (ℓ - 1) 12 : ℕ) : ℚ) * z := by p2m_exact_reverting @_root_.P2MW.S_rademacher_phi_level_congruence.solution
