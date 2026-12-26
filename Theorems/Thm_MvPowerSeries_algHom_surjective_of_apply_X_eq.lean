module
public import Mathlib.RingTheory.MvPowerSeries.Inverse
public import Mathlib.RingTheory.AdicCompletion.Noetherian
public import P2M.Util
public import P2M.Sol.S_MvPowerSeries_algHom_surjective_of_apply_X_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w
theorem MvPowerSeries.algHom_surjective_of_apply_X_eq {σ : Type u} {𝒪 : Type v} {A : Type w} [Finite σ] [CommRing 𝒪] [CommRing A] [Algebra 𝒪 A] [IsLocalRing A] [IsNoetherianRing A] (φ : MvPowerSeries σ 𝒪 →ₐ[𝒪] A) (a : σ → A) (hφ : ∀ i, φ (MvPowerSeries.X i) = a i) (ha : ∀ i, a i ∈ IsLocalRing.maximalIdeal A) (h𝒪 : Function.Surjective (⇑(Ideal.Quotient.mk (Ideal.span (Set.range a))) ∘ ⇑(algebraMap 𝒪 A))) : Function.Surjective φ := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_algHom_surjective_of_apply_X_eq.solution
