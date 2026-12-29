module
public import Mathlib
public import Definitions.Def_ArtinL_Abelian
public import Definitions.Def_Mathlib_RingTheory_Valuation_UpperRamificationGroup
public import P2M.Util
public import P2M.Sol.S_ArtinL_Abelian_forall_mem_upperRamificationGroup_apply_eq_one_iff_swanConductor_lt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField IsDedekindDomain

universe u v

theorem ArtinL.Abelian.forall_mem_upperRamificationGroup_apply_eq_one_iff_swanConductor_lt
    (K : Type u) (M : Type v) [Field K] [NumberField K] [Field M] [NumberField M] [Algebra K M]
    [IsGalois K M] (ψ : (M ≃ₐ[K] M) →* ℂˣ) (v : HeightOneSpectrum (𝓞 K))
    (hram : ¬ ArtinL.Abelian.IsUnramifiedAt ψ v) (u : ℚ) (hu : 0 ≤ u) :
    (∀ σ ∈ ValuationSubring.upperRamificationGroup K (((⟨LanglandsTunnell.P2.Artin.primeAbove K M v, inferInstance, LanglandsTunnell.P2.Artin.primeAbove_ne_bot K M v⟩ :
          HeightOneSpectrum (𝓞 M)).valuation M).valuationSubring) u,
        ψ ((σ : ↥((((⟨LanglandsTunnell.P2.Artin.primeAbove K M v, inferInstance, LanglandsTunnell.P2.Artin.primeAbove_ne_bot K M v⟩ :
          HeightOneSpectrum (𝓞 M)).valuation M).valuationSubring).decompositionSubgroup K)) : M ≃ₐ[K] M) = 1) ↔
      ArtinL.Abelian.swanConductor ψ v < u := by p2m_exact_reverting @_root_.P2MW.S_ArtinL_Abelian_forall_mem_upperRamificationGroup_apply_eq_one_iff_swanConductor_lt.solution
