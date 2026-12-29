module
public import Mathlib
public import Definitions.Def_FLTPrelim_Modularity
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

namespace CuspForm

open scoped CongruenceSubgroup

variable {M : ℕ} (g : CuspForm (CongruenceSubgroup.Gamma0 M) 2)

def PrimeCoeffsIntegral : Prop :=
  ∀ ℓ : Nat.Primes, ∃ a : integralClosure ℤ ℂ, (a : ℂ) = ModularFormClass.qCoeff g ℓ

variable {g} (hint : PrimeCoeffsIntegral g)

def eigenLift (ℓ : Nat.Primes) : integralClosure ℤ ℂ := (hint ℓ).choose

theorem eigenLift_coe (ℓ : Nat.Primes) : ((eigenLift hint ℓ : integralClosure ℤ ℂ) : ℂ) = ModularFormClass.qCoeff g ℓ :=
  (hint ℓ).choose_spec

def eigenCoeffRing : Subalgebra ℤ (integralClosure ℤ ℂ) :=
  Algebra.adjoin ℤ (Set.range (eigenLift hint))

theorem eigenLift_mem_eigenCoeffRing (ℓ : Nat.Primes) : eigenLift hint ℓ ∈ eigenCoeffRing hint :=
  Algebra.subset_adjoin ⟨ℓ, rfl⟩

variable (𝔪w : Ideal (integralClosure ℤ ℂ))

end CuspForm

end
