module
public import Mathlib
public import Definitions.Def_ModularCurve_KatzLevelPUniversal
public import Theorems.Thm_ModularCurve_LevelP_TorsionPointRing_free_and_finrank_eq
public import Theorems.Thm_ModularCurve_LevelP_BasisRing_exists_ringHom_basisData_map_eq
public import Theorems.Thm_ModularCurve_exists_isLevelPStructure_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_LevelP_BasisRing_flat
attribute [-instance] instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly
attribute [-simp] WeierstrassCurve.Affine.Point.netCol_one WeierstrassCurve.Affine.Point.xOrZero_zero WeierstrassCurve.Affine.Point.netPairing_zero_right WeierstrassCurve.Affine.Point.netW20_some WeierstrassCurve.Affine.Point.netCol_zero WeierstrassCurve.Affine.Point.netPairing_zero_left WeierstrassCurve.Affine.Point.xOrZero_some WeierstrassCurve.Affine.Point.netW20_zero TateCurve.cauchyMulInt_zero TateCurve.cauchyMulInt3_zero TateCurve.tent_one TateCurve.Gz_zero TateCurve.cauchyMulInt_one TateCurve.tent_zero TateCurve.Fz_zero TateCurve.xCoeffFull_succ TateCurve.a₆Coeff_zero TateCurve.a₄Coeff_succ TateCurve.a₄Coeff_zero TateCurve.cauchyMul_zero TateCurve.a₆Coeff_succ TateCurve.yCoeffFull_succ TateCurve.xCoeffFull_zero TateCurve.yCoeffFull_zero TateCurve.yfun_zero TateCurve.xfun_zero TateCurve.yTerm_zero TateCurve.xTerm_zero TateCurve.curve_a₂ TateCurve.b_one TateCurve.curve_a₁ TateCurve.term_zero TateCurve.curve_a₆ TateCurve.curve_a₄ TateCurve.curve_a₃ FLT.DivisorConvolution.sigma_zero_right FLT.DivisorConvolution.sigma_one_right FLT.DivisorConvolution.sigmaConv_one FLT.DivisorConvolution.sigmaConv_zero compl₂EDSAux_neg_two
attribute [-simp] compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two

set_option autoImplicit false

universe u v w

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "LevelP.BasisRing exists_isLevelPStructure_of_isAlgClosed"
p2m_open "ModularCurve"

open WeierstrassCurve

namespace LevelP
p2m_export "ModularCurve.LevelP" "TorsionPointRing TorsionPointRing.ofBase torsionPtCurve TwoPointRing indepDenom BasisRing BasisRing.algebraMap_eq TorsionPointRing.free_and_finrank_eq BasisRing.exists_ringHom_basisData_map_eq"
p2m_open "ModularCurve.LevelP"

variable {B : Type u} [CommRing B] (W : WeierstrassCurve B) {p : ℕ}

namespace TorsionPointRing p2m_export "ModularCurve.LevelP.TorsionPointRing" "ofBase algebraMap_eq free_and_finrank_eq" end TorsionPointRing
namespace TorsionPointRing
p2m_open_scoped "ModularCurve.LevelP.TorsionPointRing" in
private theorem _root_.ModularCurve.LevelP.TorsionPointRing.flat (hp : Odd p) (hp1 : p ≠ 1) (hpu : IsUnit (p : B)) :
    Module.Flat B (TorsionPointRing W p) := by
  rcases subsingleton_or_nontrivial B with hB | hB
  · haveI : Module.Free B (TorsionPointRing W p) := Module.Free.of_subsingleton' B _
    infer_instance
  · haveI := (TorsionPointRing.free_and_finrank_eq W hp hp1 hpu).1
    infer_instance

end TorsionPointRing
p2m_export "ModularCurve.LevelP" "TorsionPointRing.flat"
theorem isUnit_natCast_torsionPointRing (hpu : IsUnit (p : B)) :
    IsUnit (p : TorsionPointRing W p) := hpu.map (TorsionPointRing.ofBase W p)

namespace TwoPointRing p2m_export "ModularCurve.LevelP.TwoPointRing" "ofBase algebraMap_eq" end TwoPointRing
namespace TwoPointRing
p2m_open_scoped "ModularCurve.LevelP.TwoPointRing" in
variable (p) in
private theorem _root_.ModularCurve.LevelP.TwoPointRing.flat (hp : Odd p) (hp1 : p ≠ 1) (hpu : IsUnit (p : B)) :
    Module.Flat B (TwoPointRing W p) := by
  haveI := TorsionPointRing.flat W hp hp1 hpu
  haveI : Module.Flat (TorsionPointRing W p) (TwoPointRing W p) :=
    TorsionPointRing.flat (torsionPtCurve W p) hp hp1 (isUnit_natCast_torsionPointRing W hpu)
  exact Module.Flat.trans B (TorsionPointRing W p) (TwoPointRing W p)

end TwoPointRing
p2m_export "ModularCurve.LevelP" "TwoPointRing.flat"
namespace BasisRing p2m_export "ModularCurve.LevelP.BasisRing" "ofBase algebraMap_eq exists_ringHom_basisData_map_eq" end BasisRing
p2m_open_scoped "ModularCurve.LevelP.BasisRing" in
variable (p) in

theorem BasisRing.flat' (hp : Odd p) (hp1 : p ≠ 1) (hpu : IsUnit (p : B)) :
    Module.Flat B (BasisRing W p) := by
  haveI := TwoPointRing.flat W p hp hp1 hpu
  haveI : Module.Flat (TwoPointRing W p) (BasisRing W p) :=
    IsLocalization.flat (BasisRing W p) (Submonoid.powers (indepDenom W p))
  exact Module.Flat.trans B (TwoPointRing W p) (BasisRing W p)

end LevelP

end ModularCurve

end

theorem solution
    {B : Type u} [CommRing B] (W : WeierstrassCurve B) (p : ℕ) (hp : Odd p) (hp1 : p ≠ 1)
    (hpu : IsUnit (p : B)) : Module.Flat B (ModularCurve.LevelP.BasisRing W p) :=
  ModularCurve.LevelP.BasisRing.flat' W p hp hp1 hpu
