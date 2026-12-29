module
public import Mathlib.NumberTheory.FLT.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.Algebra.Algebra.Basic
public import Definitions.Def_EllipticCurve_FrobeniusTrace
public import Definitions.Def_FLTPrelim_ModularRep
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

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
