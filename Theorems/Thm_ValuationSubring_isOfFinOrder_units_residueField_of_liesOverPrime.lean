module
public import Mathlib
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_isOfFinOrder_units_residueField_of_liesOverPrime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false
theorem ValuationSubring.isOfFinOrder_units_residueField_of_liesOverPrime (p : ℕ) [Fact p.Prime]
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    (u : (IsLocalRing.ResidueField ↥A)ˣ) : IsOfFinOrder u := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_isOfFinOrder_units_residueField_of_liesOverPrime.solution
