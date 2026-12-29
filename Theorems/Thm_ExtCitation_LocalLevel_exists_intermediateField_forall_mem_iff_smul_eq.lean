module
public import Mathlib
public import Definitions.Def_ExtCitation_LocalLevelResidues
public import Definitions.Def_GroupCohomology_CyclicCarry
public import P2M.Util
public import P2M.Sol.S_ExtCitation_LocalLevel_exists_intermediateField_forall_mem_iff_smul_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
open CategoryTheory groupCohomology ExtCitation.LocalLevel

theorem ExtCitation.LocalLevel.exists_intermediateField_forall_mem_iff_smul_eq (q : ℕ) [Fact q.Prime]
    (L : IntermediateField ℚ_[q] (PadicAlgCl q)) [FiniteDimensional ℚ_[q] L]
    (G : Type) [Group G] [Finite G] [MulSemiringAction G L] [FaithfulSMul G L]
    (hG : ∀ (g : G) (x : ℚ_[q]), g • algebraMap ℚ_[q] L x = algebraMap ℚ_[q] L x) :
    ∃ (K : IntermediateField ℚ_[q] (PadicAlgCl q)) (_ : FiniteDimensional ℚ_[q] K), K ≤ L ∧
      ∀ x : L, (x : PadicAlgCl q) ∈ K ↔ ∀ g : G, g • x = x := by p2m_exact_reverting @_root_.P2MW.S_ExtCitation_LocalLevel_exists_intermediateField_forall_mem_iff_smul_eq.solution
