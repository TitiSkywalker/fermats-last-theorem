module
public import Mathlib
public import Definitions.Def_AutomorphicForm_HeckeEigensystem
public import Definitions.Def_AutomorphicForm_FormalBaseChange
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_isBaseChangeOf_formalBaseChange

open IsDedekindDomain NumberField AutomorphicForm

