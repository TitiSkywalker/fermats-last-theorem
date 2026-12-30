module
public import Definitions.Def_GaloisRep_CompletionBridge
public import Definitions.Def_FLTPrelim_Ramification
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_localGaloisToGlobal_mem_fixingSubgroup_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open scoped IntermediateField
theorem localGaloisToGlobal_mem_fixingSubgroup_iff
    (q : ℕ) [Fact q.Prime]
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) (s : PadicAlgCl q ≃ₐ[ℚ_[q]] PadicAlgCl q) :
    localGaloisToGlobal q s ∈ F.fixingSubgroup ↔
      s ∈ (IntermediateField.adjoin ℚ_[q]
        (padicEmbedding q '' (F : Set (AlgebraicClosure ℚ)))).fixingSubgroup := by p2m_exact_reverting @_root_.P2MW.S_localGaloisToGlobal_mem_fixingSubgroup_iff.solution
