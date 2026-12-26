module
public import Mathlib
public import Definitions.Def_GroupCohomology_LevelSubgroup
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelInflation
public import Definitions.Def_NumberField_SUnitsMax
public import Definitions.Def_NumberField_LevelArithmeticModP
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_ExtCitation_LocalLevel_FundamentalClass
public import P2M.Util
public import P2M.Sol.S_NumberField_LevelArith_ramificationIdx_eq_one_of_isUnramifiedOutside_of_under_not_mem_placesOverPrimesFinset
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option maxHeartbeats 200000
set_option synthInstance.maxHeartbeats 400000
open CategoryTheory groupCohomology ExtCitation NumberField IsDedekindDomain M4aHerbrand NumberField.LevelArith
open scoped NumberField.LevelArith NumberField.PlaceDecomp

theorem NumberField.LevelArith.ramificationIdx_eq_one_of_isUnramifiedOutside_of_under_not_mem_placesOverPrimesFinset
    (S : Finset Nat.Primes) (L F : IntermediateField ℚ (AlgebraicClosure ℚ)) (hLF : L ≤ F)
    [FiniteDimensional ℚ ↥L] [FiniteDimensional ℚ ↥F] (hF : F.IsUnramifiedOutside S)
    (w : HeightOneSpectrum (𝓞 ↥(levelField L F hLF))) (hw : w.under (𝓞 ↥L) ∉ placesOverPrimesFinset ↥L S) :
    (w.under (𝓞 ↥L)).asIdeal.ramificationIdx' w.asIdeal = 1 := by p2m_exact_reverting @_root_.P2MW.S_NumberField_LevelArith_ramificationIdx_eq_one_of_isUnramifiedOutside_of_under_not_mem_placesOverPrimesFinset.solution
