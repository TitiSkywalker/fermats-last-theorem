module
public import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
public import Definitions.Def_NumberField_PrincipalLevel
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_isOpen_principalLevel
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField NumberField.AdelicLevel IsDedekindDomain AutomorphicForm

theorem AutomorphicForm.isOpen_principalLevel
    (F : Type) [Field F] [NumberField F] (N : Ideal (𝓞 F)) (hN : N ≠ ⊥) :
    IsOpen ((principalLevel (𝓞 F) F N : Subgroup (AdelicGL2 (𝓞 F) F)) : Set (AdelicGL2 (𝓞 F) F)) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_isOpen_principalLevel.solution
