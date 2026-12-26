module
public import Mathlib
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_exists_isHomogeneousVBasis_of_isSpecial_of_free
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_exists_isHomogeneousVBasis_of_isSpecial_field
attribute [-simp] MvPowerSeries.blockPermEmbed_apply

set_option autoImplicit false

universe u

theorem solution
    (p : ℕ) [Fact p.Prime] {K : Type u} [Field K] [CharP K p] (j : CerednikDrinfeld.Zp2 p →+* K)
    (X : CerednikDrinfeld.FormalODModule p K) (hX : X.IsSpecial j) :
    ∃ γ : Fin 2 → MvFormalGroup.CartierModule p X.F, X.IsHomogeneousVBasis j γ := by
  exact CerednikDrinfeld.FormalODModule.exists_isHomogeneousVBasis_of_isSpecial_of_free p j X hX
    inferInstance inferInstance
