module
public import Definitions.Def_ExtCitation_AdmissibleExtension_v2
public import P2M.Util
public import P2M.Sol.S_ExtCitation_extVanishingCts_three
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false
theorem ExtCitation.extVanishingCts_three : ExtCitation.ExtVanishingCts 3 := by p2m_exact_reverting @_root_.P2MW.S_ExtCitation_extVanishingCts_three.solution
