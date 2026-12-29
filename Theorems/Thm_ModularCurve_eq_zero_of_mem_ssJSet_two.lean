module
public import Mathlib
public import Definitions.Def_ModularCurve_SupersingularModuli
public import P2M.Util
public import P2M.Sol.S_ModularCurve_eq_zero_of_mem_ssJSet_two
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open ModularCurve
theorem ModularCurve.eq_zero_of_mem_ssJSet_two
    {k : Type*} [Field k] [CharP k 2] [DecidableEq k]
    (a : k) (ha : a ∈ ssJSet 2 k) (ha2 : a ^ (2 ^ 2) = a) : a = 0 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_eq_zero_of_mem_ssJSet_two.solution
