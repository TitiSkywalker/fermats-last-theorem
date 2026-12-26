module
public import Definitions.Def_FLTPrelim_Modularity
public import Theorems.Thm_CongruenceSubgroup_one_mem_strictPeriods_Gamma0
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_qCoeff_zero

set_option autoImplicit false

theorem solution {N : ℕ} {k : ℤ} (f : CuspForm (CongruenceSubgroup.Gamma0 N) k) : ModularFormClass.qCoeff f 0 = 0 :=
  CuspFormClass.qExpansion_coeff_zero f one_pos (CongruenceSubgroup.one_mem_strictPeriods_Gamma0 N)
