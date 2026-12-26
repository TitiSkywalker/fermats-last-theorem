module
public import Mathlib
public import Definitions.Def_TateCurve_TorsionParametrization
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_TateCurve_tateTorsionPoint_map

open scoped NNReal WeierstrassCurve.Affine
open WeierstrassCurve

namespace TateCurve
p2m_export "TateCurve" "tateParam_ne_zero tateParam_offLattice zeta_pow_mod tateTorsionPoint tateTorsionPoint_spec map_pointX_tateParam map_pointY_tateParam nonsingular_point pointX pointY curve"
p2m_open "TateCurve"

private lemma ps_congr {K : Type*} [Field K] [DecidableEq K]
    {W : WeierstrassCurve K} {x x' y y' : K}
    (hx : x = x') (hy : y = y')
    (h : W.toAffine.Nonsingular x y) (h' : W.toAffine.Nonsingular x' y') :
    (Affine.Point.some x y h : W.toAffine.Point) = Affine.Point.some x' y' h' := by
  subst hx; subst hy; rfl

end TateCurve

p2m_open "TateCurve P2MW.S_TateCurve_tateTorsionPoint_map.TateCurve"

