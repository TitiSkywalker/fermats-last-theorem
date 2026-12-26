module
public import Mathlib
public import Definitions.Def_GaloisRep_CompletionBridge
public import P2M.Util
public import P2M.Sol.S_padicPlace_liesOverPrime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem padicPlace_liesOverPrime (p : ℕ) [Fact p.Prime] :
    (padicPlace p).LiesOverPrime p := by p2m_exact_reverting @_root_.P2MW.S_padicPlace_liesOverPrime.solution
