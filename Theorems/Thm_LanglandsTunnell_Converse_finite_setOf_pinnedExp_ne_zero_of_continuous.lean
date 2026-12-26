module
public import Definitions.Def_LanglandsTunnell_ConverseData
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_Converse_finite_setOf_pinnedExp_ne_zero_of_continuous
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField IsDedekindDomain

theorem LanglandsTunnell.Converse.finite_setOf_pinnedExp_ne_zero_of_continuous
    (K : Type) [Field K] [NumberField K]
    (μ : (AdeleRing (𝓞 K) K)ˣ →* ℂˣ) (hμ : Continuous μ) :
    {v : HeightOneSpectrum (𝓞 K) | pinnedExp K μ v ≠ 0}.Finite := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_Converse_finite_setOf_pinnedExp_ne_zero_of_continuous.solution
