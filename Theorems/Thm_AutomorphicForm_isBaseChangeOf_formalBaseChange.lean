module
public import Mathlib
public import Definitions.Def_AutomorphicForm_HeckeEigensystem
public import Definitions.Def_AutomorphicForm_FormalBaseChange
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_isBaseChangeOf_formalBaseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open IsDedekindDomain NumberField AutomorphicForm
