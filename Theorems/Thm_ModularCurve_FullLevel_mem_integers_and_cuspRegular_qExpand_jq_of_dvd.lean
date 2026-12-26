module
public import Definitions.Def_ModularCurve_FullLevelSemistableCovering
public import Definitions.Def_ModularCurve_SupersingularNodePlaces
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import Definitions.Def_AlgebraicCurve_ResidueDiscs
public import Definitions.Def_ModularCurve_PlaceWidthChar
public import Definitions.Def_ModularCurve_FullLevelSemistableCoveringW2
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import Definitions.Def_ModularCurve_FullLevelLevelAutAt
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
public import Definitions.Def_WeierstrassCurve_DrinfeldLevelFunctor
public import Definitions.Def_ModularCurve_WeierstrassGamma0Pow
public import Definitions.Def_ModularCurve_LevelRelabelling
public import Definitions.Def_EllipticCurve_WeilPairingFun
public import Definitions.Def_ModularCurve_LevelModuliPackageAbs
public import Definitions.Def_ModularCurve_ModuliPlace
public import Definitions.Def_WeierstrassCurve_PointChart
public import Definitions.Def_ModularCurve_TateSlots
public import Definitions.Def_ModularCurve_KatzLevelPCusps
public import P2M.Sol.S_ModularCurve_FullLevel_mem_integers_and_cuspRegular_qExpand_jq_of_dvd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
set_option maxHeartbeats 400000

open AlgebraicCurve ModularCurve ModularCurve.FullLevel IsLocalRing CongruenceSubgroup
open WeierstrassCurve.DrinfeldGlobal WeierstrassProjModel
open scoped MatrixGroups Classical

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

theorem ModularCurve.FullLevel.mem_integers_and_cuspRegular_qExpand_jq_of_dvd
    (M' : ℕ) [NeZero M']
    (A : ValuationSubring (AlgebraicClosure ℚ))
    (R₀ : ConstantReduction A ↥(modularFunctionFieldBar M') (modularFunctionFieldC (ResidueField A) M'))
    (hR₀ : ∀ (y : LaurentSeries ↥A) (hy : coeffMap A.subtype y ∈ modularFunctionFieldBar M'),
      ∃ h : (⟨coeffMap A.subtype y, hy⟩ : ↥(modularFunctionFieldBar M')) ∈ R₀.integers,
        ((R₀.residue ⟨_, h⟩ : modularFunctionFieldC (ResidueField A) M') : LaurentSeries (ResidueField A)) =
          coeffMap (IsLocalRing.residue ↥A) y)
    (d : ℕ) [NeZero d] (hd : d ∣ M') :
    (⟨coeffEmb (AlgebraicClosure ℚ) (ModularCurve.qExpand ℚ d ModularCurve.jq),
        coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (ModularCurve.jqd_mem_full M' hd)⟩ :
        ↥(modularFunctionFieldBar M')) ∈ R₀.integers ∧
    (∀ P : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar M'),
      0 ≤ P.ord ((⟨coeffEmb (AlgebraicClosure ℚ) jq,
        coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularFunctionField_le_full M' (jq_mem M'))⟩ :
        ↥(modularFunctionFieldBar M')) : ↥(modularFunctionFieldBar M')) →
      0 ≤ P.ord ((⟨coeffEmb (AlgebraicClosure ℚ) (ModularCurve.qExpand ℚ d ModularCurve.jq),
        coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (ModularCurve.jqd_mem_full M' hd)⟩ :
        ↥(modularFunctionFieldBar M')) : ↥(modularFunctionFieldBar M'))) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_FullLevel_mem_integers_and_cuspRegular_qExpand_jq_of_dvd.solution
