module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import Definitions.Def_AlgebraicCurve_Repartitions
public import Definitions.Def_AlgebraicCurve_AdelicIndex
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_mem_principalRepartitions_iff_coe_mem_globalSub
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

namespace AlgebraicCurve
theorem mem_principalRepartitions_iff_coe_mem_globalSub {K F : Type*} [Field K] [Field F] [Algebra K F] {α : ↥(repartitions K F)} :
    α ∈ principalRepartitions K F ↔ (α : Place K F → F) ∈ globalSub K F := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_mem_principalRepartitions_iff_coe_mem_globalSub.solution
end AlgebraicCurve
