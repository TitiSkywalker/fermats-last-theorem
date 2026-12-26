module
public import Definitions.Def_ModularCurve_FullLevelSemistableCovering
public import Definitions.Def_ModularCurve_SupersingularNodePlaces
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import Definitions.Def_ModularCurve_FullLevelSemistableCoveringGuards
public import Definitions.Def_ModularCurve_PlaceWidthChar
public import Definitions.Def_ModularCurve_PhiGen
public import Definitions.Def_ModularCurve_FullLevelSemistableCoveringNaturality
public import Definitions.Def_AlgebraicCurve_ResidueDiscs
public import Theorems.Thm_ModularCurve_FullLevel_levelAutBar_mul
public import Theorems.Thm_ModularCurve_FullLevel_comap_levelAutBar_eq_of_redQ_smul_lineInfty_eq_of_eq_three
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd
attribute [-instance] ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt ModularCurve.instFiniteProjectiveLine ModularCurve.unimodularRowSetoid CuspForm.instModuleZModIntTwoCuspForms CuspForm.instAddCommGroupIntTwoCuspForms ModularCurve.instAlgebraIntermediateFieldLaurent ModularCurve.instIsScalarTowerKaehlerIntermediateFieldLaurent ModularCurve.instIsScalarTowerIntermediateFieldLaurent ModularCurve.instModuleKaehlerIntermediateFieldLaurent CuspForm.instModuleTwoCuspForms CuspForm.instIsScalarTowerTwoCuspForms CuspForm.instAddCommGroupTwoCuspForms CuspForm.instIsScalarTowerSelfTwoCuspForms CuspForm.instModuleQuotientTwoCuspForms CuspForm.GammaH_finiteIndex
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.qExpandAlgHomC_apply ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul ModularCurve.coe_cuspidalDivisor₀ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ ModularCurve.ProjectiveLine.map_mk ModularCurve.coe_heckeBetaModLHOf ModularCurve.pairDiagModL_apply ModularCurve.coe_heckeAlphaModLH ModularCurve.pairUpModL_apply ModularCurve.coeff_qDecimate ModularCurve.coe_qExpFrobeniusModL ModularCurve.coe_qExpFrobeniusDegZeroPullbackModL ModularCurve.coe_qExpFrobeniusDegZeroPushforwardModL ModularCurve.coe_frobeniusModL ModularCurve.coe_frobeniusDegZeroPullbackModL ModularCurve.coe_frobeniusDegZeroPushforwardModL ModularCurve.qEulerFun_coeff ModularCurve.diffQExp_D
attribute [-simp] ModularCurve.qEulerOn_apply ModularCurve.qEuler_coeff ModularCurve.coe_heckeBetaBarRingHom ModularCurve.coe_heckeBetaBar ModularCurve.coe_heckeAlphaBar AlgebraicCurve.Place.differentialCoeff_zero AlgebraicCurve.Place.differentialCoeff_dCoord AlgebraicCurve.gluedPolarDifferentials.coe_fst_apply AlgebraicCurve.gluedPolarDifferentials.coe_snd_apply CuspForm.heckeGenH_T CuspForm.coe_twoCuspEnd_apply CuspForm.twoCuspEndMod_reduce CuspForm.heckeGenH_U CuspForm.heckeGenH_dia ModularForm.AtkinLehnerDatum.mk.injEq ModularForm.AtkinLehnerDatum.alGL_coe ModularForm.AtkinLehnerDatum.mk.sizeOf_spec ModularForm.AtkinLehnerDatum.sqUnitSL_coe ModularForm.AtkinLehnerDatum.det_sqUnit ModularForm.AtkinLehnerDatum.det_mat ModularCurve.baseAut_x1ArithFrobC_apply ModularCurve.coe_qExpCoeffRingAut_apply ModularCurve.qExpCoeffSemilinearAutHom_apply ModularCurve.baseAut_x1x0ArithFrobC_apply ModularCurve.baseAut_qExpArithFrobC_apply ModularCurve.baseAut_qExpCoeffSemilinearAut ModularCurve.toRingAut_qExpCoeffSemilinearAut ModularForm.coe_atkinLehnerLin_apply CuspForm.coe_atkinLehnerLin_apply CohCarrier.frickeH1L_apply CohCarrier.frickeMat_apply_10 CohCarrier.frickeEquiv_symm_apply CohCarrier.frickeMat_apply_01 CohCarrier.coe_frickeHom CohCarrier.frickeMat_apply_00 CohCarrier.frickeMat_apply_11 CohCarrier.frickeEquiv_apply CohCarrier.frickeH1_apply

section Inlined_w1_W1c_tube_penw2

set_option autoImplicit false

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "xHFunctionFieldC modularFunctionFieldBar qExpand jq jq_mem jqN_mem modularFunctionField_le_full coeffMap coeffEmb coeffEmb_mem_laurentBaseChange instDecidableEqResidueFieldSemistable instAlgebraResidueFieldModularFunctionFieldCSemistable modularFunctionFieldC ssPlaces jGeomGen jNGeomGen FullLevel.levelAutBar_mul"
namespace FullLevel
p2m_export "ModularCurve.FullLevel" "lineInfty SemistableCovering levelH fieldBar Idx IsLevelAutBar levelAutBar redQ SemistableCovering.NaturalityClauses SemistableCovering.InducesOnChart SemistableCovering.LevelPinClauses levelAutBar_mul comap_levelAutBar_eq_of_redQ_smul_lineInfty_eq_of_eq_three"
namespace W1c
namespace Plumbing
p2m_open "ModularCurve.FullLevel ModularCurve"

