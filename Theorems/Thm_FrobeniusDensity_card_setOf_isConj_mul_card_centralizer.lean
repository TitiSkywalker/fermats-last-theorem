module
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.SetTheory.Cardinal.Finite
public import P2M.Util
public import P2M.Sol.S_FrobeniusDensity_card_setOf_isConj_mul_card_centralizer
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FrobeniusDensity.card_setOf_isConj_mul_card_centralizer {G : Type*} [Group G] (σ : G) :
    Nat.card {τ : G | IsConj σ τ} * Nat.card (Subgroup.centralizer ({σ} : Set G)) = Nat.card G := by p2m_exact_reverting @_root_.P2MW.S_FrobeniusDensity_card_setOf_isConj_mul_card_centralizer.solution
