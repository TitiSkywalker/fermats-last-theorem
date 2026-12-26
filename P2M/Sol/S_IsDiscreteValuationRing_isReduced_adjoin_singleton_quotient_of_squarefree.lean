module
public import Mathlib
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsDiscreteValuationRing_isReduced_adjoin_singleton_quotient_of_squarefree

open Polynomial IsLocalRing

