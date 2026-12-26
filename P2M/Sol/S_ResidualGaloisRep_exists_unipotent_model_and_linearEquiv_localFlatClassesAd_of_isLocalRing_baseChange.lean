module
public import Mathlib
public import Definitions.Def_GaloisRep_AdZero
public import Definitions.Def_GroupCohomology_TangentSpace
public import Definitions.Def_ExtEndgame_ProductionDatum
public import Definitions.Def_GaloisRep_LocalFlatClasses
public import Definitions.Def_HopfAlgebra_CartierDual
public import Theorems.Thm_ResidualGaloisRep_exists_dualTwist_linearEquiv_dual
public import Theorems.Thm_ResidualGaloisRep_exists_unipotent_model_dualTwist_of_isLocalRing_baseChange
public import Theorems.Thm_ResidualGaloisRep_finrank_invariants_adRep_eq_of_dualTwist
public import Theorems.Thm_ResidualGaloisRep_nonempty_localFlatClassesAd_linearEquiv_of_dualTwist
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ResidualGaloisRep_exists_unipotent_model_and_linearEquiv_localFlatClassesAd_of_isLocalRing_baseChange

set_option autoImplicit false
set_option maxHeartbeats 800000

open CategoryTheory groupCohomology TrivSqZeroExt ExtCitation

theorem solution
    {k : Type} [Field k] [Finite k] (p : ℕ) [Fact p.Prime] (hp2 : p ≠ 2) [CharP k p]
    [Algebra ℤ_[p] (ZMod p)] (hker : RingHom.ker (algebraMap ℤ_[p] (ZMod p)) = Ideal.span {(p : ℤ_[p])})
    (ρbar : ResidualGaloisRep k)
    (hconn : ∃ (H : Type) (_ : CommRing H) (_ : HopfAlgebra ℤ_[p] H),
      Module.Finite ℤ_[p] H ∧ Module.Flat ℤ_[p] H ∧ Coalgebra.IsCocomm ℤ_[p] H ∧
      IsLocalRing (TensorProduct ℤ_[p] (ZMod p) H) ∧
      ∃ e : WithConv (H →ₐ[ℤ_[p]] PadicAlgCl p) ≃ ρbar.V × ρbar.V,
        (∀ f g, e (f * g) = e f + e g) ∧
        ∀ (σ : primeLocalGaloisGroup (pPrime p)) (f g : WithConv (H →ₐ[ℤ_[p]] PadicAlgCl p)),
          (∀ h : H, g h = ResidualGaloisRep.localAut p σ (f h)) →
            e g = ρbar.dualLiftModuleActAd p 0 σ (e f)) :
    ∃ ρbar' : ResidualGaloisRep k,
      (∃ (H : Type) (_ : CommRing H) (_ : HopfAlgebra ℤ_[p] H),
      Module.Finite ℤ_[p] H ∧ Module.Flat ℤ_[p] H ∧ Coalgebra.IsCocomm ℤ_[p] H ∧
      IsLocalRing (CartierDual (ZMod p) (TensorProduct ℤ_[p] (ZMod p) H)) ∧
      ∃ e : WithConv (H →ₐ[ℤ_[p]] PadicAlgCl p) ≃ ρbar'.V × ρbar'.V,
        (∀ f g, e (f * g) = e f + e g) ∧
        ∀ (σ : primeLocalGaloisGroup (pPrime p)) (f g : WithConv (H →ₐ[ℤ_[p]] PadicAlgCl p)),
          (∀ h : H, g h = ResidualGaloisRep.localAut p σ (f h)) →
            e g = ρbar'.dualLiftModuleActAd p 0 σ (e f)) ∧
      Nonempty ((ρbar.localFlatClassesAd p) ≃ₗ[k] (ρbar'.localFlatClassesAd p)) ∧
      Module.finrank k (Rep.res (primeLocalToGlobal (pPrime p)) (Rep.of ρbar.adRep)).ρ.invariants =
        Module.finrank k (Rep.res (primeLocalToGlobal (pPrime p)) (Rep.of ρbar'.adRep)).ρ.invariants := by
  obtain ⟨ρbar', η, hη⟩ := ResidualGaloisRep.exists_dualTwist_linearEquiv_dual p ρbar
  exact ⟨ρbar',
    ResidualGaloisRep.exists_unipotent_model_dualTwist_of_isLocalRing_baseChange p hp2 hker ρbar hconn ρbar' η hη,
    ResidualGaloisRep.nonempty_localFlatClassesAd_linearEquiv_of_dualTwist p hp2 hker ρbar ρbar' η hη,
    ResidualGaloisRep.finrank_invariants_adRep_eq_of_dualTwist p ρbar ρbar' η hη⟩
