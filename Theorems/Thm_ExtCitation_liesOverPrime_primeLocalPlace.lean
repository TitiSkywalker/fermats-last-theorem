module
public import Mathlib
public import Definitions.Def_ExtEndgame_ProductionDatum
public import P2M.Util
public import P2M.Sol.S_ExtCitation_liesOverPrime_primeLocalPlace
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ExtCitation
theorem ExtCitation.liesOverPrime_primeLocalPlace (q : Nat.Primes) : (primeLocalPlace q).LiesOverPrime q := by p2m_exact_reverting @_root_.P2MW.S_ExtCitation_liesOverPrime_primeLocalPlace.solution
