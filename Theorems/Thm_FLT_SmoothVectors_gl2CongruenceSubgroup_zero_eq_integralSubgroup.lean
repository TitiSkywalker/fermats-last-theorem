module
public import Mathlib
public import Definitions.Def_RepTheory_GL2CongruenceSubgroup
public import Definitions.Def_LocalLanglands_LocalHeckeInstance
public import Definitions.Def_LocalLanglands_IntegralSubgroupOpen
public import P2M.Util
public import P2M.Sol.S_FLT_SmoothVectors_gl2CongruenceSubgroup_zero_eq_integralSubgroup
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open FLT.SmoothVectors
theorem FLT.SmoothVectors.gl2CongruenceSubgroup_zero_eq_integralSubgroup
    (p : ℕ) [Fact p.Prime] :
    gl2CongruenceSubgroup p 0 = LocalGL2.integralSubgroup ℤ_[p] ℚ_[p] := by p2m_exact_reverting @_root_.P2MW.S_FLT_SmoothVectors_gl2CongruenceSubgroup_zero_eq_integralSubgroup.solution
