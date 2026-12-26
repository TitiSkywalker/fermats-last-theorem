module
public import Definitions.Def_AutomorphicForm_AdelicLsXi
public import Definitions.Def_NumberField_TateGlobalZeta
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_ideleNorm_det_globalPoints
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped NumberField

theorem AutomorphicForm.ideleNorm_det_globalPoints
    {F : Type} [Field F] [NumberField F] (γ : Matrix.GeneralLinearGroup (Fin 2) F) :
    NumberField.TateGlobal.ideleNorm F
        (Matrix.GeneralLinearGroup.det (AutomorphicForm.globalPoints (𝓞 F) F γ)) = 1 := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_ideleNorm_det_globalPoints.solution
