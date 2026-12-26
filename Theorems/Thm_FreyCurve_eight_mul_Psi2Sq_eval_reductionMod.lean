module
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_FLTPrelim_FreyPackage
public import Mathlib.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Degree
public import P2M.Util
public import P2M.Sol.S_FreyCurve_eight_mul_Psi2Sq_eval_reductionMod
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

namespace FreyCurve
open WeierstrassCurve
theorem eight_mul_Psi2Sq_eval_reductionMod (P : FreyPackage) {q : ℕ} [Fact q.Prime]
    (x : ZMod q) :
    8 * (((FreyPackage.freyCurveInt P).reductionMod q).Ψ₂Sq.eval x) =
      2 * x * (4 * x - ((P.a : ZMod q)) ^ P.p) * (4 * x + ((P.b : ZMod q)) ^ P.p) := by p2m_exact_reverting @_root_.P2MW.S_FreyCurve_eight_mul_Psi2Sq_eval_reductionMod.solution
end FreyCurve
