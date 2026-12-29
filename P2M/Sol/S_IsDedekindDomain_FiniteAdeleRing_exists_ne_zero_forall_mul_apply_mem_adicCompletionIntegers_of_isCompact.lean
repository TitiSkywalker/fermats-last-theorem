module
public import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
public import Definitions.Def_NumberField_AdelicBox
public import Definitions.Def_NumberField_AdelicLevel
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsDedekindDomain_FiniteAdeleRing_exists_ne_zero_forall_mul_apply_mem_adicCompletionIntegers_of_isCompact

open IsDedekindDomain

namespace M4aP3B
namespace Rows
namespace CompactDenominator

variable (R K : Type*) [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K] [IsFractionRing R K]

theorem exists_ne_zero_forall_mul_apply_mem_adicCompletionIntegers_of_isCompact_impl
    {C : Set (FiniteAdeleRing R K)} (hC : IsCompact C) :
    ∃ s : R, s ≠ 0 ∧ ∀ y ∈ C, ∀ v : HeightOneSpectrum R,
      (algebraMap R (FiniteAdeleRing R K) s * y) v ∈ v.adicCompletionIntegers K := by
  classical
  let U : R → Set (FiniteAdeleRing R K) := fun s =>
    {y | algebraMap R (FiniteAdeleRing R K) s * y ∈ NumberField.AdelicLevel.integralFiniteAdeles R K}
  have hopen : ∀ s ∈ {s : R | s ≠ 0}, IsOpen (U s) := fun s _ =>
    (NumberField.AdelicLevel.isOpen_integralFiniteAdeles R K).preimage (continuous_const_mul _)
  have hcover : C ⊆ ⋃ s ∈ {s : R | s ≠ 0}, U s := fun y _ => by
    obtain ⟨s, hs0, hs⟩ := NumberField.AdelicBox.exists_mul_mem_integralFiniteAdeles R K y
    exact Set.mem_biUnion hs0 hs
  obtain ⟨T, hTsub, hTfin, hCT⟩ := hC.elim_finite_subcover_image hopen hcover
  refine ⟨∏ s ∈ hTfin.toFinset, s,
    Finset.prod_ne_zero_iff.mpr fun s hs => hTsub (hTfin.mem_toFinset.mp hs), fun y hy v => ?_⟩
  obtain ⟨s, hsT, hys⟩ := Set.mem_iUnion₂.mp (hCT hy)
  rw [← Finset.prod_erase_mul _ _ (hTfin.mem_toFinset.mpr hsT), map_mul, mul_assoc,
    NumberField.AdelicBox.algebraMap_mul_apply]
  exact mul_mem (NumberField.AdelicBox.algebraMap_mem_adicCompletionIntegers R K v _) (hys v)

end M4aP3B.Rows.CompactDenominator

theorem solution
    (R K : Type*) [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K] [IsFractionRing R K]
    {C : Set (IsDedekindDomain.FiniteAdeleRing R K)} (hC : IsCompact C) :
    ∃ s : R, s ≠ 0 ∧ ∀ y ∈ C, ∀ v : IsDedekindDomain.HeightOneSpectrum R,
      (algebraMap R (IsDedekindDomain.FiniteAdeleRing R K) s * y) v
        ∈ IsDedekindDomain.HeightOneSpectrum.adicCompletionIntegers K v := by
  first
    | exact M4aP3B.Rows.CompactDenominator.exists_ne_zero_forall_mul_apply_mem_adicCompletionIntegers_of_isCompact_impl R K hC
    | (apply M4aP3B.Rows.CompactDenominator.exists_ne_zero_forall_mul_apply_mem_adicCompletionIntegers_of_isCompact_impl <;> assumption)
