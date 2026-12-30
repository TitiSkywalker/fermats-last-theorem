module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_AutomorphicForm_LocalWeightedOrbital
public import Definitions.Def_NumberField_IdeleProductMeasure
public import Definitions.Def_LocalLanglands_HeckeCosetLocal
public import Definitions.Def_AutomorphicForm_SatakeCombinationCoeff
public import Definitions.Def_AutomorphicForm_WindingDatum
public import Definitions.Def_AutomorphicForm_WeightedOrbitalRelation
public import Definitions.Def_AutomorphicForm_BaseChangePlaces
public import Definitions.Def_M4aHerbrand_AdeleTopologyFacts
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_AutomorphicForm_WeylIntertwining
public import Theorems.Thm_AutomorphicForm_eq_of_isTwistedWeightedOrbitalIntegral_of_isTwistedWeightedOrbitalIntegral_of_normString_eq_toTensorGL_diagonal
public import P2M.Sol.S_Algebra_TensorProduct_exists_one_tmul_eq_of_map_eq_and_exists_units_eq_map_mul_inv_of_prod_iterate_map_eq_one
public import Theorems.Thm_AutomorphicForm_IsTwistedWeightedOrbitalIntegralOn_unique_of_isRegularSemisimple_normString_of_forall_twistedCentralizer_mul_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_ratio_mul_sqrtRatio_mul_twistedWeighted_eq_of_normString_diagUnits2_eq_of_areMatchingLocal
set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicHaar IsDedekindDomain

attribute [local instance] NumberField.AdelicHaar.glBorel AutomorphicForm.centralizerBorel
  AutomorphicForm.twistedCentralizerBorel

open LanglandsTunnell.CubicInduction (diagUnits2)

namespace G2D1

theorem isRegularSemisimple_diagUnits2_mul {F : Type*} [Field F] (a t : Fˣ) (ht : t ≠ 1) :
    AutomorphicForm.IsRegularSemisimple (diagUnits2 a (a * t)) := by
  rw [AutomorphicForm.isRegularSemisimple_iff_ne_zero]
  have h : Matrix.trace ((diagUnits2 a (a * t) : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) ^ 2 -
      4 * Matrix.det ((diagUnits2 a (a * t) : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) =
      ((a : F) * (1 - (t : F))) ^ 2 := by
    simp only [LanglandsTunnell.CubicInduction.coe_diagUnits2, Matrix.trace_fin_two_of, Matrix.det_fin_two_of,
      Units.val_mul]
    ring
  rw [h]
  refine pow_ne_zero 2 (mul_ne_zero a.ne_zero (sub_ne_zero.mpr ?_))
  intro h1
  exact ht (Units.ext h1.symm)

end G2D1

open scoped TensorProduct TensorProduct.RightActions in
open scoped Classical in
theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L]
    (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ) (hdeg : (Module.finrank K L).Prime)
    (v : HeightOneSpectrum (𝓞 K))
    (φ : GL (Fin 2) (L ⊗[K] v.adicCompletion K) → ℂ) (hφ : AutomorphicForm.IsSemiLocalTestFn K L v φ)
    (f : GL (Fin 2) (v.adicCompletion K) → ℂ) (hf : AutomorphicForm.IsLocalTestFn K v f)
    (hmatch : AutomorphicForm.AreMatchingLocal K L v σ φ f)  :
    ∀ a t : (v.adicCompletion K)ˣ, t ≠ 1 →
      ∀ α β : (L ⊗[K] (v.adicCompletion K))ˣ,
              AutomorphicForm.normString K L (v.adicCompletion K) σ (diagUnits2 α β) =
                AutomorphicForm.toTensorGL K L (v.adicCompletion K) (diagUnits2 a (a * t)) →
            ∀ (τ' : @Measure (AutomorphicForm.twistedCentralizer K L (v.adicCompletion K) σ (diagUnits2 α β))
                (AutomorphicForm.twistedCentralizerBorel K L (v.adicCompletion K) σ (diagUnits2 α β))),
              @Measure.IsHaarMeasure _ _ _
                (AutomorphicForm.twistedCentralizerBorel K L (v.adicCompletion K) σ (diagUnits2 α β)) τ' →
              τ' {x | (x : GL (Fin 2) (L ⊗[K] (v.adicCompletion K))) ∈ AutomorphicForm.semiLocalIntegralSet K L v} = 1 →
            ∀ J' : ℂ, AutomorphicForm.IsTwistedWeightedOrbitalIntegral K L v σ (diagUnits2 α β) τ' φ J' →
              ∀ α' β' : (L ⊗[K] (v.adicCompletion K))ˣ,
              AutomorphicForm.normString K L (v.adicCompletion K) σ (diagUnits2 α' β') =
                AutomorphicForm.toTensorGL K L (v.adicCompletion K) (diagUnits2 a (a * t)) →
            ∀ (τ'' : @Measure (AutomorphicForm.twistedCentralizer K L (v.adicCompletion K) σ (diagUnits2 α' β'))
                (AutomorphicForm.twistedCentralizerBorel K L (v.adicCompletion K) σ (diagUnits2 α' β'))),
              @Measure.IsHaarMeasure _ _ _
                (AutomorphicForm.twistedCentralizerBorel K L (v.adicCompletion K) σ (diagUnits2 α' β')) τ'' →
              τ'' {x | (x : GL (Fin 2) (L ⊗[K] (v.adicCompletion K))) ∈ AutomorphicForm.semiLocalIntegralSet K L v} = 1 →
            ∀ J'' : ℂ, AutomorphicForm.IsTwistedWeightedOrbitalIntegral K L v σ (diagUnits2 α' β') τ'' φ J'' →
              ((AutomorphicForm.LocalWeightedOrbital.ratio (fun x : (v.adicCompletion K) => ‖x‖) a (a * t) *
                  AutomorphicForm.LocalWeightedOrbital.sqrtRatio (fun x : (v.adicCompletion K) => ‖x‖) a (a * t) : ℝ) : ℂ) * J' = ((AutomorphicForm.LocalWeightedOrbital.ratio (fun x : (v.adicCompletion K) => ‖x‖) a (a * t) *
                  AutomorphicForm.LocalWeightedOrbital.sqrtRatio (fun x : (v.adicCompletion K) => ‖x‖) a (a * t) : ℝ) : ℂ) * J'' := by
  intro a t ht α β hδ τ' hτ' hτ'1 J' hJ' α' β' hδ' τ'' hτ'' hτ''1 J'' hJ''
  rw [AutomorphicForm.eq_of_isTwistedWeightedOrbitalIntegral_of_isTwistedWeightedOrbitalIntegral_of_normString_eq_toTensorGL_diagonal
    K L σ hgen v (diagUnits2 a (a * t)) (G2D1.isRegularSemisimple_diagUnits2_mul a t ht)
    (by simp [LanglandsTunnell.CubicInduction.coe_diagUnits2]) (by simp [LanglandsTunnell.CubicInduction.coe_diagUnits2])
    (diagUnits2 α β) (diagUnits2 α' β') hδ hδ' τ' hτ' hτ'1 τ'' hτ'' hτ''1 φ hφ J' J'' hJ' hJ'']
