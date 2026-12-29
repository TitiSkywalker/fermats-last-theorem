module
public import Definitions.Def_ModularCurve_GeometricBaseChange
public import Definitions.Def_ModularCurve_ArithmeticGalois
public import P2M.Util
public import P2M.Sol.S_ModularCurve_arithmeticGalois_smul_geomAut
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve AlgebraicCurve

theorem ModularCurve.arithmeticGalois_smul_geomAut (L : Type*) [Field L] [Algebra ℚ L] [Algebra.IsAlgebraic ℚ L] (F₀ : IntermediateField ℚ (LaurentSeries ℚ)) (τ : L ≃ₐ[ℚ] L) (σ : F₀ ≃ₐ[ℚ] F₀) (x : laurentBaseChange L F₀) : arithmeticGalois F₀ τ • geomAut L F₀ σ x = geomAut L F₀ σ (arithmeticGalois F₀ τ • x) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_arithmeticGalois_smul_geomAut.solution
