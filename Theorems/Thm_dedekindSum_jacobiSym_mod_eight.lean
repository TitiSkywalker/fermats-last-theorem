module
public import Definitions.Def_NumberTheory_DedekindSum
public import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
public import P2M.Util
public import P2M.Sol.S_dedekindSum_jacobiSym_mod_eight
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem dedekindSum_jacobiSym_mod_eight (h k : ℕ) (hk : Odd k) (hhk : Nat.Coprime h k) : ∃ t : ℤ, 12 * (k : ℚ) * dedekindSum h k = (k : ℚ) + 1 - 2 * ((jacobiSym h k : ℤ) : ℚ) + 8 * t := by p2m_exact_reverting @_root_.P2MW.S_dedekindSum_jacobiSym_mod_eight.solution
