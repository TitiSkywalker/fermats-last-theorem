module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import Definitions.Def_GroupCohomology_CochainCup
public import Definitions.Def_GroupCohomology_IsGradedCupProduct
public import Definitions.Def_GroupCohomology_IsTateCupProduct
public import P2M.Util
public import P2M.Sol.S_Rep_exists_isTateCupProduct
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] Rep.coe_dimShiftDownObjMap_apply

set_option autoImplicit false
universe u
open CategoryTheory Rep MonoidalCategory
theorem Rep.exists_isTateCupProduct {k G : Type u} [CommRing k] [Group G] [Fintype G] :
    ∃ cup : Rep.TateCupFamily k G, Rep.IsTateCupProduct cup := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_isTateCupProduct.solution
