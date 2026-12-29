module
public import Definitions.Def_ModularCurve_FinitePlaceLift
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_ConstantReduction_isPointwise_of_hasPrincipalDivisors
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve
theorem AlgebraicCurve.ConstantReduction.isPointwise_of_hasPrincipalDivisors
    {K : Type*} [Field K] {A : ValuationSubring K} {F : Type*} [Field F] [Algebra K F]
    {Fbar : Type*} [Field Fbar] [Algebra (IsLocalRing.ResidueField A) Fbar]
    [AlgebraicCurve.HasPrincipalDivisors K F] (R : AlgebraicCurve.ConstantReduction A F Fbar) :
    R.IsPointwise := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_ConstantReduction_isPointwise_of_hasPrincipalDivisors.solution
