module
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.FiniteCyclic
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.Data.ZMod.Basic
public import P2M.Util
public import P2M.Sol.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

open CategoryTheory Module
theorem groupCohomology.finrank_H1_eq_finrank_invariants_of_norm_eq_zero
    {k G : Type u} [Field k] [Group G] (A : Rep k G) [Fintype G] [FiniteDimensional k A]
    {g : G} (hg : ∀ x, x ∈ Subgroup.zpowers g) (hN : A.ρ.norm = 0) :
    finrank k (groupCohomology.H1 A) = finrank k A.ρ.invariants := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero.solution
