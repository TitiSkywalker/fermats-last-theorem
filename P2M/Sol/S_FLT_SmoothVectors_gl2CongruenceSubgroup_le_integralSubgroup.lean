module
public import Mathlib
public import Definitions.Def_RepTheory_GL2CongruenceSubgroup
public import Definitions.Def_LocalLanglands_LocalHeckeInstance
public import Definitions.Def_LocalLanglands_IntegralSubgroupOpen
public import Theorems.Thm_FLT_SmoothVectors_gl2CongruenceSubgroup_zero_eq_integralSubgroup
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_FLT_SmoothVectors_gl2CongruenceSubgroup_le_integralSubgroup

open FLT.SmoothVectors

theorem solution (p : ℕ) [Fact p.Prime] (n : ℕ) :
    gl2CongruenceSubgroup p n ≤ LocalGL2.integralSubgroup ℤ_[p] ℚ_[p] := by
  rw [← gl2CongruenceSubgroup_zero_eq_integralSubgroup p]
  exact gl2CongruenceSubgroup_antitone p (Nat.zero_le n)
