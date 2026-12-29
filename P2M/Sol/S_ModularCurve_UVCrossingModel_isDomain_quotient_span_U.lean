module
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Theorems.Thm_ModularCurve_UVCrossingModel_exists_ringEquiv_quotient_span_U_powerSeries
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_UVCrossingModel_isDomain_quotient_span_U

open ModularCurve ModularCurve.UVCrossingModel in
theorem solution {W : Type*} [CommRing W] (π : W) [IsDomain (W ⧸ Ideal.span {π})] :
    IsDomain (UVCrossingModel W π ⧸ Ideal.span {U π}) :=
  by
  obtain ⟨e, -, -, -⟩ := ModularCurve.UVCrossingModel.exists_ringEquiv_quotient_span_U_powerSeries π
  exact MulEquiv.isDomain (PowerSeries (W ⧸ Ideal.span {π})) e.toMulEquiv
