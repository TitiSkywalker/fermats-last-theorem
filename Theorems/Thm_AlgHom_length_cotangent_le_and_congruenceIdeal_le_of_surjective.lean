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
public import P2M.Sol.S_AlgHom_length_cotangent_le_and_congruenceIdeal_le_of_surjective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w x
theorem AlgHom.length_cotangent_le_and_congruenceIdeal_le_of_surjective
    {𝒪 : Type u} {R : Type v} {T : Type w} [CommRing 𝒪]
    [CommRing R] [Algebra 𝒪 R] [CommRing T] [Algebra 𝒪 T]
    (φ : R →ₐ[𝒪] T) (hφ : Function.Surjective φ) (πR : R →ₐ[𝒪] 𝒪) (πT : T →ₐ[𝒪] 𝒪)
    (hπ : πT.comp φ = πR) :
    Module.length 𝒪 (RingHom.ker πT).Cotangent ≤ Module.length 𝒪 (RingHom.ker πR).Cotangent ∧
      (RingHom.ker πR).annihilator.map πR ≤ (RingHom.ker πT).annihilator.map πT := by p2m_exact_reverting @_root_.P2MW.S_AlgHom_length_cotangent_le_and_congruenceIdeal_le_of_surjective.solution
