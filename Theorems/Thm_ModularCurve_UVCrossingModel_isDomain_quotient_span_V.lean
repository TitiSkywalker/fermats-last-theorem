module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingModel
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_isDomain_quotient_span_V
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve ModularCurve.UVCrossingModel
theorem ModularCurve.UVCrossingModel.isDomain_quotient_span_V {W : Type*} [CommRing W] (π : W) [IsDomain (W ⧸ Ideal.span {π})] : IsDomain (UVCrossingModel W π ⧸ Ideal.span {V π}) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_isDomain_quotient_span_V.solution