def jBar (M' : ℕ) [NeZero M'] : ↥(modularFunctionFieldBar M') :=
  ⟨coeffEmb (AlgebraicClosure ℚ) jq,
    coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩

def jNBar (M' : ℕ) [NeZero M'] : ↥(modularFunctionFieldBar M') :=
  ⟨coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ M' jq),
    coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jqN_mem M'))⟩

@[scoped simp] theorem coe_jBar (M' : ℕ) [NeZero M'] :
    ((jBar M' : ↥(modularFunctionFieldBar M')) : LaurentSeries (AlgebraicClosure ℚ)) = coeffEmb (AlgebraicClosure ℚ) jq := rfl

@[scoped simp] theorem coe_jNBar (M' : ℕ) [NeZero M'] :
    ((jNBar M' : ↥(modularFunctionFieldBar M')) : LaurentSeries (AlgebraicClosure ℚ)) =
      coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ M' jq) := rfl

namespace Idx

private def _root_.ModularCurve.FullLevel.W1c.Plumbing.Idx.unit {q : ℕ} [Fact q.Prime] (ζ : Idx q) : (AlgebraicClosure ℚ)ˣ :=
  (ζ.isPrimitiveRoot.isUnit (Fact.out : q.Prime).ne_zero).unit

end Idx
p2m_export "ModularCurve.FullLevel.W1c.Plumbing" "Idx.unit"
@[scoped simp] theorem Idx.coe_unit {q : ℕ} [Fact q.Prime] (ζ : Idx q) : (Idx.unit ζ : AlgebraicClosure ℚ) = ζ.val := rfl

p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx"
end ModularCurve.FullLevel.W1c.Plumbing
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end Inlined_w1_W1c_tube_penw2
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

section Inlined_w1_pen_LevelPin_pen

set_option autoImplicit false

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "xHFunctionFieldC modularFunctionFieldBar qExpand jq jq_mem jqN_mem modularFunctionField_le_full coeffMap coeffEmb coeffEmb_mem_laurentBaseChange instDecidableEqResidueFieldSemistable instAlgebraResidueFieldModularFunctionFieldCSemistable modularFunctionFieldC ssPlaces jGeomGen jNGeomGen FullLevel.levelAutBar_mul"
namespace FullLevel
p2m_export "ModularCurve.FullLevel" "lineInfty SemistableCovering levelH fieldBar Idx IsLevelAutBar levelAutBar redQ SemistableCovering.NaturalityClauses SemistableCovering.InducesOnChart SemistableCovering.LevelPinClauses levelAutBar_mul comap_levelAutBar_eq_of_redQ_smul_lineInfty_eq_of_eq_three"
namespace W1c
namespace Pen
p2m_open "ModularCurve.FullLevel ModularCurve"

end ModularCurve.FullLevel.W1c.Pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end Inlined_w1_pen_LevelPin_pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

section Inlined_w1_W1c_spec

set_option autoImplicit false

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "xHFunctionFieldC modularFunctionFieldBar qExpand jq jq_mem jqN_mem modularFunctionField_le_full coeffMap coeffEmb coeffEmb_mem_laurentBaseChange instDecidableEqResidueFieldSemistable instAlgebraResidueFieldModularFunctionFieldCSemistable modularFunctionFieldC ssPlaces jGeomGen jNGeomGen FullLevel.levelAutBar_mul"
namespace FullLevel
p2m_export "ModularCurve.FullLevel" "lineInfty SemistableCovering levelH fieldBar Idx IsLevelAutBar levelAutBar redQ SemistableCovering.NaturalityClauses SemistableCovering.InducesOnChart SemistableCovering.LevelPinClauses levelAutBar_mul comap_levelAutBar_eq_of_redQ_smul_lineInfty_eq_of_eq_three"
namespace W1c
p2m_open "ModularCurve.FullLevel ModularCurve"

section Spec

