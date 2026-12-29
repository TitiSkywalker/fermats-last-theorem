module
public import Mathlib
public import Definitions.Def_MazurAdmissible_GaloisModule
public import P2M.Util
public import P2M.Sol.S_MazurAdmissible_filtAlpha_eq_filtAlpha
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open MazurAdmissible
theorem MazurAdmissible.filtAlpha_eq_filtAlpha
    {M : Type*} [AddCommGroup M] {q : ℕ} (hq : q.Prime) (hq2 : q ≠ 2) {Φ : OpenAction M}
    (c c' : AdmissibleChain q Φ) : filtAlpha c = filtAlpha c' := by p2m_exact_reverting @_root_.P2MW.S_MazurAdmissible_filtAlpha_eq_filtAlpha.solution
