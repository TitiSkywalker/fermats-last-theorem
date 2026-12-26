module
public import Mathlib
public import Definitions.Def_ExtCitation_KummerBridge
public import Definitions.Def_GaloisRep_ComplexConjugation
public import P2M.Util
public import P2M.Sol.S_ExtCitation_cycloChar_complexConjugation_eq_neg_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open ExtCitation
theorem ExtCitation.cycloChar_complexConjugation_eq_neg_one
    (p : ℕ) [Fact p.Prime] :
    cycloChar p complexConjugation = -1 := by p2m_exact_reverting @_root_.P2MW.S_ExtCitation_cycloChar_complexConjugation_eq_neg_one.solution
