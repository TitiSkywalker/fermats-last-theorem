module
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Theorems.Thm_ModularCurve_UVCrossingModel_isDomain_quotient_span_V
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_UVCrossingModel_isPrime_span_V

open ModularCurve ModularCurve.UVCrossingModel in
theorem solution {W : Type*} [CommRing W] (π : W) [IsDomain (W ⧸ Ideal.span {π})] :
    (Ideal.span {V π}).IsPrime :=
  by
  rw [← Ideal.Quotient.isDomain_iff_prime]
  exact ModularCurve.UVCrossingModel.isDomain_quotient_span_V π
