module
public import Definitions.Def_ModularCurve_PeriodMap
public import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
public import Mathlib.RingTheory.Finiteness.Defs
public import P2M.Util
public import P2M.Sol.S_LevelRaising_moduleFinite_parabolicHoms_int
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem LevelRaising.moduleFinite_parabolicHoms_int (M : ℕ) [NeZero M] :
    Module.Finite ℤ (ModularCurve.Period.parabolicHoms ℤ (CongruenceSubgroup.Gamma0 M) ℤ) := by p2m_exact_reverting @_root_.P2MW.S_LevelRaising_moduleFinite_parabolicHoms_int.solution
