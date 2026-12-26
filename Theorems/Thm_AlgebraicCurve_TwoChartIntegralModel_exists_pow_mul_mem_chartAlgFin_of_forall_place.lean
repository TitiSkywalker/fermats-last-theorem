module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import Definitions.Def_AlgebraicCurve_Repartitions
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicGeometry_TwoChartCech
public import Definitions.Def_AlgebraicCurve_CechSectionsOfDivisor
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_TwoChartIntegralModel_exists_pow_mul_mem_chartAlgFin_of_forall_place
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open IsLocalRing AlgebraicCurve AlgebraicCurve.TwoChartIntegralModel

theorem AlgebraicCurve.TwoChartIntegralModel.exists_pow_mul_mem_chartAlgFin_of_forall_place
    (R : Type u) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (ϖ : R) (hϖ : maximalIdeal R = Ideal.span {ϖ})
    (K₀ : Type u) [Field K₀] [Algebra R K₀] [IsFractionRing R K₀]
    (F : Type u) [Field F] [Algebra R F] [Algebra K₀ F] [IsScalarTower R K₀ F]
    (j : F) [Fact (j ≠ 0)]
    (hFD : FiniteDimensional ↥(IntermediateField.adjoin K₀ ({j} : Set F)) F)
    (x : F) (hx : ∀ v : Place K₀ F, j ∈ v.toValuationSubring → x ∈ v.toValuationSubring) :
    ∃ k : ℕ, algebraMap R F ϖ ^ k * x ∈ chartAlgFin R F j := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_TwoChartIntegralModel_exists_pow_mul_mem_chartAlgFin_of_forall_place.solution
