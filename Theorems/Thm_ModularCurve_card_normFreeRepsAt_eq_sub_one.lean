module
public import Mathlib
public import Definitions.Def_ModularCurve_X1HeckeModule
public import Definitions.Def_ModularCurve_X1PrimitiveSpecializationAtP
public import P2M.Sol.S_ModularCurve_card_normFreeRepsAt_eq_sub_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve ModularCurve

theorem ModularCurve.card_normFreeRepsAt_eq_sub_one
    (M p : ℕ) [NeZero M] [Fact p.Prime] (hpM : p ∣ M) (hp2 : ¬ p ^ 2 ∣ M) :
    (normFreeRepsAt M p).card = p - 1 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_card_normFreeRepsAt_eq_sub_one.solution
