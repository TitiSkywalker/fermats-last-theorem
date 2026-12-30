module
public import Definitions.Def_GaloisRep_CompletionBridge
public import Definitions.Def_FLTPrelim_Ramification
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_PadicAlgCl_exists_mem_adjoin_padicEmbedding
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open scoped IntermediateField
theorem PadicAlgCl.exists_mem_adjoin_padicEmbedding
    (q : ℕ) [Fact q.Prime] (α : PadicAlgCl q) :
    ∃ b : AlgebraicClosure ℚ, α ∈ ℚ_[q]⟮padicEmbedding q b⟯ := by p2m_exact_reverting @_root_.P2MW.S_PadicAlgCl_exists_mem_adjoin_padicEmbedding.solution
