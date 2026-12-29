module
public import Mathlib
public import Definitions.Def_ModularCurve_FullLevelSemistableCovering
public import Definitions.Def_ModularCurve_SupersingularNodePlaces
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import Definitions.Def_GaloisRep_TameCharacter
public import Definitions.Def_AlgebraicCurve_ResidueDiscs
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import Definitions.Def_CuspForm_HeckeOperatorFormsGammaH
public import Definitions.Def_ValuationSubring_ReduceAt
public import Theorems.Thm_ModularCurve_exists_transcendental_finiteDimensional_qExpFunctionFieldC_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_FullLevel_exists_finiteDimensional_adjoin_xHFunctionFieldC_levelH_of_eq_three
attribute [-simp] ModularCurve.qExpandAlgHomC_apply

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry AlgebraicCurve ModularCurve ModularCurve.FullLevel IsLocalRing CongruenceSubgroup
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 3200000 in

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 3200000 in
theorem solution
    (q : ℕ) [Fact q.Prime] (hq3 : q = 3) (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime q) :
    ∃ t : ↥(xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')),
      FiniteDimensional ↥(IntermediateField.adjoin (ResidueField A) ({t} : Set ↥(xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')))) ↥(xHFunctionFieldC (ResidueField A) (q ^ 2 * M') (levelH q M')) := by
  haveI : IsAlgClosed (ResidueField ↥A) := inferInstance
  haveI : (CohCarrier.GammaH (q ^ 2 * M') (levelH q M')).FiniteIndex := inferInstance
  obtain ⟨x, -, -, hfd⟩ :=
    ModularCurve.exists_transcendental_finiteDimensional_qExpFunctionFieldC_of_isAlgClosed (ResidueField ↥A)
      (CohCarrier.GammaH (q ^ 2 * M') (levelH q M')) (translation_mem_GammaH (q ^ 2 * M') (levelH q M'))
  exact ⟨x, hfd⟩
