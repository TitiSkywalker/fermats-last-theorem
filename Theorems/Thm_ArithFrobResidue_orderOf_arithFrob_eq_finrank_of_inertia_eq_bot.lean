module
public import Mathlib.RingTheory.Frobenius
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.NumberTheory.RamificationInertia.Galois
public import P2M.Util
public import P2M.Sol.S_ArithFrobResidue_orderOf_arithFrob_eq_finrank_of_inertia_eq_bot
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped Pointwise
attribute [local instance] Ideal.Quotient.field
