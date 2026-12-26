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
public import P2M.Sol.S_Rep_moduleFinite_relationCarrier
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory Rep MonoidalCategory
theorem Rep.moduleFinite_relationCarrier {G : Type} [Group G] [Fintype G] (B : Rep ℤ G) [Fintype B] :
    Module.Finite ℤ (Rep.relationCarrier B) := by p2m_exact_reverting @_root_.P2MW.S_Rep_moduleFinite_relationCarrier.solution
