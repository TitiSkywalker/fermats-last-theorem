module
public import Definitions.Def_AutomorphicForm_RationalCentreUnipotentQuotient
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_isClosed_rationalCentreUnipotent
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField AutomorphicForm

theorem AutomorphicForm.isClosed_rationalCentreUnipotent (K : Type) [Field K] [NumberField K] :
    IsClosed (rationalCentreUnipotent K : Set (AdelicGL2 (𝓞 K) K)) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_isClosed_rationalCentreUnipotent.solution
