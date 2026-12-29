module
public import Definitions.Def_ModularCurve_ComponentGroupKirchhoff
public import P2M.Sol.S_ModularCurve_natCard_componentGroup_eq_kirchhoffCount
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
namespace ModularCurve
open Module
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {e : ι → ℕ}
theorem natCard_componentGroup_eq_kirchhoffCount [Nonempty ι] (he : ∀ x, 0 < e x) :
    Nat.card (componentGroup e) = kirchhoffCount e := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_natCard_componentGroup_eq_kirchhoffCount.solution
end ModularCurve
