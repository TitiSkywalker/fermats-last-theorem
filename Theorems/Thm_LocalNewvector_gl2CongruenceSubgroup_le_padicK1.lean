module
public import Definitions.Def_LocalNewvector_ConductorDatum
public import P2M.Util
public import P2M.Sol.S_LocalNewvector_gl2CongruenceSubgroup_le_padicK1
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem LocalNewvector.gl2CongruenceSubgroup_le_padicK1 (p : ℕ) [Fact p.Prime] (n : ℕ) :
    FLT.SmoothVectors.gl2CongruenceSubgroup p n ≤ LocalNewvector.padicK1 p n := by p2m_exact_reverting @_root_.P2MW.S_LocalNewvector_gl2CongruenceSubgroup_le_padicK1.solution
