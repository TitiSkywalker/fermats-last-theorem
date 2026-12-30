module
public import Definitions.Def_PrimeNormIndex_AdmissibleExpAt
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

open IsDedekindDomain
open LanglandsTunnell.P2.Artin

namespace NumberField.NormIndex

variable (K L : Type*) [Field K] [NumberField K] [Field L] [Algebra K L]

def admissibleExpOfDegree (n : ℕ) (v : HeightOneSpectrum (𝓞 K)) : ℕ :=
  1 + ∑ p ∈ n.primeFactors,
    (n.factorization p + 1) * Ideal.ramificationIdx' (Ideal.span {(p : ℤ)}) v.asIdeal

def IsAdmissibleModulusOfDegree (n : ℕ) (𝔣 : Ideal (𝓞 K)) : Prop :=
  𝔣 ≠ ⊥ ∧ ∀ v : HeightOneSpectrum (𝓞 K),
    (primeAbove K L v).inertia (L ≃ₐ[K] L) ≠ ⊥ → v.asIdeal ^ admissibleExpOfDegree K n v ∣ 𝔣

omit [NumberField K] in

theorem admissibleExpOfDegree_finrank (v : HeightOneSpectrum (𝓞 K)) :
    admissibleExpOfDegree K (Module.finrank K L) v =
      (1 + ∑ p ∈ (Module.finrank K L).primeFactors,
        ((Module.finrank K L).factorization p + 1) *
          Ideal.ramificationIdx' (Ideal.span {(p : ℤ)}) v.asIdeal : ℕ) :=
  rfl

omit [NumberField K] in

theorem admissibleExpOfDegree_eq_admissibleExpAt {ℓ : ℕ} (hℓ : ℓ.Prime)
    (v : HeightOneSpectrum (𝓞 K)) :
    admissibleExpOfDegree K ℓ v = PrimeNormIndex.admissibleExpAt K ℓ v := by
  unfold admissibleExpOfDegree PrimeNormIndex.admissibleExpAt
  rw [hℓ.primeFactors, Finset.sum_singleton, hℓ.factorization_self]
  omega

theorem isAdmissibleModulusOfDegree_iff_at {ℓ : ℕ} (hℓ : ℓ.Prime) (𝔣 : Ideal (𝓞 K)) :
    IsAdmissibleModulusOfDegree K L ℓ 𝔣 ↔ PrimeNormIndex.IsAdmissibleModulusAt K L ℓ 𝔣 := by
  unfold IsAdmissibleModulusOfDegree PrimeNormIndex.IsAdmissibleModulusAt
  simp only [admissibleExpOfDegree_eq_admissibleExpAt K hℓ]

end NumberField.NormIndex

end
