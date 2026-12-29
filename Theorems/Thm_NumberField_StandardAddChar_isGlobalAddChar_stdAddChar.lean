module
public import Definitions.Def_NumberField_AdelicTraceFin
public import P2M.Util
public import P2M.Sol.S_NumberField_StandardAddChar_isGlobalAddChar_stdAddChar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open NumberField NumberField.StandardAddChar AutomorphicForm
theorem NumberField.StandardAddChar.isGlobalAddChar_stdAddChar
    (F : Type) [Field F] [NumberField F] :
    IsGlobalAddChar F (stdAddChar F) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_StandardAddChar_isGlobalAddChar_stdAddChar.solution
