module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelMap
public import Definitions.Def_NumberField_LevelArithmeticModP
public import Definitions.Def_NumberField_SelmerRepModP
public import Definitions.Def_NumberField_KummerCharacter
public import P2M.Util
public import P2M.Sol.S_NumberField_LevelArith_kummerChar_isLevelConstant_iff_forall_dvd_valuation
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
open CategoryTheory MonoidalCategory Module groupCohomology ExtCitation NumberField.LevelArith IsDedekindDomain
open scoped Classical NumberField NumberField.LevelArith

theorem NumberField.LevelArith.kummerChar_isLevelConstant_iff_forall_dvd_valuation
    (p : ℕ) [Fact p.Prime] (S : Finset Nat.Primes) (hpS : pPrime p ∈ S) (ζ : AlgebraicClosure ℚ) (hζ : IsPrimitiveRoot ζ p)
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ ↥F] (hF : F.IsUnramifiedOutside S) (hζF : ζ ∈ F) (x : (↥F)ˣ) :
    (∃ F' : IntermediateField ℚ (AlgebraicClosure ℚ), F'.IsUnramifiedOutside S ∧
        ∀ σ : ↥F.fixingSubgroup, (σ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) ∈ F'.fixingSubgroup → kummerChar p ζ hζ F x σ = 0) ↔
      ∀ w : IsDedekindDomain.HeightOneSpectrum (𝓞 ↥F), w ∉ placesOverPrimes ↥F (S : Set Nat.Primes) →
        (p : ℤ) ∣ Multiplicative.toAdd (w.valuationOfNeZero x) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_LevelArith_kummerChar_isLevelConstant_iff_forall_dvd_valuation.solution