variable (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M'] (A : ValuationSubring (AlgebraicClosure ℚ))

set_option synthInstance.maxHeartbeats 1600000 in

def LevelAuts : Subgroup ((fieldBar q M') ≃ₐ[(AlgebraicClosure ℚ)] (fieldBar q M')) :=
  Subgroup.closure {τ | ∃ (ζ : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' ∧ τ = levelAutBar q M' ζ γ}

set_option synthInstance.maxHeartbeats 1600000 in
theorem levelAutBar_mem_levelAuts (ζ : Idx q) {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 M') :
    levelAutBar q M' ζ γ ∈ LevelAuts q M' :=
  Subgroup.subset_closure ⟨ζ, γ, hγ, rfl⟩

end Spec
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

@[reducible] private def _root_.AlgebraicCurve.ComponentChart.toRegularProlongation
    {L : Type*} [Field L] {A : ValuationSubring L} {F : Type*} [Field F] [Algebra L F]
    {Fbar : Type*} [Field Fbar] [Algebra (ResidueField A) Fbar]
    (C : ComponentChart A F Fbar) : RegularProlongation A F Fbar where
  integers := C.integers
  residue := C.residue
  algebraMap_mem_iff := C.algebraMap_mem_iff
  residue_surjective := C.residue_surjective
  ker_residue := C.ker_residue
  residue_algebraMap := C.residue_algebraMap
  exists_smul_mem := C.exists_smul_mem

p2m_alias "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.AlgebraicCurve.ComponentChart.toRegularProlongation" "AlgebraicCurve.ComponentChart.toRegularProlongation"
end ModularCurve.FullLevel.W1c
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end Inlined_w1_W1c_spec
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

section Inlined_w1_pen_NatPlumbing_pen

set_option autoImplicit false

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups Pointwise

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "xHFunctionFieldC modularFunctionFieldBar qExpand jq jq_mem jqN_mem modularFunctionField_le_full coeffMap coeffEmb coeffEmb_mem_laurentBaseChange instDecidableEqResidueFieldSemistable instAlgebraResidueFieldModularFunctionFieldCSemistable modularFunctionFieldC ssPlaces jGeomGen jNGeomGen FullLevel.levelAutBar_mul"
namespace FullLevel
p2m_export "ModularCurve.FullLevel" "lineInfty SemistableCovering levelH fieldBar Idx IsLevelAutBar levelAutBar redQ SemistableCovering.NaturalityClauses SemistableCovering.InducesOnChart SemistableCovering.LevelPinClauses levelAutBar_mul comap_levelAutBar_eq_of_redQ_smul_lineInfty_eq_of_eq_three"
namespace W1c
namespace Pen
p2m_open "ModularCurve.FullLevel ModularCurve"

theorem ofAlgAut_smul_place {K F : Type*} [Field K] [Field F] [Algebra K F] (φ : F ≃ₐ[K] F) (Q : Place K F) :
    SemilinearAut.ofAlgAut φ • Q = φ • Q := by
  ext1
  rw [SemilinearAut.smul_toValuationSubring, Place.smul_toValuationSubring]
  ext x
  rw [ValuationSubring.mem_pointwise_smul_iff_inv_smul_mem, ValuationSubring.mem_pointwise_smul_iff_inv_smul_mem,
    SemilinearAut.inv_smul_def, SemilinearAut.toRingAut_ofAlgAut, AlgEquiv.smul_def, AlgEquiv.aut_inv]
  rfl

set_option synthInstance.maxHeartbeats 1600000 in

theorem chartClauses_of_discFamily_semilinear
    {q : ℕ} [Fact q.Prime] {M' : ℕ} [NeZero M'] {A : ValuationSubring (AlgebraicClosure ℚ)}
    {Fbar : Type} [Field Fbar] [Algebra (ResidueField A) Fbar]
    (R : RegularProlongation A (fieldBar q M') Fbar) (N : Finset (Place (ResidueField A) Fbar))
    (disc : Place (ResidueField A) Fbar → Set (Place (AlgebraicClosure ℚ) (fieldBar q M')))
    (C : ComponentChart A (fieldBar q M') Fbar)
    (hint : C.integers = R.integers)
    (hres : ∀ (f : fieldBar q M') (hC : f ∈ C.integers) (hR : f ∈ R.integers), C.residue ⟨f, hC⟩ = R.residue ⟨f, hR⟩)
    (hdom : ∀ P, P ∈ C.dom ↔ ∃ Q, Q ∉ N ∧ P ∈ disc Q)
    (hpm : ∀ P Q, Q ∉ N → P ∈ disc Q → C.placeMap P = Q)
    (g : SemilinearAut (AlgebraicClosure ℚ) (fieldBar q M'))
    (hst : ∀ f : fieldBar q M', f ∈ R.integers ↔ g • f ∈ R.integers)
    (φ : Fbar ≃ₐ[ResidueField A] Fbar)
    (hφ : ∀ (f : fieldBar q M') (hf : f ∈ R.integers), R.residue ⟨g • f, (hst f).mp hf⟩ = φ (R.residue ⟨f, hf⟩))
    (hN : ∀ Q, φ • Q ∈ N ↔ Q ∈ N)
    (hD : ∀ Q, Q ∉ N → ∀ P, g • P ∈ disc (φ • Q) ↔ P ∈ disc Q) :
    (∀ f : fieldBar q M', f ∈ C.integers ↔ g • f ∈ C.integers) ∧
    (∀ P, P ∈ C.dom ↔ g • P ∈ C.dom) ∧
    SemistableCovering.InducesOnChart C g φ.toRingEquiv ∧
    (∀ P ∈ C.dom, C.placeMap (g • P) = SemilinearAut.ofAlgAut φ • C.placeMap P) := by
  have h1 : ∀ f : fieldBar q M', f ∈ C.integers ↔ g • f ∈ C.integers := fun f => by
    rw [hint]; exact hst f
  have h2 : ∀ P, P ∈ C.dom ↔ g • P ∈ C.dom := fun P => by
    rw [hdom, hdom]
    constructor
    · rintro ⟨Q, hQ, hP⟩
      exact ⟨φ • Q, fun h => hQ ((hN Q).mp h), (hD Q hQ P).mpr hP⟩
    · rintro ⟨Q', hQ', hP'⟩
      refine ⟨φ⁻¹ • Q', fun h => hQ' ?_, (hD (φ⁻¹ • Q') (fun h => hQ' ?_) P).mp ?_⟩
      · rwa [← hN, smul_inv_smul] at h
      · rwa [← hN, smul_inv_smul] at h
      · rwa [smul_inv_smul]
  refine ⟨h1, h2, ⟨h1, fun f hf => ?_⟩, fun P hP => ?_⟩
  · have hR : f ∈ R.integers := hint ▸ hf
    rw [hres _ _ ((hst f).mp hR), hres _ hf hR, hφ f hR]
    rfl
  · obtain ⟨Q, hQ, hPQ⟩ := (hdom P).mp hP
    rw [hpm P Q hQ hPQ, ofAlgAut_smul_place,
      hpm (g • P) (φ • Q) (fun h => hQ ((hN Q).mp h)) ((hD Q hQ P).mpr hPQ)]

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 1600000 in

theorem naturality_c_of_discFamily
    {q : ℕ} [Fact q.Prime] {M' : ℕ} [NeZero M'] {A : ValuationSubring (AlgebraicClosure ℚ)}
    {Fbar : Type} [Field Fbar] [Algebra (ResidueField A) Fbar]
    (R : RegularProlongation A (fieldBar q M') Fbar) (N : Finset (Place (ResidueField A) Fbar))
    (disc : Place (ResidueField A) Fbar → Set (Place (AlgebraicClosure ℚ) (fieldBar q M')))
    (S : Subgroup ((fieldBar q M') ≃ₐ[(AlgebraicClosure ℚ)] (fieldBar q M')))
    (hNstab : ∀ τ ∈ S, ∀ (hτ : ∀ f : (fieldBar q M'), τ f ∈ R.integers ↔ f ∈ R.integers)
      (Q : Place (ResidueField A) Fbar), R.resAut τ hτ • Q ∈ N ↔ Q ∈ N)
    (hdiscstab : ∀ τ ∈ S, ∀ (hτ : ∀ f : (fieldBar q M'), τ f ∈ R.integers ↔ f ∈ R.integers)
      (Q : Place (ResidueField A) Fbar), Q ∉ N → RegularProlongation.smulDisc τ (disc Q) = disc (R.resAut τ hτ • Q))
    (C₀ : ComponentChart A (fieldBar q M') Fbar)
    (hint : C₀.integers = R.integers)
    (hres : ∀ (f : fieldBar q M') (hC : f ∈ C₀.integers) (hR : f ∈ R.integers), C₀.residue ⟨f, hC⟩ = R.residue ⟨f, hR⟩)
    (hdom : ∀ P, P ∈ C₀.dom ↔ ∃ Q, Q ∉ N ∧ P ∈ disc Q)
    (hpm : ∀ P Q, Q ∉ N → P ∈ disc Q → C₀.placeMap P = Q)
    (σ : (fieldBar q M') ≃ₐ[(AlgebraicClosure ℚ)] (fieldBar q M')) (hσ : σ ∈ S)
    (hσR : ∀ f : (fieldBar q M'), σ f ∈ R.integers ↔ f ∈ R.integers)
    (τ : (fieldBar q M') ≃ₐ[(AlgebraicClosure ℚ)] (fieldBar q M')) (hτS : τ ∈ S)
    (hind : SemistableCovering.InducesOnChart (C₀.comap σ) (SemilinearAut.ofAlgAut τ) (RingEquiv.refl _)) :
    (∀ P, P ∈ (C₀.comap σ).dom ↔ SemilinearAut.ofAlgAut τ • P ∈ (C₀.comap σ).dom) ∧
    (∀ P ∈ (C₀.comap σ).dom, (C₀.comap σ).placeMap (SemilinearAut.ofAlgAut τ • P) = (C₀.comap σ).placeMap P) := by
  unfold SemistableCovering.InducesOnChart at hind
  obtain ⟨hst, hresid⟩ := hind

  set τ' : (fieldBar q M') ≃ₐ[(AlgebraicClosure ℚ)] (fieldBar q M') := σ * τ * σ⁻¹ with hτ'def
  have hτ'S : τ' ∈ S := Subgroup.mul_mem _ (Subgroup.mul_mem _ hσ hτS) (Subgroup.inv_mem _ hσ)
  have hτ'app : ∀ f : fieldBar q M', τ' f = σ (τ (σ⁻¹ f)) := fun f => rfl
  have hmemC : ∀ f : fieldBar q M', σ⁻¹ f ∈ (C₀.comap σ).integers ↔ f ∈ R.integers := fun f => by
    rw [ComponentChart.mem_comap_integers, ← AlgEquiv.mul_apply, mul_inv_cancel, AlgEquiv.one_apply, hint]
  have hτ'R : ∀ f : (fieldBar q M'), τ' f ∈ R.integers ↔ f ∈ R.integers := fun f => by
    have e := hst (σ⁻¹ f)
    rw [SemilinearAut.ofAlgAut_smul, hmemC, ComponentChart.mem_comap_integers, hint] at e
    rw [hτ'app]
    exact e.symm
  have hres' : ∀ (f : fieldBar q M') (hf : f ∈ R.integers),
      R.residue ⟨τ' f, (hτ'R f).mpr hf⟩ = R.residue ⟨f, hf⟩ := by
    intro f hf
    have hf₀ : σ⁻¹ f ∈ (C₀.comap σ).integers := (hmemC f).mpr hf
    have e := hresid (σ⁻¹ f) hf₀
    rw [RingEquiv.refl_apply, ComponentChart.comap_residue_apply, ComponentChart.comap_residue_apply] at e

    have h1 : σ (σ⁻¹ f) = f := by rw [← AlgEquiv.mul_apply, mul_inv_cancel, AlgEquiv.one_apply]
    have hR1 : σ (SemilinearAut.ofAlgAut τ • σ⁻¹ f) ∈ R.integers := by
      rw [SemilinearAut.ofAlgAut_smul, ← hτ'app]; exact (hτ'R f).mpr hf
    have hR2 : σ (σ⁻¹ f) ∈ R.integers := by rw [h1]; exact hf
    rw [hres _ _ hR1, hres _ _ hR2] at e
    have e1 : R.residue ⟨τ' f, (hτ'R f).mpr hf⟩ = R.residue ⟨σ (SemilinearAut.ofAlgAut τ • σ⁻¹ f), hR1⟩ := by
      congr 1
    have e2 : R.residue ⟨f, hf⟩ = R.residue ⟨σ (σ⁻¹ f), hR2⟩ := by
      congr 1; exact Subtype.ext h1.symm
    exact e1.trans (e.trans e2.symm)
  have hres1 : R.resAut τ' hτ'R = 1 := by
    ext x
    obtain ⟨f, rfl⟩ := R.residue_surjective x
    rw [RegularProlongation.resAut_residue, AlgEquiv.one_apply]
    exact hres' f f.2

  have hst₀ : ∀ f : fieldBar q M', f ∈ R.integers ↔ SemilinearAut.ofAlgAut τ' • f ∈ R.integers := fun f => by
    rw [SemilinearAut.ofAlgAut_smul]; exact (hτ'R f).symm
  have hφ : ∀ (f : fieldBar q M') (hf : f ∈ R.integers),
      R.residue ⟨SemilinearAut.ofAlgAut τ' • f, (hst₀ f).mp hf⟩ = R.resAut τ' hτ'R (R.residue ⟨f, hf⟩) := fun f hf => by
    rw [RegularProlongation.resAut_residue]; rfl
  have hD : ∀ Q, Q ∉ N → ∀ P, SemilinearAut.ofAlgAut τ' • P ∈ disc (R.resAut τ' hτ'R • Q) ↔ P ∈ disc Q := by
    intro Q hQ P
    rw [ofAlgAut_smul_place, ← hdiscstab τ' hτ'S hτ'R Q hQ, RegularProlongation.smul_mem_smulDisc_iff]
  obtain ⟨-, hdom₀, -, hplace₀⟩ :=
    chartClauses_of_discFamily_semilinear R N disc C₀ hint hres hdom hpm (SemilinearAut.ofAlgAut τ') hst₀
      (R.resAut τ' hτ'R) hφ (hNstab τ' hτ'S hτ'R) hD
  have hcomm : ∀ P : Place (AlgebraicClosure ℚ) (fieldBar q M'), σ • (τ • P) = τ' • (σ • P) := fun P => by
    rw [hτ'def, mul_smul, mul_smul, inv_smul_smul]
  refine ⟨fun P => ?_, fun P hP => ?_⟩
  · rw [ComponentChart.mem_comap_dom, ComponentChart.mem_comap_dom, ofAlgAut_smul_place, hcomm, ← ofAlgAut_smul_place]
    exact hdom₀ (σ • P)
  · rw [ComponentChart.comap_placeMap, ComponentChart.comap_placeMap, ofAlgAut_smul_place, hcomm, ← ofAlgAut_smul_place,
      hplace₀ (σ • P) hP, ofAlgAut_smul_place, hres1, one_smul]

end ModularCurve.FullLevel.W1c.Pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end Inlined_w1_pen_NatPlumbing_pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

section Inlined_w1_pen_LevelStructure_pen

set_option autoImplicit false

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "xHFunctionFieldC modularFunctionFieldBar qExpand jq jq_mem jqN_mem modularFunctionField_le_full coeffMap coeffEmb coeffEmb_mem_laurentBaseChange instDecidableEqResidueFieldSemistable instAlgebraResidueFieldModularFunctionFieldCSemistable modularFunctionFieldC ssPlaces jGeomGen jNGeomGen FullLevel.levelAutBar_mul"
namespace FullLevel
p2m_export "ModularCurve.FullLevel" "lineInfty SemistableCovering levelH fieldBar Idx IsLevelAutBar levelAutBar redQ SemistableCovering.NaturalityClauses SemistableCovering.InducesOnChart SemistableCovering.LevelPinClauses levelAutBar_mul comap_levelAutBar_eq_of_redQ_smul_lineInfty_eq_of_eq_three"
namespace W1c
namespace Pen
p2m_open "ModularCurve.FullLevel ModularCurve"

end ModularCurve.FullLevel.W1c.Pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end Inlined_w1_pen_LevelStructure_pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

section Inlined_MAIN

set_option autoImplicit false

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "xHFunctionFieldC modularFunctionFieldBar qExpand jq jq_mem jqN_mem modularFunctionField_le_full coeffMap coeffEmb coeffEmb_mem_laurentBaseChange instDecidableEqResidueFieldSemistable instAlgebraResidueFieldModularFunctionFieldCSemistable modularFunctionFieldC ssPlaces jGeomGen jNGeomGen FullLevel.levelAutBar_mul"
namespace FullLevel
p2m_export "ModularCurve.FullLevel" "lineInfty SemistableCovering levelH fieldBar Idx IsLevelAutBar levelAutBar redQ SemistableCovering.NaturalityClauses SemistableCovering.InducesOnChart SemistableCovering.LevelPinClauses levelAutBar_mul comap_levelAutBar_eq_of_redQ_smul_lineInfty_eq_of_eq_three"
namespace W1c
namespace Pen
p2m_open "ModularCurve.FullLevel ModularCurve"

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 1600000 in
theorem ig_unipotent_leaf_proof
    (q : ℕ) [Fact q.Prime] (hq3 : q = 3) (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime q)
    (W : Finset (Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')))
    (hW : ∀ w, w ∈ W ↔ w ∈ ssPlaces q M' (ResidueField A))
    (hle : modularFunctionFieldBar M' ≤ fieldBar q M')
    (R₀ : ConstantReduction A ↥(modularFunctionFieldBar M') (modularFunctionFieldC (ResidueField A) M'))
    (hR₀ : ∀ (y : LaurentSeries ↥A) (hy : coeffMap A.subtype y ∈ modularFunctionFieldBar M'),
      ∃ h : (⟨coeffMap A.subtype y, hy⟩ : ↥(modularFunctionFieldBar M')) ∈ R₀.integers,
        ((R₀.residue ⟨_, h⟩ : modularFunctionFieldC (ResidueField A) M') : LaurentSeries (ResidueField A)) =
          coeffMap (IsLocalRing.residue ↥A) y)
    (ζ : Idx q)
    (OIg : CuspidalType.ProjLine q → ValuationSubring (fieldBar q M'))
    (OSS : ↥W → ValuationSubring (fieldBar q M'))

    (hIg_inf : ∀ f : fieldBar q M', f ∈ OIg (lineInfty q) ↔
      ∃ x y : LaurentSeries A, coeffMap (IsLocalRing.residue A) y ≠ 0 ∧
        (f : LaurentSeries (AlgebraicClosure ℚ)) * coeffMap A.subtype y = coeffMap A.subtype x)
    (hIg : ∀ ℓ, ∃ γ : SL(2, ℤ), γ ∈ Gamma0 M' ∧ redQ q γ • lineInfty q = ℓ ∧
      OIg ℓ = (OIg (lineInfty q)).comap (levelAutBar q M' ζ γ).toAlgHom.toRingHom)
    (hIg_inj : Function.Injective OIg)
    (hIg_perm : ∀ (ζ' : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' →
      ∃ σ : Equiv.Perm (CuspidalType.ProjLine q),
        ∀ ℓ, (OIg ℓ).comap (levelAutBar q M' ζ' γ).toAlgHom.toRingHom = OIg (σ ℓ))

    (hSS_A : ∀ s (x : AlgebraicClosure ℚ), algebraMap (AlgebraicClosure ℚ) (fieldBar q M') x ∈ OSS s ↔ x ∈ A)
    (hSS_over : ∀ (s : ↥W) (f : ↥(modularFunctionFieldBar M')) (hf : f ∈ R₀.integers),
      (∀ P : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar M'),
        0 ≤ P.ord ((⟨coeffEmb (AlgebraicClosure ℚ) jq,
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩ :
          ↥(modularFunctionFieldBar M')) : ↥(modularFunctionFieldBar M')) → 0 ≤ P.ord (f : ↥(modularFunctionFieldBar M'))) →
      (R₀.residue ⟨f, hf⟩ : modularFunctionFieldC (ResidueField A) M') ∈
          (s : Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')).toValuationSubring →
        (IntermediateField.inclusion hle f : fieldBar q M') ∈ OSS s ∧
        ∀ a : A, residue A a =
            (s : Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')).evalAt (R₀.residue ⟨f, hf⟩) →
          ∃ h : (IntermediateField.inclusion hle f : fieldBar q M')
              - algebraMap (AlgebraicClosure ℚ) (fieldBar q M') (a : AlgebraicClosure ℚ) ∈ OSS s,
            (⟨_, h⟩ : OSS s) ∈ maximalIdeal (OSS s))
    (hSS_fix : ∀ (s : ↥W) (ζ' : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' →
      (OSS s).comap (levelAutBar q M' ζ' γ).toAlgHom.toRingHom = OSS s)

    (hSS_tr : ∀ s : ↥W, ∃ t : fieldBar q M', t ∈ OSS s ∧ ∀ a : A,
      ∃ h : t - algebraMap (AlgebraicClosure ℚ) (fieldBar q M') (a : AlgebraicClosure ℚ) ∈ OSS s, IsUnit (⟨_, h⟩ : OSS s))
    (CIg : CuspidalType.ProjLine q → ComponentChart A (fieldBar q M') (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')))
    (Cinf : ComponentChart A (fieldBar q M') (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')))
    (RI : RegularProlongation A (fieldBar q M') (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M'))) (hRI : RI.integers = OIg (lineInfty q))
    (hCinfint : Cinf.integers = RI.integers)
    (hCinfres : ∀ (f : fieldBar q M') (hC : f ∈ Cinf.integers) (hR : f ∈ RI.integers), Cinf.residue ⟨f, hC⟩ = RI.residue ⟨f, hR⟩)
    (NIg : Finset (Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M'))))
    (discI : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')) → Set (Place (AlgebraicClosure ℚ) (fieldBar q M')))
    (coordI : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')) → (fieldBar q M'))
    (hnodesI : Cinf.nodes = NIg) (hfamI : RI.DiscFamily NIg discI coordI)
    (SI : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')) → Subring (fieldBar q M'))
    (χ₀I : ∀ Q : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')), ↥(SI Q) →+* ResidueField A)
    (hstalkI : (∀ Q, Q ∉ NIg → (∀ f : ↥(SI Q), (f : fieldBar q M') ∈ RI.integers) ∧
        ∀ P, P ∈ discI Q ↔ P.IsRational ∧
          (∀ f : ↥(SI Q), (f : fieldBar q M') ∈ P.toValuationSubring ∧ P.evalAt (f : fieldBar q M') ∈ A) ∧
          (∀ f : ↥(SI Q), A.valuation (P.evalAt (f : fieldBar q M')) < 1 ↔ χ₀I Q f = 0)))
    (hdomI : ∀ P, P ∈ Cinf.dom ↔ ∃ Q, Q ∉ NIg ∧ P ∈ discI Q)
    (hpmI : ∀ P Q, Q ∉ NIg → P ∈ discI Q → Cinf.placeMap P = Q)
    (hpmI_off : ∀ P P', P ∉ Cinf.dom → P' ∉ Cinf.dom → Cinf.placeMap P = Cinf.placeMap P')
    (hNstabI : ∀ τ ∈ LevelAuts q M', ∀ (hτ : ∀ f : (fieldBar q M'), τ f ∈ RI.integers ↔ f ∈ RI.integers)
      (Q : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M'))), RI.resAut τ hτ • Q ∈ NIg ↔ Q ∈ NIg)
    (hdiscstabI : ∀ τ ∈ LevelAuts q M', ∀ (hτ : ∀ f : (fieldBar q M'), τ f ∈ RI.integers ↔ f ∈ RI.integers)
      (Q : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M'))), Q ∉ NIg → RegularProlongation.smulDisc τ (discI Q) = discI (RI.resAut τ hτ • Q))
    (g : CuspidalType.ProjLine q → ((fieldBar q M') ≃ₐ[(AlgebraicClosure ℚ)] (fieldBar q M')))
    (hg : ∀ ℓ, g ℓ ∈ LevelAuts q M' ∧ ∃ γ : SL(2, ℤ), γ ∈ Gamma0 M' ∧ redQ q γ • lineInfty q = ℓ ∧ g ℓ = levelAutBar q M' ζ γ)
    (hCIg_def : ∀ ℓ, CIg ℓ = Cinf.comap (g ℓ))

    (huni : ∀ (ζ' : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' → (∃ t : ZMod q, redQ q γ = CuspidalType.unipotent q t) →
      SemistableCovering.InducesOnChart (CIg (lineInfty q)) (SemilinearAut.ofAlgAut (levelAutBar q M' ζ' γ⁻¹)) (RingEquiv.refl _)) :
    ∀ (ζ' : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' → (∃ t : ZMod q, redQ q γ = CuspidalType.unipotent q t) →
      (∀ P, P ∈ (CIg (lineInfty q)).dom ↔ SemilinearAut.ofAlgAut (levelAutBar q M' ζ' γ⁻¹) • P ∈ (CIg (lineInfty q)).dom) ∧
      SemistableCovering.InducesOnChart (CIg (lineInfty q)) (SemilinearAut.ofAlgAut (levelAutBar q M' ζ' γ⁻¹)) (RingEquiv.refl _) ∧
      (∀ P ∈ (CIg (lineInfty q)).dom,
        (CIg (lineInfty q)).placeMap (SemilinearAut.ofAlgAut (levelAutBar q M' ζ' γ⁻¹) • P) = (CIg (lineInfty q)).placeMap P) := by
  intro ζ' γ hγ hu
  obtain ⟨hgmem, γ₀, hγ₀, hγ₀fix, hgeq⟩ := hg (lineInfty q)
  have hB : (OIg (lineInfty q)).comap (g (lineInfty q)).toAlgHom.toRingHom = OIg (lineInfty q) := by
    rw [hgeq]
    exact comap_levelAutBar_eq_of_redQ_smul_lineInfty_eq_of_eq_three q hq3 M' hqM' A hA ζ (OIg (lineInfty q)) hIg_inf γ₀ hγ₀ hγ₀fix
  have hσR : ∀ f : (fieldBar q M'), g (lineInfty q) f ∈ RI.integers ↔ f ∈ RI.integers := fun f => by
    have e := SetLike.ext_iff.mp hB f
    rw [hRI]
    exact e
  have hind := huni ζ' γ hγ hu
  have hind' : SemistableCovering.InducesOnChart (Cinf.comap (g (lineInfty q)))
      (SemilinearAut.ofAlgAut (levelAutBar q M' ζ' γ⁻¹)) (RingEquiv.refl _) := by
    rw [← hCIg_def]; exact hind
  have hτS : levelAutBar q M' ζ' γ⁻¹ ∈ LevelAuts q M' := levelAutBar_mem_levelAuts q M' ζ' (Subgroup.inv_mem _ hγ)
  obtain ⟨hdom, hplace⟩ := naturality_c_of_discFamily RI NIg discI (LevelAuts q M') hNstabI hdiscstabI Cinf hCinfint hCinfres
    hdomI hpmI (g (lineInfty q)) hgmem hσR (levelAutBar q M' ζ' γ⁻¹) hτS hind'
  refine ⟨?_, hind, ?_⟩
  · rw [hCIg_def]; exact hdom
  · rw [hCIg_def]; exact hplace

end ModularCurve.FullLevel.W1c.Pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end Inlined_MAIN
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_naturality_unipotent_igusaInfty_of_discFamily_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 3200000 in
theorem solution
    (q : ℕ) [Fact q.Prime] (hq3 : q = 3) (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (ℓ : ℕ) (hℓ : ℓ.Prime) (hℓ12 : ℓ % 12 = 11) (hℓM' : ℓ ∣ M')
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime q)
    (W : Finset (Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')))
    (hW : ∀ w, w ∈ W ↔ w ∈ ssPlaces q M' (ResidueField A))
    (hle : modularFunctionFieldBar M' ≤ fieldBar q M')
    (R₀ : ConstantReduction A ↥(modularFunctionFieldBar M') (modularFunctionFieldC (ResidueField A) M'))
    (hR₀ : ∀ (y : LaurentSeries ↥A) (hy : coeffMap A.subtype y ∈ modularFunctionFieldBar M'),
      ∃ h : (⟨coeffMap A.subtype y, hy⟩ : ↥(modularFunctionFieldBar M')) ∈ R₀.integers,
        ((R₀.residue ⟨_, h⟩ : modularFunctionFieldC (ResidueField A) M') : LaurentSeries (ResidueField A)) =
          coeffMap (IsLocalRing.residue ↥A) y)
    (ζ : Idx q)
    (OIg : CuspidalType.ProjLine q → ValuationSubring (fieldBar q M'))
    (OSS : ↥W → ValuationSubring (fieldBar q M'))

    (hIg_inf : ∀ f : fieldBar q M', f ∈ OIg (lineInfty q) ↔
      ∃ x y : LaurentSeries A, coeffMap (IsLocalRing.residue A) y ≠ 0 ∧
        (f : LaurentSeries (AlgebraicClosure ℚ)) * coeffMap A.subtype y = coeffMap A.subtype x)
    (hIg : ∀ ℓ, ∃ γ : SL(2, ℤ), γ ∈ Gamma0 M' ∧ redQ q γ • lineInfty q = ℓ ∧
      OIg ℓ = (OIg (lineInfty q)).comap (levelAutBar q M' ζ γ).toAlgHom.toRingHom)
    (hIg_inj : Function.Injective OIg)
    (hIg_perm : ∀ (ζ' : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' →
      ∃ σ : Equiv.Perm (CuspidalType.ProjLine q),
        ∀ ℓ, (OIg ℓ).comap (levelAutBar q M' ζ' γ).toAlgHom.toRingHom = OIg (σ ℓ))

    (hSS_A : ∀ s (x : AlgebraicClosure ℚ), algebraMap (AlgebraicClosure ℚ) (fieldBar q M') x ∈ OSS s ↔ x ∈ A)
    (hSS_over : ∀ (s : ↥W) (f : ↥(modularFunctionFieldBar M')) (hf : f ∈ R₀.integers),
      (∀ P : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar M'),
        0 ≤ P.ord ((⟨coeffEmb (AlgebraicClosure ℚ) jq,
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩ :
          ↥(modularFunctionFieldBar M')) : ↥(modularFunctionFieldBar M')) → 0 ≤ P.ord (f : ↥(modularFunctionFieldBar M'))) →
      (R₀.residue ⟨f, hf⟩ : modularFunctionFieldC (ResidueField A) M') ∈
          (s : Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')).toValuationSubring →
        (IntermediateField.inclusion hle f : fieldBar q M') ∈ OSS s ∧
        ∀ a : A, residue A a =
            (s : Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')).evalAt (R₀.residue ⟨f, hf⟩) →
          ∃ h : (IntermediateField.inclusion hle f : fieldBar q M')
              - algebraMap (AlgebraicClosure ℚ) (fieldBar q M') (a : AlgebraicClosure ℚ) ∈ OSS s,
            (⟨_, h⟩ : OSS s) ∈ maximalIdeal (OSS s))
    (hSS_fix : ∀ (s : ↥W) (ζ' : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' →
      (OSS s).comap (levelAutBar q M' ζ' γ).toAlgHom.toRingHom = OSS s)

    (hSS_tr : ∀ s : ↥W, ∃ t : fieldBar q M', t ∈ OSS s ∧ ∀ a : A,
      ∃ h : t - algebraMap (AlgebraicClosure ℚ) (fieldBar q M') (a : AlgebraicClosure ℚ) ∈ OSS s, IsUnit (⟨_, h⟩ : OSS s))
    (CIg : CuspidalType.ProjLine q → ComponentChart A (fieldBar q M') (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')))
    (Cinf : ComponentChart A (fieldBar q M') (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')))
    (RI : RegularProlongation A (fieldBar q M') (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M'))) (hRI : RI.integers = OIg (lineInfty q))
    (hCinfint : Cinf.integers = RI.integers)
    (hCinfres : ∀ (f : fieldBar q M') (hC : f ∈ Cinf.integers) (hR : f ∈ RI.integers), Cinf.residue ⟨f, hC⟩ = RI.residue ⟨f, hR⟩)
    (NIg : Finset (Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M'))))
    (discI : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')) → Set (Place (AlgebraicClosure ℚ) (fieldBar q M')))
    (coordI : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')) → (fieldBar q M'))
    (hnodesI : Cinf.nodes = NIg) (hfamI : RI.DiscFamily NIg discI coordI)
    (SI : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')) → Subring (fieldBar q M'))
    (χ₀I : ∀ Q : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')), ↥(SI Q) →+* ResidueField A)
    (hstalkI : (∀ Q, Q ∉ NIg → (∀ f : ↥(SI Q), (f : fieldBar q M') ∈ RI.integers) ∧
        ∀ P, P ∈ discI Q ↔ P.IsRational ∧
          (∀ f : ↥(SI Q), (f : fieldBar q M') ∈ P.toValuationSubring ∧ P.evalAt (f : fieldBar q M') ∈ A) ∧
          (∀ f : ↥(SI Q), A.valuation (P.evalAt (f : fieldBar q M')) < 1 ↔ χ₀I Q f = 0)))
    (hdomI : ∀ P, P ∈ Cinf.dom ↔ ∃ Q, Q ∉ NIg ∧ P ∈ discI Q)
    (hpmI : ∀ P Q, Q ∉ NIg → P ∈ discI Q → Cinf.placeMap P = Q)
    (hpmI_off : ∀ P P', P ∉ Cinf.dom → P' ∉ Cinf.dom → Cinf.placeMap P = Cinf.placeMap P')
    (hNstabI : ∀ τ ∈ (Subgroup.closure {τ : ↥(fieldBar q M') ≃ₐ[AlgebraicClosure ℚ] ↥(fieldBar q M') |
          ∃ (ζ : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' ∧ τ = levelAutBar q M' ζ γ}), ∀ (hτ : ∀ f : (fieldBar q M'), τ f ∈ RI.integers ↔ f ∈ RI.integers)
      (Q : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M'))), RI.resAut τ hτ • Q ∈ NIg ↔ Q ∈ NIg)
    (hdiscstabI : ∀ τ ∈ (Subgroup.closure {τ : ↥(fieldBar q M') ≃ₐ[AlgebraicClosure ℚ] ↥(fieldBar q M') |
          ∃ (ζ : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' ∧ τ = levelAutBar q M' ζ γ}), ∀ (hτ : ∀ f : (fieldBar q M'), τ f ∈ RI.integers ↔ f ∈ RI.integers)
      (Q : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M'))), Q ∉ NIg → RegularProlongation.smulDisc τ (discI Q) = discI (RI.resAut τ hτ • Q))
    (g : CuspidalType.ProjLine q → ((fieldBar q M') ≃ₐ[(AlgebraicClosure ℚ)] (fieldBar q M')))
    (hg : ∀ ℓ, g ℓ ∈ (Subgroup.closure {τ : ↥(fieldBar q M') ≃ₐ[AlgebraicClosure ℚ] ↥(fieldBar q M') |
          ∃ (ζ : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' ∧ τ = levelAutBar q M' ζ γ}) ∧ ∃ γ : SL(2, ℤ), γ ∈ Gamma0 M' ∧ redQ q γ • lineInfty q = ℓ ∧ g ℓ = levelAutBar q M' ζ γ)
    (hCIg_def : ∀ ℓ, CIg ℓ = Cinf.comap (g ℓ))

    (huni : ∀ (ζ' : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' → (∃ t : ZMod q, redQ q γ = CuspidalType.unipotent q t) →
      SemistableCovering.InducesOnChart (CIg (lineInfty q)) (SemilinearAut.ofAlgAut (levelAutBar q M' ζ' γ⁻¹)) (RingEquiv.refl _)) :
    ∀ (ζ' : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' → (∃ t : ZMod q, redQ q γ = CuspidalType.unipotent q t) →
      (∀ P, P ∈ (CIg (lineInfty q)).dom ↔ SemilinearAut.ofAlgAut (levelAutBar q M' ζ' γ⁻¹) • P ∈ (CIg (lineInfty q)).dom) ∧
      SemistableCovering.InducesOnChart (CIg (lineInfty q)) (SemilinearAut.ofAlgAut (levelAutBar q M' ζ' γ⁻¹)) (RingEquiv.refl _) ∧
      (∀ P ∈ (CIg (lineInfty q)).dom,
        (CIg (lineInfty q)).placeMap (SemilinearAut.ofAlgAut (levelAutBar q M' ζ' γ⁻¹) • P) = (CIg (lineInfty q)).placeMap P)  :=
  ModularCurve.FullLevel.W1c.Pen.ig_unipotent_leaf_proof q hq3 M' hqM' A hA W hW hle R₀ hR₀ ζ OIg OSS hIg_inf hIg hIg_inj hIg_perm hSS_A hSS_over hSS_fix hSS_tr CIg Cinf RI hRI hCinfint hCinfres NIg discI coordI hnodesI hfamI SI χ₀I hstalkI hdomI hpmI hpmI_off hNstabI hdiscstabI g hg hCIg_def huni
