module
public import Mathlib
public import Definitions.Def_Gamma0HeckeOperatorHom
public import Definitions.Def_ModularCurve_PeriodHomPair
public import P2M.Util
public import P2M.Sol.S_ModularCurve_Period_charInvolution_heckeOperatorHom
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.Period.charInvolution_heckeOperatorHom (N ℓ : ℕ) [NeZero ℓ]
    (A : Type*) [AddCommGroup A] (φ : Additive (CongruenceSubgroup.Gamma0 N) →+ A) :
    ModularCurve.Period.charInvolution N ℤ A (HeckeEis.heckeOperatorHom N ℓ A φ)
      = HeckeEis.heckeOperatorHom N ℓ A (ModularCurve.Period.charInvolution N ℤ A φ) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_Period_charInvolution_heckeOperatorHom.solution
