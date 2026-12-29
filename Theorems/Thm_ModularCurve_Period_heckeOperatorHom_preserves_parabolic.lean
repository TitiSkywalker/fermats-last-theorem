module
public import Definitions.Def_Gamma0HeckeOperatorHom
public import Definitions.Def_ModularCurve_PeriodMap
public import P2M.Util
public import P2M.Sol.S_ModularCurve_Period_heckeOperatorHom_preserves_parabolic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CongruenceSubgroup
theorem ModularCurve.Period.heckeOperatorHom_preserves_parabolic (N ℓ : ℕ) [NeZero ℓ]
    (A : Type*) [AddCommGroup A] (φ : Additive (Gamma0 N) →+ A)
    (hφ : ModularCurve.Period.IsParabolicHom (Gamma0 N) φ) :
    ModularCurve.Period.IsParabolicHom (Gamma0 N) (HeckeEis.heckeOperatorHom N ℓ A φ) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_Period_heckeOperatorHom_preserves_parabolic.solution
