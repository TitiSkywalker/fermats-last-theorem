module
public import Definitions.Def_AutomorphicForm_UnipotentQuotient
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_isClosed_adelicUnipotent
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField AutomorphicForm

theorem AutomorphicForm.isClosed_adelicUnipotent (K : Type) [Field K] [NumberField K] :
    IsClosed ((adelicUnipotent K : Subgroup (AdelicGL2 (𝓞 K) K)) : Set (AdelicGL2 (𝓞 K) K)) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_isClosed_adelicUnipotent.solution
