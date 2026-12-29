module
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_FLTPrelim_FreyPackage
public import P2M.Util
public import P2M.Sol.S_FreyPackage_two_dvd_freyCurveInt_delta
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve
theorem FreyPackage.two_dvd_freyCurveInt_delta (P : FreyPackage) :
    (2 : ℤ) ∣ (FreyPackage.freyCurveInt P).Δ := by p2m_exact_reverting @_root_.P2MW.S_FreyPackage_two_dvd_freyCurveInt_delta.solution
