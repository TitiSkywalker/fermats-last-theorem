module
public import Definitions.Def_NumberField_AdelicHeight
public import P2M.Util
public import P2M.Sol.S_NumberField_AdelicHeight_continuous_adelicHeight
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open NumberField NumberField.AdelicHeight AutomorphicForm

theorem NumberField.AdelicHeight.continuous_adelicHeight
    (F : Type) [Field F] [NumberField F] : Continuous (adelicHeight F) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_AdelicHeight_continuous_adelicHeight.solution
