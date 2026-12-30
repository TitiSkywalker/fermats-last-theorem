module
public import Mathlib.GroupTheory.Sylow
public import Definitions.Def_SchurMultiplierTrivial
public import P2M.Util
public import P2M.Sol.S_Ihara_hasTrivialSchurMultiplier_of_sylow
public import Mathlib
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Ihara.hasTrivialSchurMultiplier_of_sylow
    {G : Type*} [Group G] [Finite G]
    (h : ∀ (p : ℕ) [Fact p.Prime] (P : Sylow p G),
      Ihara.HasTrivialSchurMultiplier ↥(P : Subgroup G)) :
    Ihara.HasTrivialSchurMultiplier G := by p2m_exact_reverting @_root_.P2MW.S_Ihara_hasTrivialSchurMultiplier_of_sylow.solution
