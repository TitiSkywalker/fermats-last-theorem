module
public import Mathlib
public import Definitions.Def_HeckeEis_BinaryFormRep
public import P2M.Util
public import P2M.Sol.S_HeckeEis_mem_range_binaryFormRepSL_T_zpow_sub_one_of_prime_smul_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

theorem HeckeEis.mem_range_binaryFormRepSL_T_zpow_sub_one_of_prime_smul_mem (n : ℕ) {p : ℕ} (hp : p.Prime) (hn : n < p)
    {h : ℤ} (hph : ¬ (p : ℤ) ∣ h) (v : ↥(HeckeEis.BinaryForm ℤ n))
    (hv : (p : ℤ) • v ∈ LinearMap.range (HeckeEis.binaryFormRepSL ℤ n (ModularGroup.T ^ h) - 1)) :
    v ∈ LinearMap.range (HeckeEis.binaryFormRepSL ℤ n (ModularGroup.T ^ h) - 1) := by p2m_exact_reverting @_root_.P2MW.S_HeckeEis_mem_range_binaryFormRepSL_T_zpow_sub_one_of_prime_smul_mem.solution
