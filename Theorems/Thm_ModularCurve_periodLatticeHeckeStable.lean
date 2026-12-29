module
public import Mathlib
public import Definitions.Def_ModularCurve_PeriodLattice
public import P2M.Sol.S_ModularCurve_periodLatticeHeckeStable
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.periodLatticeHeckeStable (N : ℕ) [NeZero N] :
    ModularCurve.PeriodLatticeHeckeStable N := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_periodLatticeHeckeStable.solution
