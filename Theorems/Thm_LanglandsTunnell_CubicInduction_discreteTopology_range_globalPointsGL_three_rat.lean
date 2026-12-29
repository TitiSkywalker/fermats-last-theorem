module
public import Definitions.Def_LanglandsTunnell_CubicInduction_Carrier
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_CubicInduction_discreteTopology_range_globalPointsGL_three_rat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped NumberField

theorem LanglandsTunnell.CubicInduction.discreteTopology_range_globalPointsGL_three_rat :
    DiscreteTopology (globalPointsGL 3 (𝓞 ℚ) ℚ).range := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_discreteTopology_range_globalPointsGL_three_rat.solution
