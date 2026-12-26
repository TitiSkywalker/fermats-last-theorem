module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_CharacterModule_natCard_eq_of_finite
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CharacterModule.natCard_eq_of_finite (M : Type*) [AddCommGroup M] [Finite M] :
    Nat.card (CharacterModule M) = Nat.card M := by p2m_exact_reverting @_root_.P2MW.S_CharacterModule_natCard_eq_of_finite.solution
