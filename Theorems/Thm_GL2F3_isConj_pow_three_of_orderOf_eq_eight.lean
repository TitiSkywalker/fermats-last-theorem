module
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Conj
public import P2M.Util
public import P2M.Sol.S_GL2F3_isConj_pow_three_of_orderOf_eq_eight
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem GL2F3.isConj_pow_three_of_orderOf_eq_eight (g : GL (Fin 2) (ZMod 3))
    (hg : orderOf g = 8) : IsConj g (g ^ 3) := by p2m_exact_reverting @_root_.P2MW.S_GL2F3_isConj_pow_three_of_orderOf_eq_eight.solution
