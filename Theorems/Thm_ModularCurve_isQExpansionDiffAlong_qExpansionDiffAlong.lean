module
public import Definitions.Def_ModularCurve_QExpansionDiff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_isQExpansionDiffAlong_qExpansionDiffAlong
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.isQExpansionDiffAlong_qExpansionDiffAlong {K F L : Type*} [Field K] [Field F] [Algebra K F] [Field L] [Algebra K L] (σ : F →ₐ[K] LaurentSeries L) : IsQExpansionDiffAlong σ (qExpansionDiffAlong σ) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_isQExpansionDiffAlong_qExpansionDiffAlong.solution
