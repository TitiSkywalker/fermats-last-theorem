module
public import Mathlib
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_CuspForm_IntegralStructure
public import P2M.Util
public import P2M.Sol.S_CuspForm_mem_intLattice_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.mem_intLattice_iff {N : ℕ} {k : ℤ} (f : CuspForm (CongruenceSubgroup.Gamma0 N) k) : f ∈ CuspForm.intLattice N k ↔ ∀ n : ℕ, ∃ m : ℤ, ModularFormClass.qCoeff f n = (m : ℂ) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_mem_intLattice_iff.solution
