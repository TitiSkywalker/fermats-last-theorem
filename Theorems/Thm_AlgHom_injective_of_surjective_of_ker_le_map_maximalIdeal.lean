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
public import P2M.Sol.S_AlgHom_injective_of_surjective_of_ker_le_map_maximalIdeal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w x
theorem AlgHom.injective_of_surjective_of_ker_le_map_maximalIdeal
    {𝒪 : Type u} {A : Type v} {B : Type w} [CommRing 𝒪] [IsLocalRing 𝒪]
    [CommRing A] [Algebra 𝒪 A] [IsLocalRing A] [IsNoetherianRing A] [IsLocalHom (algebraMap 𝒪 A)]
    [CommRing B] [Algebra 𝒪 B] [Module.Free 𝒪 B]
    (f : A →ₐ[𝒪] B) (hf : Function.Surjective f)
    (hker : RingHom.ker f ≤ (IsLocalRing.maximalIdeal 𝒪).map (algebraMap 𝒪 A)) :
    Function.Injective f := by p2m_exact_reverting @_root_.P2MW.S_AlgHom_injective_of_surjective_of_ker_le_map_maximalIdeal.solution
