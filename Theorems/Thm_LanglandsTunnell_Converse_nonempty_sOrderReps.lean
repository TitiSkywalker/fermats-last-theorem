module
public import Definitions.Def_LanglandsTunnell_JLData
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_Converse_nonempty_sOrderReps
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open IsDedekindDomain NumberField

theorem LanglandsTunnell.Converse.nonempty_sOrderReps (K : Type) [Field K] [NumberField K]
    (S : Finset (HeightOneSpectrum (𝓞 K))) : Nonempty (SOrderReps K S) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_Converse_nonempty_sOrderReps.solution
