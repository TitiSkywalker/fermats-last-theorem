module
public import Mathlib
public import Definitions.Def_EllipticCurve_PointReduction
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_reducePoint_some_eq_zero_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.reducePoint_some_eq_zero_iff
    (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    (W : WeierstrassCurve K) [W.HasGoodReduction R] {x y : K} (h : W.toAffine.Nonsingular x y) :
    WeierstrassCurve.reducePoint_alt R W (.some x y h) = .zero ↔
      ¬ IsDedekindDomain.HeightOneSpectrum.valuation K (IsDiscreteValuationRing.maximalIdeal R) x ≤ 1 := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_reducePoint_some_eq_zero_iff.solution
