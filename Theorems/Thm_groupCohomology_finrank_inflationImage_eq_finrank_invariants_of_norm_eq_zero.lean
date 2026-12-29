module
public import Mathlib
public import Definitions.Def_GroupCohomology_LocallyConstantClasses
public import P2M.Util
public import P2M.Sol.S_groupCohomology_finrank_inflationImage_eq_finrank_invariants_of_norm_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory Module groupCohomology

universe u
theorem groupCohomology.finrank_inflationImage_eq_finrank_invariants_of_norm_eq_zero
    {k G : Type u} [Field k] [Group G] (M : Rep k G) [FiniteDimensional k M]
    (N : Subgroup G) [N.Normal] [Fintype (G ⧸ N)]
    {φ : G} (hφ : ∀ x : G ⧸ N, x ∈ Subgroup.zpowers (QuotientGroup.mk φ : G ⧸ N))
    (hN : (M.quotientToInvariants N).ρ.norm = 0) :
    Module.finrank k (groupCohomology.inflationImage M N) = Module.finrank k M.ρ.invariants := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_finrank_inflationImage_eq_finrank_invariants_of_norm_eq_zero.solution
