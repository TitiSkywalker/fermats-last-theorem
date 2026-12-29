module
public import Definitions.Def_GaloisRep_Flat
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
public import P2M.Util
public import P2M.Sol.S_RibetIrr_isFlatAt_of_linearEquiv_baseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instIsScalarTowerTensorProduct_definitions
attribute [-simp] closureCounit_apply genericFibreAlgHom_tmul tensorInclusion_closureComul coe_closureAntipode_apply tensorToGenericFibre_tmul tensorInclusion_tmul mem_flatClosure_iff

open scoped TensorProduct

theorem RibetIrr.isFlatAt_of_linearEquiv_baseChange
    {𝒪' : Type} [CommRing 𝒪'] [IsDomain 𝒪'] [IsDiscreteValuationRing 𝒪']
    (K : Type) [Field K] [Algebra 𝒪' K] [IsFractionRing 𝒪' K]
    (ρ₁ ρ₂ : GaloisRepAdic 𝒪') (p : ℕ)
    (e : (K ⊗[𝒪'] ρ₁.V) ≃ₗ[K] (K ⊗[𝒪'] ρ₂.V))
    (he : ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (v : K ⊗[𝒪'] ρ₁.V),
      e ((ρ₁.ρ σ).baseChange K v) = (ρ₂.ρ σ).baseChange K (e v))
    (hflat₂ : ρ₂.IsFlatAt p) :
    ρ₁.IsFlatAt p := by p2m_exact_reverting @_root_.P2MW.S_RibetIrr_isFlatAt_of_linearEquiv_baseChange.solution
