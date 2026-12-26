module
public import Mathlib
public import Definitions.Def_JacJ1Iface
public import Definitions.Def_ModularCurve_ReductionModL
public import Definitions.Def_ModularCurve_ReductionOfPointsAgreesModL
public import Definitions.Def_ModularCurve_HeckeModule
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import Definitions.Def_GaloisRep_Flat
public import Definitions.Def_AlgebraicCurve_CurveModel
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_ModularCurve_FibreModel
public import Definitions.Def_ModularCurve_IgusaScheme
public import Definitions.Def_JacJ1_ChartAlgebra
public import P2M.Sol.S_ModularCurve_IgusaScheme_chartRing_le_span_coeffEmb_chartAlg
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois
attribute [-simp] ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian
  ModularCurve AlgebraicCurve IsLocalRing ModularCurve.IgusaScheme
open ModularCurve.CharPModel

theorem ModularCurve.IgusaScheme.chartRing_le_span_coeffEmb_chartAlg
    (N : ℕ) [NeZero N] (ℓ : ℕ) :
    (AlgebraicCurve.CurveModel.chartRing (AlgebraicClosure ℚ)
        ({jBar N} : Set (modularFunctionFieldBar N))).toSubmodule ≤
      Submodule.span (AlgebraicClosure ℚ) (Set.range fun b : chartAlgFin N ℓ =>
        (⟨coeffEmb (AlgebraicClosure ℚ) ((b : ↥(modularFunctionFieldFull N)) : LaurentSeries ℚ),
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ)
            (b : ↥(modularFunctionFieldFull N)).2⟩ : modularFunctionFieldBar N)) ∧
    (AlgebraicCurve.CurveModel.chartRing (AlgebraicClosure ℚ)
        ({(jBar N)⁻¹} : Set (modularFunctionFieldBar N))).toSubmodule ≤
      Submodule.span (AlgebraicClosure ℚ) (Set.range fun b : chartAlgInf N ℓ =>
        (⟨coeffEmb (AlgebraicClosure ℚ) ((b : ↥(modularFunctionFieldFull N)) : LaurentSeries ℚ),
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ)
            (b : ↥(modularFunctionFieldFull N)).2⟩ : modularFunctionFieldBar N)) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_IgusaScheme_chartRing_le_span_coeffEmb_chartAlg.solution
