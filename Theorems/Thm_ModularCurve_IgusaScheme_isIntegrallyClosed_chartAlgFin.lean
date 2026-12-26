module
public import Mathlib
public import Definitions.Def_ModularCurve_IgusaScheme
public import P2M.Util
public import P2M.Sol.S_ModularCurve_IgusaScheme_isIntegrallyClosed_chartAlgFin
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve ModularCurve.IgusaScheme

theorem ModularCurve.IgusaScheme.isIntegrallyClosed_chartAlgFin (N : ℕ) [NeZero N] (ℓ : ℕ) [Fact ℓ.Prime] :
    IsIntegrallyClosed ↥(chartAlgFin N ℓ) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_IgusaScheme_isIntegrallyClosed_chartAlgFin.solution
