module
public import Definitions.Def_ModularCurve_PeriodMapBundled
public import P2M.Util
public import P2M.Sol.S_ModularCurve_periodMap_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups
theorem ModularCurve.periodMap_smul {N : ℕ} (c : ℂ) (f : CuspForm (CongruenceSubgroup.Gamma0 N) 2) :
    ModularCurve.periodMap N (c • f) = c • ModularCurve.periodMap N f := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_periodMap_smul.solution
