module
public import Mathlib
public import Definitions.Def_GroupCohomology_RelationModule
public import Definitions.Def_GroupCohomology_RepCokernel
public import Definitions.Def_GroupCohomology_RepImage
public import Definitions.Def_GroupCohomology_RelationHomDefect
public import P2M.Util
public import P2M.Sol.S_Rep_homSeqOne_shortExact
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory
theorem Rep.homSeqOne_shortExact {G : Type} [Group G] (B E : Rep ℤ G) : (Rep.homSeq₁ B E).ShortExact := by p2m_exact_reverting @_root_.P2MW.S_Rep_homSeqOne_shortExact.solution
