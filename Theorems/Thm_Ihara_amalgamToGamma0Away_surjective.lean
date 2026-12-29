module
public import Definitions.Def_Gamma0Away
public import Definitions.Def_IharaIota
public import Definitions.Def_IharaAmalgam
public import Definitions.Def_IharaAmalgamMap
public import P2M.Util
public import P2M.Sol.S_Ihara_amalgamToGamma0Away_surjective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Ihara.amalgamToGamma0Away_surjective (N q : ℕ) (hNq : Nat.Coprime N q)
    (hq : q.Prime) :
    Function.Surjective (Ihara.amalgamToGamma0Away N q) := by p2m_exact_reverting @_root_.P2MW.S_Ihara_amalgamToGamma0Away_surjective.solution
