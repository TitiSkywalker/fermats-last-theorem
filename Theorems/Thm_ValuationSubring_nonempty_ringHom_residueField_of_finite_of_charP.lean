module
public import Mathlib
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_nonempty_ringHom_residueField_of_finite_of_charP
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

theorem ValuationSubring.nonempty_ringHom_residueField_of_finite_of_charP
    (p : ℕ) [Fact p.Prime] (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime p)
    (k : Type) [Field k] [Finite k] [CharP k p] :
    Nonempty (k →+* IsLocalRing.ResidueField P) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_nonempty_ringHom_residueField_of_finite_of_charP.solution
