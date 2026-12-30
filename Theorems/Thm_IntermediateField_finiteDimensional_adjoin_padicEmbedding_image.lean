module
public import Definitions.Def_GaloisRep_CompletionBridge
public import Definitions.Def_FLTPrelim_Ramification
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IntermediateField_finiteDimensional_adjoin_padicEmbedding_image
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open scoped IntermediateField
theorem IntermediateField.finiteDimensional_adjoin_padicEmbedding_image
    (q : ℕ) [Fact q.Prime]
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ F] :
    FiniteDimensional ℚ_[q]
      (IntermediateField.adjoin ℚ_[q] (padicEmbedding q '' (F : Set (AlgebraicClosure ℚ)))) := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_finiteDimensional_adjoin_padicEmbedding_image.solution
