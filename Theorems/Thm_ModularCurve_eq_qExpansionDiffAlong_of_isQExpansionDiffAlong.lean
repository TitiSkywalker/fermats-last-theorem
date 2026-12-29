module
public import Definitions.Def_ModularCurve_QExpansionDiff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_eq_qExpansionDiffAlong_of_isQExpansionDiffAlong
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.eq_qExpansionDiffAlong_of_isQExpansionDiffAlong {K F L : Type*} [Field K] [Field F] [Algebra K F] [Field L] [Algebra K L] (σ : F →ₐ[K] LaurentSeries L) {φ : Ω[F⁄K] →ₗ[K] LaurentSeries L} (hφ : IsQExpansionDiffAlong σ φ) : φ = qExpansionDiffAlong σ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_eq_qExpansionDiffAlong_of_isQExpansionDiffAlong.solution
