module
public import Mathlib.RingTheory.Ideal.Cotangent
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
public import Mathlib.RingTheory.MvPowerSeries.Basic
public import Mathlib.RingTheory.AdicCompletion.Basic
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.RingTheory.LocalRing.ResidueField.Defs
public import Mathlib.RingTheory.TensorProduct.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import P2M.Util
public import P2M.Sol.S_Algebra_exists_presentation_of_residueField
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w x
theorem Algebra.exists_presentation_of_residueField
    {𝒪 : Type u} {T : Type w} [CommRing 𝒪] [IsLocalRing 𝒪] [IsNoetherianRing 𝒪]
    [IsAdicComplete (IsLocalRing.maximalIdeal 𝒪) 𝒪]
    [CommRing T] [Algebra 𝒪 T] [Module.Finite 𝒪 T] [Module.Free 𝒪 T]
    (hk : ∃ (n : ℕ) (g : Fin n → MvPowerSeries (Fin n) (IsLocalRing.ResidueField 𝒪)),
      Nonempty ((MvPowerSeries (Fin n) (IsLocalRing.ResidueField 𝒪) ⧸ Ideal.span (Set.range g)) ≃ₐ[𝒪]
        (T ⧸ (IsLocalRing.maximalIdeal 𝒪).map (algebraMap 𝒪 T)))) :
    ∃ (n : ℕ) (f : Fin n → MvPowerSeries (Fin n) 𝒪),
      Nonempty ((MvPowerSeries (Fin n) 𝒪 ⧸ Ideal.span (Set.range f)) ≃ₐ[𝒪] T) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_presentation_of_residueField.solution
