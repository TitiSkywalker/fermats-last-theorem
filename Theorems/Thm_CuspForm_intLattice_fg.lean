module
public import Mathlib
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_CuspForm_IntegralStructure
public import P2M.Util
public import P2M.Sol.S_CuspForm_intLattice_fg
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.intLattice_fg (N : ℕ) [NeZero N] (k : ℤ) : (CuspForm.intLattice N k).FG := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_intLattice_fg.solution
