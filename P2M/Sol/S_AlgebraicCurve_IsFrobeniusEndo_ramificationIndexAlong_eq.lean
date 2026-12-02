import Definitions.Def_AlgebraicCurve_FrobeniusEndo
import P2M.Util
namespace P2MW.S_AlgebraicCurve_IsFrobeniusEndo_ramificationIndexAlong_eq

open AlgebraicCurve

private theorem Place.ord_pow' {K F : Type*} [Field K] [Field F] [Algebra K F]
    (v : AlgebraicCurve.Place K F) (f : F) (n : ℕ) :
    v.ord (f ^ n) = n * v.ord f := by
  have := v.ord_zpow f (n : ℤ)
  rwa [zpow_natCast] at this

