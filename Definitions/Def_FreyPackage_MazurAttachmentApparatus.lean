module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_FreyPackage_LevelRaising
public import Definitions.Def_FreyPackage_GaloisRep
public import Definitions.Def_GaloisRep_GlobalUnramifiedAt
public import Definitions.Def_ModularCurve_HeckeModule
public import Definitions.Def_ModularCurve_HeckeInputsAll
public import Definitions.Def_ModularCurve_MazurPrincipleCore
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

namespace FreyPackage

open ModularCurve
open scoped CongruenceSubgroup

structure EigenformIdealData (P : FreyPackage) (M : ℕ) (g : CuspForm (CongruenceSubgroup.Gamma0 M) 2)
    (𝔪 : Ideal HeckeAlg) : Prop where
  hmax : 𝔪.IsMaximal
  hpmem : ((P.p : ℕ) : HeckeAlg) ∈ 𝔪
  heis : ¬ IsEventuallyEisenstein 𝔪
  heigen : ∀ (ℓ : Nat.Primes) (b : ℤ), (algebraMap ℤ ℂ b = ModularFormClass.qCoeff g ℓ) →
    heckeGen ℓ - MvPolynomial.C b ∈ 𝔪

def IdealGoodPrimeCurveCongruence (p M : ℕ) (W : WeierstrassCurve ℤ) (𝔪 : Ideal HeckeAlg) : Prop :=
  ∀ (ℓ : ℕ) (hℓ : ℓ.Prime), W.IsGoodPrimeFor ℓ → ¬ ℓ ∣ M → ℓ ≠ p →
    heckeGen ⟨ℓ, hℓ⟩ - MvPolynomial.C (W.apOfModel ℓ : ℤ) ∈ 𝔪

end FreyPackage

end
