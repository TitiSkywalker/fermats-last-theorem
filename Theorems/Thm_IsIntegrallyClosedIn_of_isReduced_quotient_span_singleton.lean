module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsIntegrallyClosedIn_of_isReduced_quotient_span_singleton
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsIntegrallyClosedIn.of_isReduced_quotient_span_singleton
    {B : Type*} [CommRing B] (ϖ : B) (hϖ : ϖ ∈ nonZeroDivisors B)
    [IsReduced (B ⧸ Ideal.span {ϖ})]
    (L : Type*) [CommRing L] [Algebra B L] [IsLocalization.Away ϖ L] :
    IsIntegrallyClosedIn B L := by p2m_exact_reverting @_root_.P2MW.S_IsIntegrallyClosedIn_of_isReduced_quotient_span_singleton.solution
