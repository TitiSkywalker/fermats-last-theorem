module
public import Mathlib
public import Definitions.Def_GaloisRep_CompletionBridge
public import Definitions.Def_GaloisRep_ComplexConjugation
public import Definitions.Def_NumberField_PlaceDecompositionAction
public import Definitions.Def_NumberField_ArchimedeanIdeleModule
public import Definitions.Def_GroupCohomology_GaloisUnitsInflation
public import Definitions.Def_GroupCohomology_ContinuousH1
public import P2M.Util
public import P2M.Sol.S_NumberField_PlaceDecomp_exists_forall_mem_asIdeal_iff_norm_padicEmbedding_lt_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
open CategoryTheory NumberField IsDedekindDomain ExtCitation
open scoped NumberField.PlaceDecomp NumberField.InfPlaceDecomp

theorem NumberField.PlaceDecomp.exists_forall_mem_asIdeal_iff_norm_padicEmbedding_lt_one
    (q : ℕ) [Fact q.Prime]
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [NumberField ↥F] [IsGalois ℚ ↥F]
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    ∃ w : HeightOneSpectrum (𝓞 ↥F),
      (∀ x : 𝓞 ↥F, x ∈ w.asIdeal ↔ ‖padicEmbedding q (σ ((x : ↥F) : AlgebraicClosure ℚ))‖ < 1) ∧ ((q : ℕ) : 𝓞 ↥F) ∈ w.asIdeal := by p2m_exact_reverting @_root_.P2MW.S_NumberField_PlaceDecomp_exists_forall_mem_asIdeal_iff_norm_padicEmbedding_lt_one.solution
