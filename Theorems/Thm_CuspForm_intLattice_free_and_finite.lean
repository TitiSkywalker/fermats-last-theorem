module
public import Mathlib
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_CuspForm_IntegralStructure
public import P2M.Util
public import P2M.Sol.S_CuspForm_intLattice_free_and_finite
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.intLattice_free_and_finite (N : ℕ) [NeZero N] (k : ℤ) :
    Module.Free ℤ (CuspForm.intLattice N k) ∧ Module.Finite ℤ (CuspForm.intLattice N k) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_intLattice_free_and_finite.solution
