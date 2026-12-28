module
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_AutomorphicForm_SmoothingKernel
public import Theorems.Thm_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3
public import Theorems.Thm_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP21_sub_of_forall_apply_mul_diagonal3
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_isOpen_forall_apply_mul_iotaGL_mul_eq
public import Theorems.Thm_LanglandsTunnell_TateLocal_isHaarMeasure_comap_val_mulMeasure
public import Theorems.Thm_LanglandsTunnell_TateLocal_psiLocal_eq_one_of_mem_integers
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_fst

set_option autoImplicit false

open IsDedekindDomain NumberField MeasureTheory Matrix Topology Filter
p2m_open "LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_fst.LanglandsTunnell.CubicInduction LanglandsTunnell.TateLocal AutomorphicForm"

open scoped NNReal ENNReal

noncomputable section

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "TateLocal.localBorel TateLocal.HasConductorExponentAt CubicInduction.mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3 CubicInduction.mem_span_rightTranslate_radicalP21_sub_of_forall_apply_mul_diagonal3 CubicInduction.exists_isOpen_forall_apply_mul_iotaGL_mul_eq TateLocal.isHaarMeasure_comap_val_mulMeasure TateLocal.psiLocal_eq_one_of_mem_integers"
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "diagonal3 diagonal3_mul diagonal3_coe principalSeries3 rightTranslate_mem_principalSeries3 coefficientFn IsWhittakerFunctional3 gl3AmbientRightTranslate transposeInv3 upperUnipotent3 upperUnipotent3_coe radicalP21 radicalP12 embedMat2 iotaGL coe_iotaGL LocalGL3 diagUnitGL2 coe_diagUnitGL2 diagHom diagUnits2 coe_diagUnits2 longWeyl3 longWeyl3_coe dualWhittakerFn3 dualWhittakerFn3_apply mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3 mem_span_rightTranslate_radicalP21_sub_of_forall_apply_mul_diagonal3 exists_isOpen_forall_apply_mul_iotaGL_mul_eq"
namespace TypeIntegralFst
p2m_open "LanglandsTunnell.CubicInduction LanglandsTunnell"

variable {v : HeightOneSpectrum (𝓞 ℚ)} {χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)}

def Rπ (χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)) (g : LocalGL3 v) :
    ↥(principalSeries3 v χ) →ₗ[ℂ] ↥(principalSeries3 v χ) :=
  (gl3AmbientRightTranslate (R := ℂ) g).restrict fun _ h => rightTranslate_mem_principalSeries3 h g

@[scoped simp] theorem Rπ_apply_coe (g : LocalGL3 v) (F : ↥(principalSeries3 v χ)) (x : LocalGL3 v) :
    ((Rπ χ g F : ↥(principalSeries3 v χ)) : LocalGL3 v → ℂ) x = (F : LocalGL3 v → ℂ) (x * g) := rfl

section Whittaker

variable {ψ : AddChar (v.adicCompletion ℚ) ℂ} {Λ : ↥(principalSeries3 v χ) →ₗ[ℂ] ℂ}

end Whittaker

section Torus

variable (v)

def d3 : (Fin 3 → (v.adicCompletion ℚ)ˣ) →* LocalGL3 v where
  toFun := diagonal3 v
  map_one' := by
    refine Units.ext (Matrix.ext fun i j => ?_)
    simp only [diagonal3_coe, Units.val_one]
    fin_cases i <;> fin_cases j <;> simp
  map_mul' := diagonal3_mul v

@[scoped simp] theorem d3_apply (a : Fin 3 → (v.adicCompletion ℚ)ˣ) : d3 v a = diagonal3 v a := rfl

def e1 : (v.adicCompletion ℚ)ˣ →* (Fin 3 → (v.adicCompletion ℚ)ˣ) where
  toFun u := ![u, 1, 1]
  map_one' := by funext i; fin_cases i <;> rfl
  map_mul' x y := by funext i; fin_cases i <;> simp

def e3inv : (v.adicCompletion ℚ)ˣ →* (Fin 3 → (v.adicCompletion ℚ)ˣ) where
  toFun u := ![1, 1, u⁻¹]
  map_one' := by funext i; fin_cases i <;> simp
  map_mul' x y := by funext i; fin_cases i <;> simp [mul_comm]

@[scoped simp] theorem e1_apply (u : (v.adicCompletion ℚ)ˣ) : e1 v u = ![u, 1, 1] := rfl
@[scoped simp] theorem e3inv_apply (u : (v.adicCompletion ℚ)ˣ) : e3inv v u = ![1, 1, u⁻¹] := rfl

variable {v}

end Torus

section Sphere

variable (v)

def sphere : Subgroup (v.adicCompletion ℚ)ˣ where
  carrier := {u | Valued.v (u : v.adicCompletion ℚ) = 1}
  mul_mem' := by
    intro a b ha hb
    simp only [Set.mem_setOf_eq, Units.val_mul, map_mul] at *
    rw [ha, hb, one_mul]
  one_mem' := by simp
  inv_mem' := by
    intro a ha
    simp only [Set.mem_setOf_eq, Units.val_inv_eq_inv_val, map_inv₀] at *
    rw [ha, inv_one]

section WithZeroTop

open WithZeroTopology

