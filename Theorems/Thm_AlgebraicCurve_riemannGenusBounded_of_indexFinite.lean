module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import Definitions.Def_AlgebraicCurve_DivisorPushPull
public import Definitions.Def_AlgebraicCurve_Repartitions
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicCurve_AdelicIndex
public import Definitions.Def_AlgebraicCurve_PoleDivisorPackage
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_riemannGenusBounded_of_indexFinite
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

namespace AlgebraicCurve
theorem riemannGenusBounded_of_indexFinite {K : Type*} {F : Type*} [Field K] [Field F] [Algebra K F] [IsCurveOver K F] [Nonempty (Place K F)]
    [FiniteDimensional K (LSpace (0 : Divisor K F))]
    (hfin : IndexOfSpecialtyFinite K F) :
    RiemannGenusBounded K F := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_riemannGenusBounded_of_indexFinite.solution
end AlgebraicCurve
