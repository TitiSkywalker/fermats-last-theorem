module
public import Mathlib
public import Definitions.Def_GroupCohomology_CochainCup
public import Definitions.Def_GroupCohomology_IsGradedCupProduct
public import P2M.Util
public import P2M.Sol.S_groupCohomology_exists_isGradedCupProduct
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory MonoidalCategory groupCohomology
theorem groupCohomology.exists_isGradedCupProduct {k G : Type u} [CommRing k] [Group G] (A B : Rep.{u} k G) :
    ∃ cup : groupCohomology.GradedCupFamily A B, groupCohomology.IsGradedCupProduct A B cup := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_exists_isGradedCupProduct.solution
