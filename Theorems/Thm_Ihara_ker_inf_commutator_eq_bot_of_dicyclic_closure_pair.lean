module
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Algebra.Group.Conj
public import Mathlib.GroupTheory.Commutator.Basic
public import P2M.Util
public import P2M.Sol.S_Ihara_ker_inf_commutator_eq_bot_of_dicyclic_closure_pair
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Subgroup in
theorem Ihara.ker_inf_commutator_eq_bot_of_dicyclic_closure_pair {G : Type*} [Group G] {a b : G}
    {t : ℕ} (hconj : b * a * b⁻¹ = a⁻¹) (hsq : b ^ 2 = a ^ t) (hord : orderOf a = 2 * t)
    {E : Type*} [Group E] (π : E →* closure ({a, b} : Set G)) (hπ : Function.Surjective π)
    (hcen : π.ker ≤ center E) : π.ker ⊓ commutator E = ⊥ := by p2m_exact_reverting @_root_.P2MW.S_Ihara_ker_inf_commutator_eq_bot_of_dicyclic_closure_pair.solution
