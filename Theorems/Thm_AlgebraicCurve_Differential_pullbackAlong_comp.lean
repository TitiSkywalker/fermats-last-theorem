module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_Correspondence
public import Definitions.Def_AlgebraicCurve_DifferentialPushPull
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_Differential_pullbackAlong_comp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgebraicCurve.Differential.pullbackAlong_comp
    {K F F' F'' : Type*} [Field K] [Field F] [Field F'] [Field F''] [Algebra K F] [Algebra K F'] [Algebra K F'']
    (φ : F →ₐ[K] F') (ψ : F' →ₐ[K] F'') (ω : Ω[F⁄K]) :
    AlgebraicCurve.Differential.pullbackAlong (ψ.comp φ) ω =
      AlgebraicCurve.Differential.pullbackAlong ψ (AlgebraicCurve.Differential.pullbackAlong φ ω) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_Differential_pullbackAlong_comp.solution
