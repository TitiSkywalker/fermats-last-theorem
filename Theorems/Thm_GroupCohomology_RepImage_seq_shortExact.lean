module
public import Mathlib
public import Definitions.Def_GroupCohomology_RelationModule
public import Definitions.Def_GroupCohomology_RepCokernel
public import Definitions.Def_GroupCohomology_RepImage
public import Definitions.Def_GroupCohomology_RelationHomDefect
public import P2M.Util
public import P2M.Sol.S_GroupCohomology_RepImage_seq_shortExact
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory
theorem GroupCohomology.RepImage.seq_shortExact {k G : Type} [CommRing k] [Group G] {X Y : Rep k G} (f : X ⟶ Y) :
    (GroupCohomology.RepImage.seq f).ShortExact := by p2m_exact_reverting @_root_.P2MW.S_GroupCohomology_RepImage_seq_shortExact.solution
