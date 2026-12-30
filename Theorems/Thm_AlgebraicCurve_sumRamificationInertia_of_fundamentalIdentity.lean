module
public import Definitions.Def_AlgebraicCurve_DivisorPushPull
public import Mathlib.RingTheory.Norm.Basic
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_sumRamificationInertia_of_fundamentalIdentity
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open AlgebraicCurve

theorem AlgebraicCurve.sumRamificationInertia_of_fundamentalIdentity
    {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F'] [Algebra F F']
    [IsScalarTower K F F'] [Algebra.IsIntegral F F'] [HasPrincipalDivisors K F']
    [FundamentalIdentity K F F']
    (hdeg : ∀ v : Place K F, v.deg ≠ 0) : SumRamificationInertia K F F' := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_sumRamificationInertia_of_fundamentalIdentity.solution
