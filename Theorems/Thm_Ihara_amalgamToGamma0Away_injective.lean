module
public import Definitions.Def_IharaAmalgamMap
public import P2M.Util
public import P2M.Sol.S_Ihara_amalgamToGamma0Away_injective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Ihara.amalgamToGamma0Away_injective {N q : ℕ} (hq : q.Prime) (hqN : N.Coprime q) :
    Function.Injective (Ihara.amalgamToGamma0Away N q) := by p2m_exact_reverting @_root_.P2MW.S_Ihara_amalgamToGamma0Away_injective.solution
