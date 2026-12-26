module
public import Definitions.Def_ModularCurve_UVCrossingModel
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_UVCrossingModel_U_mul_V

open ModularCurve ModularCurve.UVCrossingModel

theorem solution {W : Type*} [CommRing W] (π : W) :
    U π * V π = const π π :=
  by
  show Ideal.Quotient.mk _ _ * Ideal.Quotient.mk _ _ = Ideal.Quotient.mk _ _
  rw [← map_mul, Ideal.Quotient.mk_eq_mk_iff_sub_mem]
  exact Ideal.subset_span rfl