theorem continuous_valuation : Continuous (Valued.v : v.adicCompletion ℚ → WithZero (Multiplicative ℤ)) :=
  Valued.continuous_valuation_of_surjective (HeightOneSpectrum.valuedAdicCompletion_surjective ℚ v)

theorem isClosed_sphereK : IsClosed {x : v.adicCompletion ℚ | Valued.v x = 1} := by
  have h : IsClosed ({1} : Set (WithZero (Multiplicative ℤ))) :=
    WithZeroTopology.isClosed_iff.2 (Or.inr ⟨1, one_ne_zero, by simp⟩)
  exact h.preimage (continuous_valuation v)

end WithZeroTop

theorem isCompact_sphere : IsCompact (sphere v : Set (v.adicCompletion ℚ)ˣ) := by
  have hK : IsCompact {x : v.adicCompletion ℚ | Valued.v x = 1} := by
    refine IsCompact.of_isClosed_subset
      (isCompact_iff_compactSpace.mpr (show CompactSpace (v.adicCompletionIntegers ℚ) from inferInstance))
      (isClosed_sphereK v) ?_
    intro x hx
    show x ∈ v.adicCompletionIntegers ℚ
    rw [HeightOneSpectrum.mem_adicCompletionIntegers]
    exact le_of_eq hx
  have hsub : {x : v.adicCompletion ℚ | Valued.v x = 1} ⊆ Set.range (Units.val : (v.adicCompletion ℚ)ˣ → v.adicCompletion ℚ) := by
    intro x hx
    have hx1 : Valued.v x = 1 := hx
    have hx0 : x ≠ 0 := by
      intro h
      rw [h, map_zero] at hx1
      exact zero_ne_one hx1
    exact ⟨Units.mk0 x hx0, rfl⟩
  exact Units.isEmbedding_val₀.isInducing.isCompact_preimage' hK hsub

scoped instance compactSpace_sphere : CompactSpace (sphere v) :=
  isCompact_iff_compactSpace.mp (isCompact_sphere v)

variable {v}

end Sphere

section Engine

attribute [local instance] LanglandsTunnell.TateLocal.localBorel AutomorphicForm.localGLBorel

variable (v)

private theorem borelSpace_loc : BorelSpace (v.adicCompletion ℚ) := borelSpace_localBorel ℚ v

attribute [local instance] borelSpace_loc

private theorem borelSpace_locUnits : BorelSpace (v.adicCompletion ℚ)ˣ := by
  refine ⟨?_⟩
  have h : (inferInstance : TopologicalSpace (v.adicCompletion ℚ)ˣ) =
      TopologicalSpace.induced (Units.val : (v.adicCompletion ℚ)ˣ → v.adicCompletion ℚ) inferInstance :=
    Units.isEmbedding_val₀.eq_induced
  show MeasurableSpace.comap Units.val (borel (v.adicCompletion ℚ)) = borel (v.adicCompletion ℚ)ˣ
  exact ((congrArg (fun t => @borel (v.adicCompletion ℚ)ˣ t) h).trans borel_comap).symm

attribute [local instance] borelSpace_locUnits

private theorem isAddHaarMeasure_selfDualHaarAt : (selfDualHaarAt ℚ v).IsAddHaarMeasure := by
  have hq : (Ideal.absNorm v.asIdeal : ℝ≥0) ≠ 0 := by
    have h : 1 < Ideal.absNorm v.asIdeal := NumberField.HeightOneSpectrum.one_lt_absNorm v
    exact_mod_cast (show Ideal.absNorm v.asIdeal ≠ 0 by omega)
  have hc : ((Ideal.absNorm v.asIdeal : ℝ≥0) ^
      (-(addCharLevel (NumberField.StandardAddChar.psiLocal ℚ v) : ℝ) / 2)) ≠ 0 :=
    (NNReal.rpow_pos (pos_iff_ne_zero.mpr hq)).ne'
  show ((((Ideal.absNorm v.asIdeal : ℝ≥0) ^ (-(addCharLevel (NumberField.StandardAddChar.psiLocal ℚ v) : ℝ) / 2))
    • Measure.addHaarMeasure (integersPositiveCompacts ℚ v) : Measure (v.adicCompletion ℚ))).IsAddHaarMeasure
  rw [ENNReal.smul_def]
  exact Measure.IsAddHaarMeasure.smul _ (by exact_mod_cast hc) ENNReal.coe_ne_top

attribute [local instance] isAddHaarMeasure_selfDualHaarAt

private theorem borelSpace_locGL : BorelSpace (GL (Fin 2) (v.adicCompletion ℚ)) := borelSpace_localGLBorel ℚ v

attribute [local instance] borelSpace_locGL

variable {v}

end Engine

section Data

variable (v)

end Data

end LanglandsTunnell.CubicInduction.TypeIntegralFst
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_fst.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_fst.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_fst.LanglandsTunnell.CubicInduction.TypeIntegralFst"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_fst.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_fst.LanglandsTunnell.CubicInduction"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_fst.LanglandsTunnell"

end
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_fst.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_fst.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_fst.LanglandsTunnell.CubicInduction.TypeIntegralFst"

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory LanglandsTunnell.TateLocal NumberField.TateGlobal UnramifiedWhittaker LanglandsTunnell.Converse

open scoped nonZeroDivisors

