module
public import Definitions.Def_ModularCurve_OmegaOf
public import Definitions.Def_ModularCurve_EigenformIdeal
public import Definitions.Def_ModularCurve_HeckeModule
public import Definitions.Def_AlgebraicCurve_Differentials
public import Definitions.Def_CuspForm_IntegralStructure
public import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
public import P2M.Sol.S_omegaRow_T2
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularCurve.jqNModC_one

open UpperHalfPlane ModularCurve AlgebraicCurve
theorem omegaRow_T2 :
    coeffMap (algebraMap ℚ ℂ) (thetaL ℚ jq) *
        ((qExpansion 1 (ModularForm.discriminant : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ)
      = -(((qExpansion 1 (ModularForm.E₄ : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ) ^ 2 *
          ((qExpansion 1 (ModularForm.E₆ : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ)) := by p2m_exact_reverting @_root_.P2MW.S_omegaRow_T2.solution
