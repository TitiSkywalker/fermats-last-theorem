module
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Theorems.Thm_ModularCurve_UVCrossingModel_crossingSwap_U
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_UVCrossingModel_map_crossingSwap_span_U

open ModularCurve ModularCurve.UVCrossingModel in
theorem solution {W : Type*} [CommRing W] (π : W) :
    Ideal.map (crossingSwap π) (Ideal.span {U π}) = Ideal.span {V π} :=
  by
  rw [Ideal.map_span, Set.image_singleton, ModularCurve.UVCrossingModel.crossingSwap_U]
