module
public import Mathlib.Data.Complex.Basic
public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Bounds.Basic
public import Mathlib.Data.Fintype.Lattice
public import P2M.Util
public import P2M.Sol.S_Complex_exists_forall_not_countable_setOf_re_gt_mem_of_finite
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Complex.exists_forall_not_countable_setOf_re_gt_mem_of_finite
    {ι : Type} [Finite ι] (S : ι → Set ℂ)
    (h : ∀ σ' : ℝ, ¬ Set.Countable {s : ℂ | σ' < s.re ∧ ∃ i, s ∈ S i}) :
    ∃ i, ∀ σ' : ℝ, ¬ Set.Countable {s : ℂ | σ' < s.re ∧ s ∈ S i} := by p2m_exact_reverting @_root_.P2MW.S_Complex_exists_forall_not_countable_setOf_re_gt_mem_of_finite.solution
