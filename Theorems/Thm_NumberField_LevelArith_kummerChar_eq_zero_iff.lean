module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelMap
public import Definitions.Def_NumberField_LevelArithmeticModP
public import Definitions.Def_NumberField_SelmerRepModP
public import Definitions.Def_NumberField_KummerCharacter
public import P2M.Util
public import P2M.Sol.S_NumberField_LevelArith_kummerChar_eq_zero_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
open CategoryTheory MonoidalCategory Module groupCohomology ExtCitation NumberField.LevelArith IsDedekindDomain
open scoped Classical NumberField NumberField.LevelArith

theorem NumberField.LevelArith.kummerChar_eq_zero_iff
    (p : ℕ) [Fact p.Prime] (ζ : AlgebraicClosure ℚ) (hζ : IsPrimitiveRoot ζ p)
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) (hζF : ζ ∈ F) (x : (↥F)ˣ) :
    (∀ σ : ↥F.fixingSubgroup, kummerChar p ζ hζ F x σ = 0) ↔ x ∈ (powMonoidHom p : (↥F)ˣ →* (↥F)ˣ).range := by p2m_exact_reverting @_root_.P2MW.S_NumberField_LevelArith_kummerChar_eq_zero_iff.solution
