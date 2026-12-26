module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_henselianLocalRing_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.henselianLocalRing_of_isAlgClosed {L : Type*} [Field L] [IsAlgClosed L] (A : ValuationSubring L) : HenselianLocalRing A := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_henselianLocalRing_of_isAlgClosed.solution
