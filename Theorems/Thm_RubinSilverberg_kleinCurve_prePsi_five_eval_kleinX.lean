module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import Mathlib.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Basic
public import P2M.Util
public import P2M.Sol.S_RubinSilverberg_kleinCurve_prePsi_five_eval_kleinX
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open RubinSilverberg
theorem RubinSilverberg.kleinCurve_prePsi_five_eval_kleinX {K : Type*} [Field K] [CharZero K] (u : K) : ((kleinCurve u).preΨ' 5).eval (kleinX u) = 0 := by p2m_exact_reverting @_root_.P2MW.S_RubinSilverberg_kleinCurve_prePsi_five_eval_kleinX.solution
