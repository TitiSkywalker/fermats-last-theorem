module
public import Definitions.Def_CuspForm_HeckeAlgebra
public import Definitions.Def_CuspForm_IntegralStructure
public import P2M.Sol.S_CuspForm_linearIndependent_of_mem_intLattice
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.linearIndependent_of_mem_intLattice {N : ℕ} [NeZero N] {k : ℤ} (n : ℕ) (f : Fin n → CuspForm (CongruenceSubgroup.Gamma0 N) k) (hf : ∀ i, f i ∈ CuspForm.intLattice N k) (h : LinearIndependent ℤ f) : LinearIndependent ℂ f := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_linearIndependent_of_mem_intLattice.solution
