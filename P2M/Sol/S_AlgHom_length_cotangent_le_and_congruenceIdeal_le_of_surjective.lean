module

public import Mathlib.RingTheory.Ideal.Cotangent
public import Mathlib.RingTheory.Length
public import P2M.Util
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
public import Mathlib.RingTheory.MvPowerSeries.Basic
public import Mathlib.RingTheory.AdicCompletion.Basic
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.RingTheory.LocalRing.ResidueField.Defs
public import Mathlib.RingTheory.TensorProduct.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgHom_length_cotangent_le_and_congruenceIdeal_le_of_surjective

theorem solution
    {𝒪 : Type*} {R : Type*} {T : Type*} [CommRing 𝒪]
    [CommRing R] [Algebra 𝒪 R] [CommRing T] [Algebra 𝒪 T]
    (φ : R →ₐ[𝒪] T) (hφ : Function.Surjective φ) (πR : R →ₐ[𝒪] 𝒪) (πT : T →ₐ[𝒪] 𝒪)
    (hπ : πT.comp φ = πR) :
    Module.length 𝒪 (RingHom.ker πT).Cotangent ≤ Module.length 𝒪 (RingHom.ker πR).Cotangent ∧
      (RingHom.ker πR).annihilator.map πR ≤ (RingHom.ker πT).annihilator.map πT := by
  have hmem : ∀ r, r ∈ RingHom.ker πR ↔ φ r ∈ RingHom.ker πT := fun r => by
    rw [RingHom.mem_ker, RingHom.mem_ker, ← AlgHom.congr_fun hπ r]; rfl
  have hcomap : RingHom.ker πR ≤ (RingHom.ker πT).comap φ := fun r hr =>
    Ideal.mem_comap.mpr ((hmem r).mp hr)
  constructor
  · refine Module.length_le_of_surjective (Ideal.mapCotangent _ _ φ hcomap) ?_
    intro m
    obtain ⟨⟨t, ht⟩, rfl⟩ := (RingHom.ker πT).toCotangent_surjective m
    obtain ⟨r, rfl⟩ := hφ t
    exact ⟨(RingHom.ker πR).toCotangent ⟨r, (hmem r).mpr ht⟩, by simp⟩
  · refine Ideal.map_le_iff_le_comap.mpr fun x hx => ?_
    rw [Ideal.mem_comap, show πR x = πT (φ x) from (AlgHom.congr_fun hπ x).symm]
    refine Ideal.mem_map_of_mem _ ?_
    rw [Submodule.mem_annihilator] at hx ⊢
    intro t ht
    obtain ⟨r, rfl⟩ := hφ t
    rw [smul_eq_mul, ← map_mul, ← smul_eq_mul, hx r ((hmem r).mpr ht), map_zero]

end S_AlgHom_length_cotangent_le_and_congruenceIdeal_le_of_surjective
end P2MW
end

-- merged from Theorems/Thm_AlgHom_length_cotangent_le_and_congruenceIdeal_le_of_surjective.lean
section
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

end
