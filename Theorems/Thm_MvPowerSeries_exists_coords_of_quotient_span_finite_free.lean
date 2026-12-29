module
public import Definitions.Def_Algebra_PatchingDatum
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
public import Mathlib.RingTheory.AdicCompletion.Basic
public import Mathlib.LinearAlgebra.FreeModule.Basic
public import Mathlib.RingTheory.Finiteness.Defs
public import P2M.Util
public import P2M.Sol.S_MvPowerSeries_exists_coords_of_quotient_span_finite_free
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u
theorem MvPowerSeries.exists_coords_of_quotient_span_finite_free
    {𝒪 : Type u} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    [IsAdicComplete (IsLocalRing.maximalIdeal 𝒪) 𝒪]
    {r : ℕ} (f : Fin r → MvPowerSeries (Fin r) 𝒪)
    [Module.Finite 𝒪 (MvPowerSeries (Fin r) 𝒪 ⧸ Ideal.span (Set.range f))]
    [Module.Free 𝒪 (MvPowerSeries (Fin r) 𝒪 ⧸ Ideal.span (Set.range f))]
    (φ : MvPowerSeries (Fin r) 𝒪 →ₐ[𝒪] MvPowerSeries (Fin r) 𝒪) (hφ : ∀ i, φ (MvPowerSeries.X i) = f i) :
    ∃ (e : ℕ) (β : Fin e → MvPowerSeries (Fin r) 𝒪),
      (∀ x : MvPowerSeries (Fin r) 𝒪, ∃ c : Fin e → MvPowerSeries (Fin r) 𝒪, x = ∑ j, φ (c j) * β j) ∧
      (∀ c : Fin e → MvPowerSeries (Fin r) 𝒪, ∑ j, φ (c j) * β j = 0 → ∀ j, c j = 0) := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_exists_coords_of_quotient_span_finite_free.solution
