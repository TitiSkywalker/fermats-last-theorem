module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelMap
public import Definitions.Def_NumberField_LevelArithmeticModP
public import Definitions.Def_NumberField_SelmerRepModP
public import Definitions.Def_NumberField_SUnitsMax
public import P2M.Util
public import P2M.Sol.S_NumberField_LevelArith_sUnitsMaxRep_smooth_and_divisible
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
open CategoryTheory MonoidalCategory Module groupCohomology ExtCitation NumberField.LevelArith
open scoped Classical NumberField NumberField.LevelArith TensorProduct Pointwise

theorem NumberField.LevelArith.sUnitsMaxRep_smooth_and_divisible
    {p : ℕ} [Fact p.Prime] (S : Finset Nat.Primes) (hpS : pPrime p ∈ S) (L : IntermediateField ℚ (AlgebraicClosure ℚ)) :
    (∀ a : sUnitsMaxRep S L, IsLevelConstantSr₁ L.fixingSubgroup.subtype S (fun g : ↥L.fixingSubgroup => (sUnitsMaxRep S L).ρ g a)) ∧
      ∀ x : sUnitsMaxRep S L, ∃ y : sUnitsMaxRep S L, (p : ℤ) • y = x := by p2m_exact_reverting @_root_.P2MW.S_NumberField_LevelArith_sUnitsMaxRep_smooth_and_divisible.solution
