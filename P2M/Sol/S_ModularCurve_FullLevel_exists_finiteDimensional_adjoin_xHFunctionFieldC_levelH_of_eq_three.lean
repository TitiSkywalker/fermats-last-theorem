import Mathlib
import Definitions.Def_ModularCurve_FullLevelJacobian
import Definitions.Def_ModularCurve_JZeroSemistableSpecialization
import Definitions.Def_AlgebraicCurve_GluedPic0Functoriality
import Definitions.Def_CuspidalType_IsCuspidalOfType
import Definitions.Def_HeckeGalois_EichlerShimura
import Definitions.Def_ModularCurve_ComponentGroup
import Definitions.Def_ModularCurve_JqCoeff
import Definitions.Def_ModularCurve_XHOperators
import Definitions.Def_WeierstrassCurve_ReductionMap
import Theorems.Thm_ModularCurve_coeff_jqModC_neg_one
import Theorems.Thm_ModularCurve_coeff_jqModC_pow_of_lt
import Theorems.Thm_ModularCurve_transcendental_jqModC
import Definitions.Def_CuspForm_HeckeOperatorFormsGammaH
import Definitions.Def_ValuationSubring_ReduceAt
import Theorems.Thm_ModularCurve_exists_transcendental_finiteDimensional_qExpFunctionFieldC_of_isAlgClosed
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
