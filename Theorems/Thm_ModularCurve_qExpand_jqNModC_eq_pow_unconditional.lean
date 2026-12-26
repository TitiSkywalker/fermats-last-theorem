module
public import Definitions.Def_ModularCurve_JqCoeff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_qExpand_jqNModC_eq_pow_unconditional
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
theorem ModularCurve.qExpand_jqNModC_eq_pow_unconditional (K : Type*) [CommRing K] (N : ℕ) [NeZero N] {ℓ : ℕ} [Fact ℓ.Prime]
    [CharP K ℓ] :
    qExpand K ℓ (jqNModC K N) = (jqNModC K N) ^ ℓ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_qExpand_jqNModC_eq_pow_unconditional.solution
