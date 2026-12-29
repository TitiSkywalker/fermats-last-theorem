module
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_FLTPrelim_FreyPackage
public import P2M.Util
public import P2M.Sol.S_FreyCurve_freyCurveInt_apOfModel_three
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve FreyPackage
namespace FreyCurve
theorem freyCurveInt_apOfModel_three (P : FreyPackage)
    (hgood : (FreyPackage.freyCurveInt P).IsGoodPrimeFor 3) :
    (FreyPackage.freyCurveInt P).apOfModel 3 = 0 := by p2m_exact_reverting @_root_.P2MW.S_FreyCurve_freyCurveInt_apOfModel_three.solution
end FreyCurve
