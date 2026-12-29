module
public import Definitions.Def_ModularCurve_FullLevelSemistableCovering
public import Definitions.Def_ModularCurve_SupersingularNodePlaces
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import Definitions.Def_AlgebraicCurve_ResidueDiscs
public import Definitions.Def_ModularCurve_PlaceWidthChar
public import Definitions.Def_ModularCurve_FullLevelSemistableCoveringW2
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import P2M.Sol.S_ModularCurve_FullLevel_xHFunctionField_levelH_le_of_prime_and_jq_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
set_option maxHeartbeats 400000

open AlgebraicCurve ModularCurve ModularCurve.FullLevel IsLocalRing CongruenceSubgroup
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

theorem ModularCurve.FullLevel.xHFunctionField_levelH_le_of_prime_and_jq_mem
    (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M'] (ℓ' : ℕ) [Fact ℓ'.Prime] (hℓ'q : ℓ' ≠ q) :
    ModularCurve.xHFunctionField (ℓ' ^ 2 * M') (ModularCurve.FullLevel.levelH ℓ' M') ≤
        ModularCurve.xHFunctionField ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M') ∧
      ModularCurve.jq ∈ ModularCurve.xHFunctionField (ℓ' ^ 2 * M') (ModularCurve.FullLevel.levelH ℓ' M') := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_FullLevel_xHFunctionField_levelH_le_of_prime_and_jq_mem.solution
