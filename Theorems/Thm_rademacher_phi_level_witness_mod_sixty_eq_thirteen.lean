module
public import Definitions.Def_NumberTheory_DedekindSum
public import P2M.Util
public import P2M.Sol.S_rademacher_phi_level_witness_mod_sixty_eq_thirteen
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Tactic.LinearCombination
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem rademacher_phi_level_witness_mod_sixty_eq_thirteen (i : ℕ) : 12 * ((((36 * i + 8 : ℕ) + 5 : ℤ) : ℚ) * (1 - ((60 * i + 13 : ℕ) : ℚ)) / (12 * ((60 * i + 13 : ℕ) : ℚ)) + dedekindSum 5 1 - dedekindSum 5 (60 * i + 13)) = ((Nat.gcd ((60 * i + 13) - 1) 12 : ℕ) : ℚ) * (-(4 * (i : ℤ) + 1)) ∧ Nat.Coprime (Int.natAbs (-(4 * (i : ℤ) + 1))) (((60 * i + 13) - 1) / Nat.gcd ((60 * i + 13) - 1) 12) := by p2m_exact_reverting @_root_.P2MW.S_rademacher_phi_level_witness_mod_sixty_eq_thirteen.solution
