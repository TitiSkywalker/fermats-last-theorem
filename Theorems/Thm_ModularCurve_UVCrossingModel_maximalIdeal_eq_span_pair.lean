module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingModel
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_maximalIdeal_eq_span_pair
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve ModularCurve.UVCrossingModel
theorem ModularCurve.UVCrossingModel.maximalIdeal_eq_span_pair {W : Type*} [CommRing W] [IsLocalRing W] {π : W} (hW : IsLocalRing.maximalIdeal W = Ideal.span {π}) [IsLocalRing (UVCrossingModel W π)] : IsLocalRing.maximalIdeal (UVCrossingModel W π) = Ideal.span {U π, V π} := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_maximalIdeal_eq_span_pair.solution
