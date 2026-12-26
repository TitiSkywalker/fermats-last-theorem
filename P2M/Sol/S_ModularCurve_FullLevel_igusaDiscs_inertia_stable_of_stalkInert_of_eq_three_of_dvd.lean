module
public import Definitions.Def_ModularCurve_FullLevelSemistableCovering
public import Definitions.Def_ModularCurve_SupersingularNodePlaces
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import Definitions.Def_ModularCurve_FullLevelSemistableCoveringGuards
public import Definitions.Def_ModularCurve_PlaceWidthChar
public import Definitions.Def_ModularCurve_PhiGen
public import Definitions.Def_ModularCurve_FullLevelSemistableCoveringNaturality
public import Definitions.Def_AlgebraicCurve_ResidueDiscs
public import Theorems.Thm_AlgebraicCurve_SemilinearAut_mem_iff_smul_mem_of_forall_mem_iff_sections
public import Theorems.Thm_ModularCurve_FullLevel_arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd

section Inlined_w1_W1c_tube_penw2

set_option autoImplicit false

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "xHFunctionFieldC xHFunctionField arithmeticGalois baseAut_arithmeticGalois modularFunctionFieldBar qExpand jq jq_mem jqN_mem modularFunctionField_le_full coeffMap coeffEmb coeffEmb_mem_laurentBaseChange instDecidableEqResidueFieldSemistable instAlgebraResidueFieldModularFunctionFieldCSemistable modularFunctionFieldC ssPlaces jGeomGen jNGeomGen FullLevel.arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one"
namespace FullLevel
p2m_export "ModularCurve.FullLevel" "lineInfty SemistableCovering levelH fieldBar Idx IsLevelAutBar levelAutBar redQ SemistableCovering.NaturalityClauses SemistableCovering.InducesOnChart SemistableCovering.LevelPinClauses arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one"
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

p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx"
end ModularCurve.FullLevel.W1c.Plumbing
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end Inlined_w1_W1c_tube_penw2
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

section Inlined_w1_pen_LevelPin_pen

set_option autoImplicit false

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "xHFunctionFieldC xHFunctionField arithmeticGalois baseAut_arithmeticGalois modularFunctionFieldBar qExpand jq jq_mem jqN_mem modularFunctionField_le_full coeffMap coeffEmb coeffEmb_mem_laurentBaseChange instDecidableEqResidueFieldSemistable instAlgebraResidueFieldModularFunctionFieldCSemistable modularFunctionFieldC ssPlaces jGeomGen jNGeomGen FullLevel.arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one"
namespace FullLevel
p2m_export "ModularCurve.FullLevel" "lineInfty SemistableCovering levelH fieldBar Idx IsLevelAutBar levelAutBar redQ SemistableCovering.NaturalityClauses SemistableCovering.InducesOnChart SemistableCovering.LevelPinClauses arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one"
namespace W1c
namespace Pen
p2m_open "ModularCurve.FullLevel ModularCurve"

end ModularCurve.FullLevel.W1c.Pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end Inlined_w1_pen_LevelPin_pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

section Inlined_w1_W1c_spec

set_option autoImplicit false

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "xHFunctionFieldC xHFunctionField arithmeticGalois baseAut_arithmeticGalois modularFunctionFieldBar qExpand jq jq_mem jqN_mem modularFunctionField_le_full coeffMap coeffEmb coeffEmb_mem_laurentBaseChange instDecidableEqResidueFieldSemistable instAlgebraResidueFieldModularFunctionFieldCSemistable modularFunctionFieldC ssPlaces jGeomGen jNGeomGen FullLevel.arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one"
namespace FullLevel
p2m_export "ModularCurve.FullLevel" "lineInfty SemistableCovering levelH fieldBar Idx IsLevelAutBar levelAutBar redQ SemistableCovering.NaturalityClauses SemistableCovering.InducesOnChart SemistableCovering.LevelPinClauses arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one"
namespace W1c
p2m_open "ModularCurve.FullLevel ModularCurve"

section Spec

