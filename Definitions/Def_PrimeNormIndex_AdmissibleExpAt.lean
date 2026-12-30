module
public import Definitions.Def_LanglandsTunnell_ArtinCoreCTM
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

namespace NumberField.PrimeNormIndex

variable (K L : Type*) [Field K] [NumberField K] [Field L] [Algebra K L]

def admissibleExpAt (ℓ : ℕ) (v : HeightOneSpectrum (𝓞 K)) : ℕ :=
  2 * Ideal.ramificationIdx' (Ideal.span {(ℓ : ℤ)}) v.asIdeal + 1

def IsAdmissibleModulusAt (ℓ : ℕ) (𝔣 : Ideal (𝓞 K)) : Prop :=
  𝔣 ≠ ⊥ ∧ ∀ v : HeightOneSpectrum (𝓞 K),
    (primeAbove K L v).inertia (L ≃ₐ[K] L) ≠ ⊥ → v.asIdeal ^ admissibleExpAt K ℓ v ∣ 𝔣

omit [NumberField K] in

theorem admissibleExpAt_two_le (v : HeightOneSpectrum (𝓞 K)) :
    admissibleExpAt K 2 v ≤ admissibleExp K v := by
  unfold admissibleExpAt admissibleExp
  rw [show ((2 : ℕ) : ℤ) = (2 : ℤ) by norm_num]
  omega

theorem isAdmissibleModulusAt_two {𝔣 : Ideal (𝓞 K)} (h : IsAdmissibleModulus K L 𝔣) :
    IsAdmissibleModulusAt K L 2 𝔣 :=
  ⟨h.1, fun v hv => dvd_trans (pow_dvd_pow _ (admissibleExpAt_two_le K v)) (h.2 v hv)⟩

end NumberField.PrimeNormIndex

end
