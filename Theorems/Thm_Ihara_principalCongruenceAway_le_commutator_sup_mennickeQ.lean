module
public import Definitions.Def_IharaMennickeCarrier
public import P2M.Util
public import P2M.Sol.S_Ihara_principalCongruenceAway_le_commutator_sup_mennickeQ
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups
theorem Ihara.principalCongruenceAway_le_commutator_sup_mennickeQ (m q : ℕ) [NeZero q]
    (hmq : Nat.Coprime m q) :
    Ihara.principalCongruenceAway m q hmq ≤ commutator SL(2, Ihara.ZAway q) ⊔ Ihara.mennickeQ q m := by p2m_exact_reverting @_root_.P2MW.S_Ihara_principalCongruenceAway_le_commutator_sup_mennickeQ.solution
