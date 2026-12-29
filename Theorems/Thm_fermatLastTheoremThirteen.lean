module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_fermatLastTheoremThirteen
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem fermatLastTheoremThirteen : FermatLastTheoremFor 13 := by p2m_exact_reverting @_root_.P2MW.S_fermatLastTheoremThirteen.solution
