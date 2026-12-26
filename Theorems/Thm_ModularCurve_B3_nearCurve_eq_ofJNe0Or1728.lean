module
public import Definitions.Def_ModularCurve_SpecialisationVocab
public import P2M.Util
public import P2M.Sol.S_ModularCurve_B3_nearCurve_eq_ofJNe0Or1728
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve.TatePoint
theorem ModularCurve.B3.nearCurve_eq_ofJNe0Or1728 (j₀ : Qbar) :
    nearCurve j₀ = WeierstrassCurve.ofJNe0Or1728 (jNear j₀) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_B3_nearCurve_eq_ofJNe0Or1728.solution
