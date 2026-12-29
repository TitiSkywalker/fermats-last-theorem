module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsIntegrallyClosed_of_isIntegrallyClosedIn_of_faithfulSMul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsIntegrallyClosed.of_isIntegrallyClosedIn_of_faithfulSMul
    (A F : Type*) [CommRing A] [IsDomain A] [Field F] [Algebra A F] [FaithfulSMul A F]
    [IsIntegrallyClosedIn A F] : IsIntegrallyClosed A := by p2m_exact_reverting @_root_.P2MW.S_IsIntegrallyClosed_of_isIntegrallyClosedIn_of_faithfulSMul.solution
