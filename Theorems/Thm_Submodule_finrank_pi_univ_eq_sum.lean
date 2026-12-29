module
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Data.ZMod.Units
public import Mathlib.GroupTheory.OrderOfElement
public import P2M.Util
public import P2M.Sol.S_Submodule_finrank_pi_univ_eq_sum
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Module
theorem Submodule.finrank_pi_univ_eq_sum
    {k : Type*} [Field k] {ι : Type*} [Fintype ι] {Φ : ι → Type*}
    [∀ v, AddCommGroup (Φ v)] [∀ v, Module k (Φ v)]
    (L : ∀ v, Submodule k (Φ v)) [∀ v, FiniteDimensional k (L v)] :
    finrank k (Submodule.pi Set.univ L) = ∑ v, finrank k (L v) := by p2m_exact_reverting @_root_.P2MW.S_Submodule_finrank_pi_univ_eq_sum.solution
