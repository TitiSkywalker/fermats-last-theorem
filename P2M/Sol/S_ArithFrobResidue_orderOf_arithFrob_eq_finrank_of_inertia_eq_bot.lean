module
public import Definitions.Def_ArithFrobResidue
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ArithFrobResidue_orderOf_arithFrob_eq_finrank_of_inertia_eq_bot
open scoped Pointwise
attribute [local instance] Ideal.Quotient.field
