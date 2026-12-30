module
public import Definitions.Def_ModularCurve_ComponentGroup
public import Mathlib.Algebra.Exact
public import Mathlib.Data.ZMod.QuotientRing
public import P2M.Util
public import P2M.Sol.S_ModularCurve_componentGroup_subsingleton
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
namespace ModularCurve
variable {ι : Type*} [Fintype ι]
theorem componentGroup_subsingleton (hι : Fintype.card ι ≤ 1) (e : ι → ℕ) :
    Subsingleton (componentGroup e) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_componentGroup_subsingleton.solution
end ModularCurve
