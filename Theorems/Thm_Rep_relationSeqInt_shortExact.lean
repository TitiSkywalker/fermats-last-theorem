module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import Definitions.Def_GroupCohomology_CochainCup
public import Definitions.Def_GroupCohomology_IsGradedCupProduct
public import Definitions.Def_GroupCohomology_IsTateCupProduct
public import Definitions.Def_GroupCohomology_RelationModule
public import P2M.Util
public import P2M.Sol.S_Rep_relationSeqInt_shortExact
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory Rep MonoidalCategory
theorem Rep.relationSeqInt_shortExact {G : Type} [Group G] (B : Rep ℤ G) :
    (Rep.relationSeqInt B).ShortExact := by p2m_exact_reverting @_root_.P2MW.S_Rep_relationSeqInt_shortExact.solution
