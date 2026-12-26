module
public import Definitions.Def_NumberTheory_DedekindSum
public import P2M.Util
public import P2M.Sol.S_dedekindSum_natCast_sub_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem dedekindSum_natCast_sub_one (k : ℕ) : dedekindSum ((k : ℤ) - 1) k = -dedekindSum 1 k := by p2m_exact_reverting @_root_.P2MW.S_dedekindSum_natCast_sub_one.solution
