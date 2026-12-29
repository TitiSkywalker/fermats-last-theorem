module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import Definitions.Def_AlgebraicCurve_DivisorPushPull
public import Definitions.Def_AlgebraicCurve_Correspondence
public import Definitions.Def_AlgebraicCurve_CechSectionsOfDivisor
public import Definitions.Def_AlgebraicCurve_CechH1PushPull
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_traceIntegralAlong_of_separableAlong
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

namespace AlgebraicCurve
theorem traceIntegralAlong_of_separableAlong {K : Type*} {F : Type*} {F' : Type*}
    [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
    (φ : F →ₐ[K] F') (hφ : φ.toRingHom.IsIntegral) (hfin : FiniteAlong K φ) (hsep : SeparableAlong K φ) :
    TraceIntegralAlong φ hφ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_traceIntegralAlong_of_separableAlong.solution
end AlgebraicCurve
