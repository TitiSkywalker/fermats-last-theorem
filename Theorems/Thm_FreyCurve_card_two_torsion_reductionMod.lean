module
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_FLTPrelim_FreyPackage
public import Mathlib.Algebra.Module.Torsion.Basic
public import P2M.Util
public import P2M.Sol.S_FreyCurve_card_two_torsion_reductionMod
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve
namespace FreyCurve
theorem card_two_torsion_reductionMod (P : FreyPackage) {q : ℕ} [Fact q.Prime] (hq2 : q ≠ 2)
    (hgood : (FreyPackage.freyCurveInt P).IsGoodPrimeFor q) :
    Nat.card (Submodule.torsionBy ℤ ((FreyPackage.freyCurveInt P).reductionMod q).toAffine.Point 2) = 4 := by p2m_exact_reverting @_root_.P2MW.S_FreyCurve_card_two_torsion_reductionMod.solution
end FreyCurve
