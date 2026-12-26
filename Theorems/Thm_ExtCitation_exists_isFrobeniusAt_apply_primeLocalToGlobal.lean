module
public import Mathlib
public import Definitions.Def_ExtEndgame_ProductionDatum
public import Definitions.Def_EllipticCurve_FrobeniusTrace
public import P2M.Util
public import P2M.Sol.S_ExtCitation_exists_isFrobeniusAt_apply_primeLocalToGlobal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instContinuousSMulOfDiscreteTopologyOfContinuousSMulDiscrete

open ExtCitation
theorem ExtCitation.exists_isFrobeniusAt_apply_primeLocalToGlobal (q : Nat.Primes) :
    ∃ φ : primeLocalGaloisGroup q, (primeLocalPlace q).IsFrobeniusAt (primeLocalToGlobal q φ) q := by p2m_exact_reverting @_root_.P2MW.S_ExtCitation_exists_isFrobeniusAt_apply_primeLocalToGlobal.solution
