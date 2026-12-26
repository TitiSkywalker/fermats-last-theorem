module
public import Mathlib
public import Definitions.Def_ModularCurve_SupersingularNodePlaces
public import Definitions.Def_ModularCurve_CoeffSemilinearAut
public import P2M.Sol.S_ModularCurve_arithFrobC_smul_mem_ssPlaces_univ
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.arithFrobC_smul_mem_ssPlaces_univ (q N : ℕ) [NeZero N] (K : Type*) [Field K]
    [DecidableEq K] [Fact q.Prime] [CharP K q] [PerfectField K] :
    ∀ w ∈ ModularCurve.ssPlaces q N K,
      ModularCurve.arithFrobC q K N • w ∈ ModularCurve.ssPlaces q N K := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_arithFrobC_smul_mem_ssPlaces_univ.solution
