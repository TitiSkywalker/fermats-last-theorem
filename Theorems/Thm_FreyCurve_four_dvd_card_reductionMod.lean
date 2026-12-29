module
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_FLTPrelim_FreyPackage
public import P2M.Util
public import P2M.Sol.S_FreyCurve_four_dvd_card_reductionMod
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve
namespace FreyCurve
theorem four_dvd_card_reductionMod (P : FreyPackage) {q : ℕ} [Fact q.Prime] (hq2 : q ≠ 2)
    (hgood : (FreyPackage.freyCurveInt P).IsGoodPrimeFor q) :
    4 ∣ ((FreyPackage.freyCurveInt P).reductionMod q).card := by p2m_exact_reverting @_root_.P2MW.S_FreyCurve_four_dvd_card_reductionMod.solution
end FreyCurve
