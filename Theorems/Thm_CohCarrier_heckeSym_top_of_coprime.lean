module
public import Definitions.Def_CohCarrier_Lower
public import P2M.Util
public import P2M.Sol.S_CohCarrier_heckeSym_top_of_coprime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem CohCarrier.heckeSym_top_of_coprime (M q : ℕ) [NeZero M] [NeZero q] (hcop : Nat.Coprime q M)
    {V : Type} [AddCommGroup V] (F : H1 M ⊤ V) :
    heckeTlower M ⊤ q V F = heckeT M ⊤ q V F := by p2m_exact_reverting @_root_.P2MW.S_CohCarrier_heckeSym_top_of_coprime.solution
