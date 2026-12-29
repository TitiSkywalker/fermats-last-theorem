module
public import Mathlib
public import Definitions.Def_ModularCurve_IgusaScheme
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_IgusaScheme_nonempty_iso_twoChartIntegralModel

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry ModularCurve ModularCurve.IgusaScheme

theorem solution
    (N : ℕ) [NeZero N] (ℓ : ℕ) [Fact ℓ.Prime] :
    ∃ e : ModularCurve.IgusaScheme N ℓ ≅
        AlgebraicCurve.TwoChartIntegralModel ↥(GaloisRep.ratLocalizedAt ℓ) ↥(modularFunctionFieldFull N) (jFull N),
      e.hom ≫ AlgebraicCurve.TwoChartIntegralModel.toBase _ _ _ = igusaTo N ℓ ∧
      ιFin N ℓ ≫ e.hom = AlgebraicCurve.TwoChartIntegralModel.ιFin _ _ _ ∧
      ιInf N ℓ ≫ e.hom = AlgebraicCurve.TwoChartIntegralModel.ιInf _ _ _ := by
  refine ⟨Iso.refl _, ?_, ?_, ?_⟩
  · exact (Category.id_comp _).trans rfl
  · exact (Category.comp_id _).trans rfl
  · exact (Category.comp_id _).trans rfl
