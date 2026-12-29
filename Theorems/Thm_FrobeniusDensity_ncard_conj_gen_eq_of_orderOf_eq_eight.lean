module
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.Data.Set.Card
public import P2M.Util
public import P2M.Sol.S_FrobeniusDensity_ncard_conj_gen_eq_of_orderOf_eq_eight
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped Classical in

theorem FrobeniusDensity.ncard_conj_gen_eq_of_orderOf_eq_eight {G : Type*} [Group G] [Finite G]
    (σ τ : G) (h8 : orderOf σ = 8) (h3 : IsConj σ (σ ^ 3)) :
    {g : G | ∃ k : ℕ, k.Coprime (orderOf σ) ∧ g * σ ^ k * g⁻¹ = τ}.ncard
      = 2 * Nat.card (Subgroup.centralizer ({σ} : Set G)) *
          ((if IsConj σ τ then 1 else 0) + (if IsConj (σ ^ 5) τ then 1 else 0)) := by p2m_exact_reverting @_root_.P2MW.S_FrobeniusDensity_ncard_conj_gen_eq_of_orderOf_eq_eight.solution
