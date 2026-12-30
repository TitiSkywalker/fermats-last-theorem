module
public import Definitions.Def_AlgebraicCurve_Correspondence
public import Mathlib.RingTheory.Norm.Basic
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_Place_restrictAlong_restrictAlong
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve
theorem AlgebraicCurve.Place.restrictAlong_restrictAlong {K F F' F'' : Type*} [Field K] [Field F] [Field F'] [Field F''] [Algebra K F] [Algebra K F'] [Algebra K F''] (φ : F →ₐ[K] F') (χ : F' →ₐ[K] F'') (hφ : φ.toRingHom.IsIntegral) (hχ : χ.toRingHom.IsIntegral) (hχφ : (χ.comp φ).toRingHom.IsIntegral) (W : Place K F'') : (W.restrictAlong χ hχ).restrictAlong φ hφ = W.restrictAlong (χ.comp φ) hχφ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_Place_restrictAlong_restrictAlong.solution
