module
public import Definitions.Def_ModularCurve_ComponentGroupHecke
public import Mathlib.Algebra.Exact
public import Mathlib.Data.ZMod.QuotientRing
public import Mathlib.Tactic.LinearCombination
public import P2M.Util
public import P2M.Sol.S_ModularCurve_heckeComponentAction_eq_nsmul_of_offDiagDivides
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
namespace ModularCurve
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem heckeComponentAction_eq_nsmul_of_offDiagDivides {e : ι → ℕ} {B : Matrix ι ι ℤ}
    {n : ℤ} (he : ∀ x, 0 < e x) (hrow : HeckeRowSums B n) (hsym : HeckeWeightSymm e B)
    (hdiv : HeckeOffDiagDivides e B) (x : componentGroup e) :
    heckeComponentAction e B hrow hsym x = n • x := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_heckeComponentAction_eq_nsmul_of_offDiagDivides.solution
end ModularCurve
