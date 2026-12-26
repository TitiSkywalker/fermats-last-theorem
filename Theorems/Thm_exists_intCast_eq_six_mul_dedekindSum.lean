module
public import Definitions.Def_NumberTheory_DedekindSum
public import P2M.Util
public import P2M.Sol.S_exists_intCast_eq_six_mul_dedekindSum
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem exists_intCast_eq_six_mul_dedekindSum (h k : ℕ) (hk : 0 < k) : ∃ z : ℤ, (z : ℚ) = 6 * k * dedekindSum h k := by p2m_exact_reverting @_root_.P2MW.S_exists_intCast_eq_six_mul_dedekindSum.solution
