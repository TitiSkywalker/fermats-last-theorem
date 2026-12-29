module
public import Definitions.Def_ModularCurve_JZeroNeronPrimaryTorsionSheaf
public import P2M.Util
public import P2M.Sol.S_ModularCurve_nonempty_jZeroNeronPrimaryTorsionFFModels
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] GaloisRep.ratLocalizedAt.span_isPrime GaloisRep.instAlgebraRatLocalizedAtZMod
open ModularCurve AlgebraicGeometry AlgebraicGeometry.Scheme ValuationSubring
theorem ModularCurve.nonempty_jZeroNeronPrimaryTorsionFFModels (p : ℕ) [Fact p.Prime] (q : ℕ) [Fact q.Prime]
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    (C : JZeroNeronPrimaryTorsionCore p q A hA) :
    Nonempty (JZeroNeronPrimaryTorsionFFModels p q A hA C) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_nonempty_jZeroNeronPrimaryTorsionFFModels.solution
