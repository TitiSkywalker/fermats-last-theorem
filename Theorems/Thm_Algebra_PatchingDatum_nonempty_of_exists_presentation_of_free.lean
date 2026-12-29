module
public import Definitions.Def_Algebra_PatchingDatum
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
public import Mathlib.RingTheory.AdicCompletion.Basic
public import Mathlib.LinearAlgebra.FreeModule.Basic
public import Mathlib.RingTheory.Finiteness.Defs
public import P2M.Util
public import P2M.Sol.S_Algebra_PatchingDatum_nonempty_of_exists_presentation_of_free
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u
theorem Algebra.PatchingDatum.nonempty_of_exists_presentation_of_free
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    [IsAdicComplete (IsLocalRing.maximalIdeal 𝒪) 𝒪]
    (ℓ : ℕ) {r : ℕ} {R : Type} [CommRing R] [Algebra 𝒪 R] [Module.Finite 𝒪 R] [Module.Free 𝒪 R]
    (hCI : ∃ f : Fin r → MvPowerSeries (Fin r) 𝒪,
      Nonempty ((MvPowerSeries (Fin r) 𝒪 ⧸ Ideal.span (Set.range f)) ≃ₐ[𝒪] R))
    (M : Type) [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M] :
    Nonempty (Algebra.PatchingDatum 𝒪 ℓ r R M) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_PatchingDatum_nonempty_of_exists_presentation_of_free.solution
