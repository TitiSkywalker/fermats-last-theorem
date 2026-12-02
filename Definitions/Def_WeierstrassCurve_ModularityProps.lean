import Mathlib.NumberTheory.FLT.Basic
import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
import Mathlib.Algebra.Algebra.Basic
import Definitions.Def_EllipticCurve_FrobeniusTrace
import Definitions.Def_FLTPrelim_GaloisRep
import Definitions.Def_FLTPrelim_ModularRep
import Definitions.Def_FLTPrelim_Modularity

set_option autoImplicit false

open WeierstrassCurve WeierstrassCurve.Affine.Point

open scoped CongruenceSubgroup

noncomputable section

namespace WeierstrassCurve

open CuspForm ModularFormClass

noncomputable local instance instDecEqQbarNo2Assembly :
    DecidableEq (AlgebraicClosure ℚ) := Classical.decEq _

end WeierstrassCurve

end
