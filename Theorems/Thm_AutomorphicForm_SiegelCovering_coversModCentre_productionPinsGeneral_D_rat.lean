module
public import Definitions.Def_AutomorphicForm_ProductionPinsGeneral
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_SiegelCovering_coversModCentre_productionPinsGeneral_D_rat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem AutomorphicForm.SiegelCovering.coversModCentre_productionPinsGeneral_D_rat :
    CoversModCentre ℚ (productionPinsGeneral ℚ).D := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_SiegelCovering_coversModCentre_productionPinsGeneral_D_rat.solution
