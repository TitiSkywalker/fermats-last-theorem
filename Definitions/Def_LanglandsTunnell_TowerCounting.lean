module
public import Definitions.Def_TaylorWiles_Primes
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.RingTheory.AdicCompletion.Basic
import Mathlib.RingTheory.DedekindDomain.Ideal.Lemmas
import Mathlib.RingTheory.LocalRing.ResidueField.Instances
import Mathlib.RingTheory.Valuation.Integers
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

namespace LanglandsTunnell

open NumberField Ideal FrobeniusDensity

variable {L : Type*} [Field L] [NumberField L] [IsGalois ℚ L]

open scoped Classical in

private noncomputable def labelledCount (σ : L ≃ₐ[ℚ] L) (S₀ : Finset ℕ) (m : Fin 8) (ℓ : ℕ) : ℕ :=
  if ℓ ∈ S₀ then 0 else
  if hℓ : ℓ.Prime then
    {𝔮 ∈ (ratPrimeIdeal ℓ).primesOver
          (𝓞 (FixedPoints.intermediateField
              (Subgroup.zpowers σ) : IntermediateField ℚ L)) |
      Nat.card ((𝓞 (FixedPoints.intermediateField
          (Subgroup.zpowers σ) : IntermediateField ℚ L)) ⧸ 𝔮) = ℓ ∧
      ∃ (Q : Ideal (𝓞 L)) (_ : Q.IsPrime) (_ : Q.LiesOver 𝔮)
        (_ : Q.LiesOver (ratPrimeIdeal ℓ)) (_ : Q.inertia (L ≃ₐ[ℚ] L) = ⊥),
        haveI : Finite ((𝓞 L) ⧸ Q) :=
          finite_quotient_of_ne_bot (ne_bot_of_liesOver_ratPrimeIdeal hℓ)
        arithFrobAt ℤ (L ≃ₐ[ℚ] L) Q = σ ^ (m : ℕ)}.ncard
  else 0

open scoped Classical in

noncomputable def classIndicator (σ : L ≃ₐ[ℚ] L) (ℓ : ℕ) : ℕ :=
  if ∃ _ : ℓ.Prime, ∃ (Q : Ideal (𝓞 L)) (_ : Q.IsPrime) (_ : Q.LiesOver (ratPrimeIdeal ℓ))
        (_ : Q.inertia (L ≃ₐ[ℚ] L) = ⊥),
      haveI : Finite ((𝓞 L) ⧸ Q) :=
        finite_quotient_of_ne_bot (ne_bot_of_liesOver_ratPrimeIdeal ‹ℓ.Prime›)
      IsConj σ (arithFrobAt ℤ (L ≃ₐ[ℚ] L) Q)
  then 1 else 0

theorem classIndicator_le_one (σ : L ≃ₐ[ℚ] L) (ℓ : ℕ) : classIndicator σ ℓ ≤ 1 := by
  unfold classIndicator; split <;> simp

end LanglandsTunnell
