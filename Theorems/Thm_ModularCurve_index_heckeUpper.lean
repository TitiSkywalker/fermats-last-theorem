module
public import Definitions.Def_Gamma0HeckeOperatorHom
public import P2M.Util
public import P2M.Sol.S_ModularCurve_index_heckeUpper
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.index_heckeUpper {N ℓ : ℕ} (hℓ : ℓ.Prime) (hℓN : ¬ ℓ ∣ N) :
    (HeckeEis.heckeUpper N ℓ).index = ℓ + 1 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_index_heckeUpper.solution
