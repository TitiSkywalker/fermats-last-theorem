module
public import Definitions.Def_WeierstrassCurve_PeuRamifiee
public import P2M.Util
public import P2M.Sol.S_FreyCurve_isPeuRamifieeAt_odd_of_integralForm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open FreyPackage
namespace FreyCurve
theorem isPeuRamifieeAt_odd_of_integralForm (P : FreyPackage) {q : ℕ} [Fact q.Prime]
    (hq2 : q ≠ 2) : P.freyCurve.IsPeuRamifieeAt P.p q := by p2m_exact_reverting @_root_.P2MW.S_FreyCurve_isPeuRamifieeAt_odd_of_integralForm.solution
end FreyCurve
