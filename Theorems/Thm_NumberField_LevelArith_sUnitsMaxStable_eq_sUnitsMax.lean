module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelMap
public import Definitions.Def_NumberField_LevelArithmeticModP
public import Definitions.Def_NumberField_SelmerRepModP
public import Definitions.Def_NumberField_SUnitsMax
public import P2M.Util
public import P2M.Sol.S_NumberField_LevelArith_sUnitsMaxStable_eq_sUnitsMax
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
open CategoryTheory MonoidalCategory Module groupCohomology ExtCitation NumberField.LevelArith
open scoped Classical NumberField NumberField.LevelArith TensorProduct Pointwise

theorem NumberField.LevelArith.sUnitsMaxStable_eq_sUnitsMax
    (S : Finset Nat.Primes) (L : IntermediateField ℚ (AlgebraicClosure ℚ)) :
    sUnitsMaxStable S L = sUnitsMax S := by p2m_exact_reverting @_root_.P2MW.S_NumberField_LevelArith_sUnitsMaxStable_eq_sUnitsMax.solution