variable (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M'] (A : ValuationSubring (AlgebraicClosure ℚ))

set_option synthInstance.maxHeartbeats 1600000 in

def LevelAuts : Subgroup ((fieldBar q M') ≃ₐ[(AlgebraicClosure ℚ)] (fieldBar q M')) :=
  Subgroup.closure {τ | ∃ (ζ : Idx q) (γ : SL(2, ℤ)), γ ∈ Gamma0 M' ∧ τ = levelAutBar q M' ζ γ}

end Spec
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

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

p2m_alias "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.AlgebraicCurve.ComponentChart.toRegularProlongation" "AlgebraicCurve.ComponentChart.toRegularProlongation"
end ModularCurve.FullLevel.W1c
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end Inlined_w1_W1c_spec
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

section Inlined_w1_pen_NatPlumbing_pen

set_option autoImplicit false

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups Pointwise

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "xHFunctionFieldC xHFunctionField arithmeticGalois baseAut_arithmeticGalois modularFunctionFieldBar qExpand jq jq_mem jqN_mem modularFunctionField_le_full coeffMap coeffEmb coeffEmb_mem_laurentBaseChange instDecidableEqResidueFieldSemistable instAlgebraResidueFieldModularFunctionFieldCSemistable modularFunctionFieldC ssPlaces jGeomGen jNGeomGen FullLevel.arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one"
namespace FullLevel
p2m_export "ModularCurve.FullLevel" "lineInfty SemistableCovering levelH fieldBar Idx IsLevelAutBar levelAutBar redQ SemistableCovering.NaturalityClauses SemistableCovering.InducesOnChart SemistableCovering.LevelPinClauses arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one"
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

end ModularCurve.FullLevel.W1c.Pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end Inlined_w1_pen_NatPlumbing_pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

section Inlined_w1_pen_InertiaUnpack_pen

set_option autoImplicit false

noncomputable section

open IsLocalRing
open scoped Pointwise

namespace ValuationSubring
p2m_export "ValuationSubring" "comap subtype smul_mem_pointwise_smul_iff inertiaSubgroup toSubring ext smul_mem_pointwise_smul mul_mem mem_pointwise_smul_iff_inv_smul_mem decompositionSubgroup algebra valuation inclusion LiesOverPrime inertiaSubgroupIn tameCharacter"
p2m_open "ValuationSubring"

variable {K L : Type*} [Field K] [Field L] [Algebra K L] (A : ValuationSubring L)

private theorem _root_.ValuationSubring.mem_iff_of_mem_inertiaSubgroupIn {τ : L ≃ₐ[K] L} (hτ : τ ∈ A.inertiaSubgroupIn K) (x : L) :
    τ x ∈ A ↔ x ∈ A := by
  obtain ⟨d, -, rfl⟩ := Subgroup.mem_map.mp hτ
  have hd : (d : L ≃ₐ[K] L) • A = A := d.prop
  constructor
  · intro h
    have h' : (d : L ≃ₐ[K] L) • x ∈ (d : L ≃ₐ[K] L) • A := by rw [hd]; exact h
    exact smul_mem_pointwise_smul_iff.mp h'
  · intro h
    have h' : (d : L ≃ₐ[K] L) • x ∈ (d : L ≃ₐ[K] L) • A := smul_mem_pointwise_smul _ _ _ h
    rwa [hd] at h'

p2m_export "ValuationSubring" "mem_iff_of_mem_inertiaSubgroupIn"
private theorem _root_.ValuationSubring.residue_apply_of_mem_inertiaSubgroupIn {τ : L ≃ₐ[K] L} (hτ : τ ∈ A.inertiaSubgroupIn K) (a : A) :
    IsLocalRing.residue A ⟨τ a, (A.mem_iff_of_mem_inertiaSubgroupIn hτ a).mpr a.2⟩ = IsLocalRing.residue A a := by
  obtain ⟨d, hdI, hdτ⟩ := Subgroup.mem_map.mp hτ
  have hker : MulSemiringAction.toRingAut (A.decompositionSubgroup K) (ResidueField A) d = 1 :=
    (MonoidHom.mem_ker).mp hdI
  have h1 : d • IsLocalRing.residue A a = IsLocalRing.residue A a := by
    have := RingEquiv.congr_fun hker (IsLocalRing.residue A a)
    exact this
  rw [← IsLocalRing.ResidueField.residue_smul] at h1
  rw [← h1]
  congr 1
  apply Subtype.ext
  show τ a = ((d • a : A) : L)
  subst hdτ
  rfl

p2m_export "ValuationSubring" "residue_apply_of_mem_inertiaSubgroupIn"
end ValuationSubring
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

namespace ModularCurve
p2m_export "ModularCurve" "xHFunctionFieldC xHFunctionField arithmeticGalois baseAut_arithmeticGalois modularFunctionFieldBar qExpand jq jq_mem jqN_mem modularFunctionField_le_full coeffMap coeffEmb coeffEmb_mem_laurentBaseChange instDecidableEqResidueFieldSemistable instAlgebraResidueFieldModularFunctionFieldCSemistable modularFunctionFieldC ssPlaces jGeomGen jNGeomGen FullLevel.arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one"
p2m_open "ModularCurve"

variable {L : Type*} [Field L] [Algebra ℚ L] (F₀ : IntermediateField ℚ (LaurentSeries ℚ)) (A : ValuationSubring L)

theorem baseAut_arithmeticGalois_mem_iff {τ : L ≃ₐ[ℚ] L} (hτ : τ ∈ A.inertiaSubgroupIn ℚ) (x : L) :
    AlgebraicCurve.SemilinearAut.baseAut (arithmeticGalois F₀ τ) x ∈ A ↔ x ∈ A := by
  rw [baseAut_arithmeticGalois]
  exact A.mem_iff_of_mem_inertiaSubgroupIn hτ x

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end Inlined_w1_pen_InertiaUnpack_pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

section Inlined_MAIN

set_option autoImplicit false

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "xHFunctionFieldC xHFunctionField arithmeticGalois baseAut_arithmeticGalois modularFunctionFieldBar qExpand jq jq_mem jqN_mem modularFunctionField_le_full coeffMap coeffEmb coeffEmb_mem_laurentBaseChange instDecidableEqResidueFieldSemistable instAlgebraResidueFieldModularFunctionFieldCSemistable modularFunctionFieldC ssPlaces jGeomGen jNGeomGen FullLevel.arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one"
namespace FullLevel
p2m_export "ModularCurve.FullLevel" "lineInfty SemistableCovering levelH fieldBar Idx IsLevelAutBar levelAutBar redQ SemistableCovering.NaturalityClauses SemistableCovering.InducesOnChart SemistableCovering.LevelPinClauses arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one"
namespace W1c
namespace Pen
p2m_open "ModularCurve.FullLevel ModularCurve"

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 3200000 in
theorem ig_semilinear_leaf_proof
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
    (π : AlgebraicClosure ℚ) (hπ : π ^ (q ^ 2 - 1) = (q : AlgebraicClosure ℚ)) (hπP : π ∈ A)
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

    (hSI_inert : ∀ (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (hτ : τ ∈ A.inertiaSubgroupIn ℚ)
      (h1 : A.tameCharacter π τ = 1) (Q : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M'))) (hQ : Q ∉ NIg)
      (f : fieldBar q M'), f ∈ SI Q ↔ ModularCurve.arithmeticGalois (xHFunctionField (q ^ 2 * M') (levelH q M')) τ • f ∈ SI Q)
    (hχ₀I_inert : ∀ (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (hτ : τ ∈ A.inertiaSubgroupIn ℚ)
      (h1 : A.tameCharacter π τ = 1) (Q : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M'))) (hQ : Q ∉ NIg)
      (f : ↥(SI Q)), χ₀I Q ⟨ModularCurve.arithmeticGalois (xHFunctionField (q ^ 2 * M') (levelH q M')) τ • (f : fieldBar q M'), (hSI_inert τ hτ h1 Q hQ (f : fieldBar q M')).mp f.2⟩ = χ₀I Q f) :
    ∀ τ ∈ A.inertiaSubgroupIn ℚ, A.tameCharacter π τ = 1 →
      ∀ ℓ Q, Q ∉ NIg → ∀ P, P ∈ {P | g ℓ • P ∈ discI Q} ↔ ModularCurve.arithmeticGalois (xHFunctionField (q ^ 2 * M') (levelH q M')) τ • P ∈ {P | g ℓ • P ∈ discI Q} := by
  intro τ hτ h1 ℓ Q hQ P
  obtain ⟨-, γ₀, hγ₀, -, hgeq⟩ := hg ℓ
  have hgA := ModularCurve.baseAut_arithmeticGalois_mem_iff (xHFunctionField (q ^ 2 * M') (levelH q M')) A hτ
  have hD : ∀ P : Place (AlgebraicClosure ℚ) (fieldBar q M'), P ∈ discI Q ↔ ModularCurve.arithmeticGalois (xHFunctionField (q ^ 2 * M') (levelH q M')) τ • P ∈ discI Q := fun P =>
    AlgebraicCurve.SemilinearAut.mem_iff_smul_mem_of_forall_mem_iff_sections (ModularCurve.arithmeticGalois (xHFunctionField (q ^ 2 * M') (levelH q M')) τ) hgA (SI Q) (χ₀I Q)
      (hSI_inert τ hτ h1 Q hQ) (hχ₀I_inert τ hτ h1 Q hQ) (discI Q) ((hstalkI Q hQ).2) P
  simp only [Set.mem_setOf_eq]
  rw [hgeq, ← ofAlgAut_smul_place, ← ofAlgAut_smul_place, hD (SemilinearAut.ofAlgAut (levelAutBar q M' ζ γ₀) • P),
    ← mul_smul, ← mul_smul,
    ModularCurve.FullLevel.arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one q M' hqM' A hA π hπ hτ h1 ζ γ₀ hγ₀]

end ModularCurve.FullLevel.W1c.Pen
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

end Inlined_MAIN
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing.Idx P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel.W1c.Plumbing"

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve ModularCurve.FullLevel P2MW.S_ModularCurve_FullLevel_igusaDiscs_inertia_stable_of_stalkInert_of_eq_three_of_dvd.ModularCurve.FullLevel IsLocalRing CongruenceSubgroup"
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
    (π : AlgebraicClosure ℚ) (hπ : π ^ (q ^ 2 - 1) = (q : AlgebraicClosure ℚ)) (hπP : π ∈ A)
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

    (hSI_inert : ∀ (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (hτ : τ ∈ A.inertiaSubgroupIn ℚ)
      (h1 : A.tameCharacter π τ = 1) (Q : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M'))) (hQ : Q ∉ NIg)
      (f : fieldBar q M'), f ∈ SI Q ↔ ModularCurve.arithmeticGalois (xHFunctionField (q ^ 2 * M') (levelH q M')) τ • f ∈ SI Q)
    (hχ₀I_inert : ∀ (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (hτ : τ ∈ A.inertiaSubgroupIn ℚ)
      (h1 : A.tameCharacter π τ = 1) (Q : Place (ResidueField A) (xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M'))) (hQ : Q ∉ NIg)
      (f : ↥(SI Q)), χ₀I Q ⟨ModularCurve.arithmeticGalois (xHFunctionField (q ^ 2 * M') (levelH q M')) τ • (f : fieldBar q M'), (hSI_inert τ hτ h1 Q hQ (f : fieldBar q M')).mp f.2⟩ = χ₀I Q f) :
    ∀ τ ∈ A.inertiaSubgroupIn ℚ, A.tameCharacter π τ = 1 →
      ∀ ℓ Q, Q ∉ NIg → ∀ P, P ∈ {P | g ℓ • P ∈ discI Q} ↔ ModularCurve.arithmeticGalois (xHFunctionField (q ^ 2 * M') (levelH q M')) τ • P ∈ {P | g ℓ • P ∈ discI Q}  :=
  ModularCurve.FullLevel.W1c.Pen.ig_semilinear_leaf_proof q hq3 M' hqM' A hA W hW hle R₀ hR₀ ζ OIg OSS hIg_inf hIg hIg_inj hIg_perm hSS_A hSS_over hSS_fix hSS_tr π hπ hπP CIg Cinf RI hRI hCinfint hCinfres NIg discI coordI hnodesI hfamI SI χ₀I hstalkI hdomI hpmI hpmI_off hNstabI hdiscstabI g hg hCIg_def hSI_inert hχ₀I_inert
