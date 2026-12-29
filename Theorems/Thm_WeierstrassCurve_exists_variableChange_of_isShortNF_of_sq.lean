module
public import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Ring
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_exists_variableChange_of_isShortNF_of_sq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

namespace WeierstrassCurve
variable {F : Type*} [Field F]
theorem exists_variableChange_of_isShortNF_of_sq (E E' : WeierstrassCurve F)
    [E.IsShortNF] [E'.IsShortNF]
    (ha₄ : E.a₄ ≠ 0) (ha₆ : E.a₆ ≠ 0) (ha₄' : E'.a₄ ≠ 0) (ha₆' : E'.a₆ ≠ 0)
    (hrel : E.a₄ ^ 3 * E'.a₆ ^ 2 = E'.a₄ ^ 3 * E.a₆ ^ 2)
    {s : F} (hs : s ^ 2 * (E'.a₆ * E.a₄) = E.a₆ * E'.a₄) :
    ∃ C : VariableChange F, C • E = E' := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_variableChange_of_isShortNF_of_sq.solution
end WeierstrassCurve
