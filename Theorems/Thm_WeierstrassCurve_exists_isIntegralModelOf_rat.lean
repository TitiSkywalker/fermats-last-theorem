module
public import Mathlib
public import Definitions.Def_FLTPrelim_Modularity
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_exists_isIntegralModelOf_rat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.exists_isIntegralModelOf_rat (E : WeierstrassCurve ℚ) :
    ∃ W : WeierstrassCurve ℤ, W.IsIntegralModelOf E := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_isIntegralModelOf_rat.solution
