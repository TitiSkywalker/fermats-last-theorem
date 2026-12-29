module
public import Mathlib
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_ModularForm_HeckeOperator
public import Definitions.Def_CuspForm_IntegralStructure
public import P2M.Util
public import P2M.Sol.S_CuspForm_mem_intLattice_of_coe_eq_heckeT
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.mem_intLattice_of_coe_eq_heckeT {N : ℕ} {k : ℤ} (hk : 1 ≤ k) {p : ℕ} (hp : p ≠ 0) {f g : CuspForm (CongruenceSubgroup.Gamma0 N) k} (hg : ⇑g = ModularForm.heckeT k p ⇑f) (hf : f ∈ CuspForm.intLattice N k) : g ∈ CuspForm.intLattice N k := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_mem_intLattice_of_coe_eq_heckeT.solution
