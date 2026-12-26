module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateTwist
public import P2M.Util
public import P2M.Sol.S_groupCohomology_finrank_range_res_eq_finrank_range_evalAtGen
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory Module groupCohomology

universe u
theorem groupCohomology.finrank_range_res_eq_finrank_range_evalAtGen {k G : Type u} [Field k] [Group G] (A : Rep k G) [Finite G] [FiniteDimensional k A]
    (S : Subgroup G) [S.Normal] (t : G) (ht : t ∈ S) (htS : S ≤ Subgroup.zpowers t) :
    finrank k (LinearMap.range (ModuleCat.Hom.hom (H1InfRes A S).g)) =
      finrank k (LinearMap.range (groupCohomology.evalAtGen A t)) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_finrank_range_res_eq_finrank_range_evalAtGen.solution
