module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import Definitions.Def_AlgebraicCurve_DivisorPushPull
public import Definitions.Def_AlgebraicCurve_Repartitions
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicCurve_AdelicIndex
public import Definitions.Def_AlgebraicCurve_PoleDivisorPackage
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_mul_mem_lSpace_add
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

namespace AlgebraicCurve
theorem mul_mem_lSpace_add {K : Type*} {F : Type*} [Field K] [Field F] [Algebra K F] {D E : Divisor K F} {f g : F}
    (hf : f ∈ LSpace D) (hg : g ∈ LSpace E) :
    f * g ∈ LSpace (D + E) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_mul_mem_lSpace_add.solution
end AlgebraicCurve
