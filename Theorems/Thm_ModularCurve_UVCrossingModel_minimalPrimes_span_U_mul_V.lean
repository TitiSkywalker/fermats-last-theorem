module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingModel
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_minimalPrimes_span_U_mul_V
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve ModularCurve.UVCrossingModel
theorem ModularCurve.UVCrossingModel.minimalPrimes_span_U_mul_V {W : Type*} [CommRing W] (π : W) [IsDomain (W ⧸ Ideal.span {π})] : (Ideal.span {U π * V π}).minimalPrimes = {Ideal.span {U π}, Ideal.span {V π}} := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_minimalPrimes_span_U_mul_V.solution
