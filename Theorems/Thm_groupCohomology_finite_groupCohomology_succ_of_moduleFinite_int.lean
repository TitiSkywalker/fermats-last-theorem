module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import P2M.Util
public import P2M.Sol.S_groupCohomology_finite_groupCohomology_succ_of_moduleFinite_int
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] Rep.coe_tateδneg2_apply

set_option autoImplicit false
universe u
open CategoryTheory groupCohomology
theorem groupCohomology.finite_groupCohomology_succ_of_moduleFinite_int {G : Type} [Group G] [Finite G]
    (L : Rep ℤ G) [Module.Finite ℤ L] (n : ℕ) :
    Finite (groupCohomology L (n + 1)) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_finite_groupCohomology_succ_of_moduleFinite_int.solution
