module
public import Mathlib
public import Definitions.Def_ModularCurve_PeriodHomPair
public import P2M.Util
public import P2M.Sol.S_ModularCurve_range_periodHomPair_le_parabolicHoms
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem ModularCurve.range_periodHomPair_le_parabolicHoms (N : ℕ) [NeZero N] :
    LinearMap.range (ModularCurve.periodHomPair N)
      ≤ ModularCurve.Period.parabolicHoms ℂ (CongruenceSubgroup.Gamma0 N) ℂ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_range_periodHomPair_le_parabolicHoms.solution
