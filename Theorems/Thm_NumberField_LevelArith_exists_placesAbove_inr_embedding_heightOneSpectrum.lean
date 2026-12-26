module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelMap
public import Definitions.Def_NumberField_LevelArithmeticModP
public import Definitions.Def_NumberField_PlaceTransport
public import P2M.Util
public import P2M.Sol.S_NumberField_LevelArith_exists_placesAbove_inr_embedding_heightOneSpectrum
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] AlgebraicClosure.Rat.isGalois

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
open CategoryTheory MonoidalCategory Module groupCohomology ExtCitation NumberField.LevelArith IsDedekindDomain
open scoped Classical NumberField.LevelArith NumberField.PlaceTransport NumberField Pointwise

theorem NumberField.LevelArith.exists_placesAbove_inr_embedding_heightOneSpectrum
    (K L : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ ↥K] [FiniteDimensional ℚ ↥L]
    (hKL : K ≤ L) [Normal ↥K ↥(levelField K L hKL)] (hnorm : IsNormalLevel K L) (S : Finset Nat.Primes) (q : ↥S) :
    ∃ e : placesAbove L S (Sum.inr q) → IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers ↥(levelField K L hKL)),
      Function.Injective e ∧
      Set.range e = {w | ((((q : Nat.Primes) : ℕ) : NumberField.RingOfIntegers ↥(levelField K L hKL))) ∈ w.asIdeal} ∧
      ∀ (γ : ↥K.fixingSubgroup) (x : placesAbove L S (Sum.inr q)),
        e ((orbitQuotientAction K L hnorm ((AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) ⧸ (extArithLoc S (Sum.inr q)).range)).smul γ x) =
          levelGal K L hKL γ • e x := by p2m_exact_reverting @_root_.P2MW.S_NumberField_LevelArith_exists_placesAbove_inr_embedding_heightOneSpectrum.solution
