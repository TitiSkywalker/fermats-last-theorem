import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
import Definitions.Def_LanglandsTunnell_CubicInduction_LocalWhittakerDatum
import Definitions.Def_LanglandsTunnell_CubicInduction_Congruence
import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
import Definitions.Def_LanglandsTunnell_RSCarrier
import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
import Definitions.Def_AutomorphicForm_LocalOrbitalBase
import Definitions.Def_NumberField_AdelicLevel
import Theorems.Thm_LanglandsTunnell_TateLocal_isHaarMeasure_comap_val_mulMeasure
import Lean
import Theorems.Thm_LanglandsTunnell_TateLocal_modulus_adicCompletion_eq_nnnorm
import Mathlib
import P2M.Util
namespace P2MW.S_LanglandsTunnell_CubicInduction_localZeta_conj_diagonal_signFlip

set_option autoImplicit false

open IsDedekindDomain NumberField NumberField.AdelicLevel AutomorphicForm MeasureTheory LanglandsTunnell.TateLocal LanglandsTunnell.CubicInduction

noncomputable section

namespace SFδ

variable (v : HeightOneSpectrum (𝓞 ℚ))
local notation "Kv" => (HeightOneSpectrum.adicCompletion ℚ v)
local notation "M3" => (Matrix (Fin 3) (Fin 3) (HeightOneSpectrum.adicCompletion ℚ v))
local notation "G3" => (LocalGL3 v)

def d : LocalGL3 v :=
  iotaGL (Matrix.GeneralLinearGroup.scalar (Fin 2) (-1 : (v.adicCompletion ℚ)ˣ) * diagOne (-1 : (v.adicCompletion ℚ)ˣ))

theorem coe_d : ((d v : G3) : M3) = !![1, 0, 0; 0, -1, 0; 0, 0, 1] := by
  simp only [d, coe_iotaGL, Units.val_mul, embedMat2]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [diagOne, Matrix.GeneralLinearGroup.scalar, Matrix.mul_apply, Matrix.diagonal]

theorem d_mul_d : d v * d v = 1 := by
  apply Units.ext
  rw [Units.val_mul, coe_d, Units.val_one, Matrix.mul_fin_three]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.one_apply]

theorem d_inv : (d v)⁻¹ = d v := inv_eq_of_mul_eq_one_right (d_mul_d v)

theorem coe_scalar (t : (v.adicCompletion ℚ)ˣ) :
    ((Matrix.GeneralLinearGroup.scalar (Fin 3) t : G3) : M3) = !![(t : Kv), 0, 0; 0, (t : Kv), 0; 0, 0, (t : Kv)] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.GeneralLinearGroup.scalar, Matrix.diagonal]

theorem coe_transposeInv3 (g : G3) : ((transposeInv3 g : G3) : M3) = (((g⁻¹ : G3) : M3)).transpose := rfl

theorem coe_iota_diagUnit (a : (v.adicCompletion ℚ)ˣ) :
    ((iotaGL (diagUnitGL2 a) : G3) : M3) = !![(a : Kv), 0, 0; 0, 1, 0; 0, 0, 1] := by
  rw [coe_iotaGL]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [embedMat2, diagUnitGL2]

theorem d_iota (a : (v.adicCompletion ℚ)ˣ) : d v * iotaGL (diagUnitGL2 a) = iotaGL (diagUnitGL2 a) * d v := by
  apply Units.ext
  simp only [Units.val_mul, coe_d, coe_iota_diagUnit, Matrix.mul_fin_three]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem d_conj_iota_mul (a : (v.adicCompletion ℚ)ˣ) (g : G3) :
    d v * (iotaGL (diagUnitGL2 a) * g) * d v = iotaGL (diagUnitGL2 a) * (d v * g * d v) := by
  have h := d_iota v a
  calc d v * (iotaGL (diagUnitGL2 a) * g) * d v = (d v * iotaGL (diagUnitGL2 a)) * g * d v := by
        simp only [mul_assoc]
    _ = (iotaGL (diagUnitGL2 a) * d v) * g * d v := by rw [h]
    _ = iotaGL (diagUnitGL2 a) * (d v * g * d v) := by simp only [mul_assoc]

theorem scalar_comm (t : (v.adicCompletion ℚ)ˣ) (g : G3) :
    Matrix.GeneralLinearGroup.scalar (Fin 3) t * g = g * Matrix.GeneralLinearGroup.scalar (Fin 3) t := by
  apply Units.ext
  simp only [Units.val_mul]
  have : ((Matrix.GeneralLinearGroup.scalar (Fin 3) t : G3) : M3) = (t : Kv) • (1 : M3) := by
    rw [coe_scalar]; ext i j; fin_cases i <;> fin_cases j <;> simp
  rw [this, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]

theorem d_longWeyl : d v * longWeyl3 = longWeyl3 * d v := by
  apply Units.ext
  simp only [Units.val_mul, coe_d, longWeyl3_coe, Matrix.mul_fin_three]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem transposeInv3_mul (g h : G3) : transposeInv3 (g * h) = transposeInv3 g * transposeInv3 h := by
  apply Units.ext
  rw [Units.val_mul, coe_transposeInv3, coe_transposeInv3, coe_transposeInv3, mul_inv_rev, Units.val_mul,
    Matrix.transpose_mul]

theorem transposeInv3_d : transposeInv3 (d v) = d v := by
  apply Units.ext
  rw [coe_transposeInv3, d_inv, coe_d]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem transposeInv3_scalar (t : (v.adicCompletion ℚ)ˣ) :
    transposeInv3 (Matrix.GeneralLinearGroup.scalar (Fin 3) t) = Matrix.GeneralLinearGroup.scalar (Fin 3) t⁻¹ := by
  apply Units.ext
  rw [coe_transposeInv3, ← map_inv, coe_scalar]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.transpose_apply]

theorem d_key (a : (v.adicCompletion ℚ)ˣ) (x : Kv) :
    d v * iotaGL (diagUnitGL2 a) * lowerUnipotent21 x * weylPrime3 * d v =
      Matrix.GeneralLinearGroup.scalar (Fin 3) (-1 : (v.adicCompletion ℚ)ˣ) *
        iotaGL (diagUnitGL2 ((-1 : (v.adicCompletion ℚ)ˣ) * a)) * lowerUnipotent21 x * weylPrime3 := by
  apply Units.ext
  simp only [Units.val_mul, coe_d, coe_iota_diagUnit, lowerUnipotent21_coe, weylPrime3_coe, coe_scalar,
    Matrix.mul_fin_three, Units.val_neg, Units.val_one, Units.val_mul]
  ext i j; fin_cases i <;> fin_cases j <;> simp

def conj (W : G3 → ℂ) : G3 → ℂ := fun g => W (d v * g * d v)

theorem conj_apply (W : G3 → ℂ) (g : G3) : conj v W g = W (d v * g * d v) := rfl

theorem dual_conj (W : G3 → ℂ) : dualWhittakerFn3 (conj v W) = conj v (dualWhittakerFn3 W) := by
  funext h
  simp only [dualWhittakerFn3_apply, conj_apply, transposeInv3_mul, transposeInv3_d, ← mul_assoc, d_longWeyl]

theorem dual_scalar (W : G3 → ℂ) (ω : (v.adicCompletion ℚ)ˣ →* ℂˣ)
    (hω : ∀ (t : (v.adicCompletion ℚ)ˣ) (h : G3), W (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h) = ((ω t : ℂˣ) : ℂ) * W h)
    (t : (v.adicCompletion ℚ)ˣ) (h : G3) :
    dualWhittakerFn3 W (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h) = ((ω t⁻¹ : ℂˣ) : ℂ) * dualWhittakerFn3 W h := by
  simp only [dualWhittakerFn3_apply, transposeInv3_mul, transposeInv3_scalar, ← mul_assoc]
  rw [← scalar_comm, mul_assoc, hω]

theorem dual_conj_integrand (W : G3 → ℂ) (ω : (v.adicCompletion ℚ)ˣ →* ℂˣ)
    (hω : ∀ (t : (v.adicCompletion ℚ)ˣ) (h : G3), W (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h) = ((ω t : ℂˣ) : ℂ) * W h)
    (a : (v.adicCompletion ℚ)ˣ) (x : Kv) (g : G3) :
    dualWhittakerFn3 (conj v W) (iotaGL (diagUnitGL2 a) * lowerUnipotent21 x * (weylPrime3 * transposeInv3 g)) =
      ((ω (-1 : (v.adicCompletion ℚ)ˣ)⁻¹ : ℂˣ) : ℂ) *
        dualWhittakerFn3 W (iotaGL (diagUnitGL2 ((-1 : (v.adicCompletion ℚ)ˣ) * a)) * lowerUnipotent21 x *
          (weylPrime3 * transposeInv3 (d v * g * d v))) := by
  rw [dual_conj, conj_apply]
  have : d v * (iotaGL (diagUnitGL2 a) * lowerUnipotent21 x * (weylPrime3 * transposeInv3 g)) * d v =
      Matrix.GeneralLinearGroup.scalar (Fin 3) (-1 : (v.adicCompletion ℚ)ˣ) *
        (iotaGL (diagUnitGL2 ((-1 : (v.adicCompletion ℚ)ˣ) * a)) * lowerUnipotent21 x *
          (weylPrime3 * transposeInv3 (d v * g * d v))) := by
    rw [transposeInv3_mul, transposeInv3_mul, transposeInv3_d]
    have hk := d_key v a x
    calc d v * (iotaGL (diagUnitGL2 a) * lowerUnipotent21 x * (weylPrime3 * transposeInv3 g)) * d v
        = (d v * iotaGL (diagUnitGL2 a) * lowerUnipotent21 x * weylPrime3 * d v) *
            (d v * transposeInv3 g * d v) := by
          simp only [mul_assoc, ← mul_assoc (d v) (d v), d_mul_d, one_mul]
      _ = _ := by rw [hk]; simp only [mul_assoc]
  rw [this, dual_scalar v W ω hω]

section Zeta

variable [MeasurableSpace (v.adicCompletion ℚ)] [BorelSpace (v.adicCompletion ℚ)]

scoped instance secondCountable_units : SecondCountableTopology (HeightOneSpectrum.adicCompletion ℚ v)ˣ :=
  Units.isEmbedding_val₀.secondCountableTopology

theorem borelSpace_units : BorelSpace (HeightOneSpectrum.adicCompletion ℚ v)ˣ := by
  refine ⟨?_⟩
  have hind : (inferInstance : TopologicalSpace (HeightOneSpectrum.adicCompletion ℚ v)ˣ) =
      TopologicalSpace.induced Units.val inferInstance :=
    (Units.isEmbedding_val₀ (G₀ := Kv)).eq_induced
  show MeasurableSpace.comap Units.val (inferInstance : MeasurableSpace Kv) = borel (HeightOneSpectrum.adicCompletion ℚ v)ˣ
  rw [BorelSpace.measurable_eq (α := Kv), ← borel_comap, ← hind]

variable (μ : Measure (v.adicCompletion ℚ)ˣ) [μ.IsMulLeftInvariant] (ν : Measure (v.adicCompletion ℚ))

theorem measurableMul_units : MeasurableMul (HeightOneSpectrum.adicCompletion ℚ v)ˣ := by
  haveI := borelSpace_units v
  infer_instance

end Zeta

section ZetaChi

variable [MeasurableSpace (v.adicCompletion ℚ)] [BorelSpace (v.adicCompletion ℚ)]

theorem localZeta30_conj_chi (μ : Measure (v.adicCompletion ℚ)ˣ) (W : G3 → ℂ) (χ : (v.adicCompletion ℚ)ˣ →* ℂˣ)
    (s : ℂ) (g : G3) :
    localZeta30 v μ (conj v W) χ s g = localZeta30 v μ W χ s (d v * g * d v) := by
  unfold localZeta30
  simp_rw [conj_apply, d_conj_iota_mul]

theorem isLocalZeta30ConvergentAbove_conj_chi (μ : Measure (v.adicCompletion ℚ)ˣ) (W : G3 → ℂ)
    (χ : (v.adicCompletion ℚ)ˣ →* ℂˣ) (g : G3) (σ : ℝ)
    (h : IsLocalZeta30ConvergentAbove v μ W χ (d v * g * d v) σ) :
    IsLocalZeta30ConvergentAbove v μ (conj v W) χ g σ := by
  intro s hs
  have := h s hs
  refine (integrable_congr (Filter.Eventually.of_forall fun a => ?_)).mp this
  simp only [conj_apply, d_conj_iota_mul]

variable (μ : Measure (v.adicCompletion ℚ)ˣ) [μ.IsMulLeftInvariant] (ν : Measure (v.adicCompletion ℚ))

theorem localZeta31_dual_conj_chi [SFinite μ] [SFinite ν] (W : G3 → ℂ) (ω : (v.adicCompletion ℚ)ˣ →* ℂˣ)
    (hω : ∀ (t : (v.adicCompletion ℚ)ˣ) (h : G3), W (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h) = ((ω t : ℂˣ) : ℂ) * W h)
    (χ' : (v.adicCompletion ℚ)ˣ →* ℂˣ) (s : ℂ) (g : G3) :
    localZeta31 v μ ν (dualWhittakerFn3 (conj v W)) χ' s (weylPrime3 * transposeInv3 g) =
      ((ω (-1 : (v.adicCompletion ℚ)ˣ)⁻¹ : ℂˣ) : ℂ) * ((χ' (-1 : (v.adicCompletion ℚ)ˣ) : ℂˣ) : ℂ) *
        localZeta31 v μ ν (dualWhittakerFn3 W) χ' s (weylPrime3 * transposeInv3 (d v * g * d v)) := by
  haveI := measurableMul_units v
  unfold localZeta31
  simp_rw [dual_conj_integrand v W ω hω]
  rw [← integral_mul_left_eq_self _ (-1 : (v.adicCompletion ℚ)ˣ), ← integral_const_mul]
  congr 1
  funext a
  have h1 : (-1 : (v.adicCompletion ℚ)ˣ) * ((-1 : (v.adicCompletion ℚ)ˣ) * a) = a := by
    rw [← mul_assoc, neg_mul_neg, one_mul, one_mul]
  have hmod : (modulus (((-1 : (v.adicCompletion ℚ)ˣ) * a : (v.adicCompletion ℚ)ˣ) : Kv) : ℝ) =
      (modulus ((a : (v.adicCompletion ℚ)ˣ) : Kv) : ℝ) := by
    rw [LanglandsTunnell.TateLocal.modulus_adicCompletion_eq_nnnorm ℚ v,
      LanglandsTunnell.TateLocal.modulus_adicCompletion_eq_nnnorm ℚ v, Units.val_mul, Units.val_neg, Units.val_one,
      neg_one_mul, nnnorm_neg]
  rw [h1, hmod, integral_const_mul, map_mul, Units.val_mul]
  ring

theorem localZetaDual31_conj_chi [SFinite μ] [SFinite ν] (W : G3 → ℂ) (ω : (v.adicCompletion ℚ)ˣ →* ℂˣ)
    (hω : ∀ (t : (v.adicCompletion ℚ)ˣ) (h : G3), W (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h) = ((ω t : ℂˣ) : ℂ) * W h)
    (χ : (v.adicCompletion ℚ)ˣ →* ℂˣ) (s : ℂ) (g : G3) :
    localZetaDual31 v μ ν (conj v W) χ s g =
      ((ω (-1 : (v.adicCompletion ℚ)ˣ)⁻¹ : ℂˣ) : ℂ) * ((χ⁻¹ (-1 : (v.adicCompletion ℚ)ˣ) : ℂˣ) : ℂ) *
        localZetaDual31 v μ ν W χ s (d v * g * d v) := by
  unfold localZetaDual31
  exact localZeta31_dual_conj_chi v μ ν W ω hω χ⁻¹ s g

theorem isLocalZeta31ConvergentAbove_conj_chi [SFinite μ] [SFinite ν] (W : G3 → ℂ) (ω : (v.adicCompletion ℚ)ˣ →* ℂˣ)
    (hω : ∀ (t : (v.adicCompletion ℚ)ˣ) (h : G3), W (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h) = ((ω t : ℂˣ) : ℂ) * W h)
    (χ' : (v.adicCompletion ℚ)ˣ →* ℂˣ) (g : G3) (σ : ℝ)
    (h : IsLocalZeta31ConvergentAbove v μ ν (dualWhittakerFn3 W) χ' (weylPrime3 * transposeInv3 (d v * g * d v)) σ) :
    IsLocalZeta31ConvergentAbove v μ ν (dualWhittakerFn3 (conj v W)) χ' (weylPrime3 * transposeInv3 g) σ := by
  haveI := measurableMul_units v
  intro s hs
  have hint := h s hs
  have hT : MeasurePreserving (fun p : (v.adicCompletion ℚ)ˣ × Kv => ((-1 : (v.adicCompletion ℚ)ˣ) * p.1, p.2))
      (μ.prod ν) (μ.prod ν) :=
    (measurePreserving_mul_left μ (-1 : (v.adicCompletion ℚ)ˣ)).prod (MeasurePreserving.id ν)
  have h2 := (hT.integrable_comp hint.aestronglyMeasurable).mpr hint
  refine ((h2.const_mul (((ω (-1 : (v.adicCompletion ℚ)ˣ)⁻¹ : ℂˣ) : ℂ) *
    ((χ' (-1 : (v.adicCompletion ℚ)ˣ)⁻¹ : ℂˣ) : ℂ))).congr ?_)
  refine Filter.Eventually.of_forall fun p => ?_
  simp only [Function.comp_apply, dual_conj_integrand v W ω hω]
  have hmod : (modulus (((-1 : (v.adicCompletion ℚ)ˣ) * p.1 : (v.adicCompletion ℚ)ˣ) : Kv) : ℝ) =
      (modulus ((p.1 : (v.adicCompletion ℚ)ˣ) : Kv) : ℝ) := by
    rw [LanglandsTunnell.TateLocal.modulus_adicCompletion_eq_nnnorm ℚ v,
      LanglandsTunnell.TateLocal.modulus_adicCompletion_eq_nnnorm ℚ v, Units.val_mul, Units.val_neg, Units.val_one,
      neg_one_mul, nnnorm_neg]
  rw [hmod, map_mul, Units.val_mul]
  have hχ : ((χ' (-1 : (v.adicCompletion ℚ)ˣ)⁻¹ : ℂˣ) : ℂ) * ((χ' (-1 : (v.adicCompletion ℚ)ˣ) : ℂˣ) : ℂ) = 1 := by
    rw [← Units.val_mul, ← map_mul, inv_mul_cancel, map_one, Units.val_one]
  linear_combination (((ω (-1 : (v.adicCompletion ℚ)ˣ)⁻¹ : ℂˣ) : ℂ) *
    dualWhittakerFn3 W (iotaGL (diagUnitGL2 ((-1 : (v.adicCompletion ℚ)ˣ) * p.1)) * lowerUnipotent21 p.2 *
      (weylPrime3 * transposeInv3 (d v * g * d v))) * ((χ' p.1 : ℂˣ) : ℂ) *
    ((modulus ((p.1 : (v.adicCompletion ℚ)ˣ) : Kv) : ℝ) : ℂ) ^ (s - 1)) * hχ

end ZetaChi

theorem conj_conj (F : G3 → ℂ) : conj v (conj v F) = F := by
  funext g
  simp only [conj_apply]
  congr 1
  calc d v * (d v * g * d v) * d v = (d v * d v) * g * (d v * d v) := by simp only [mul_assoc]
    _ = g := by rw [d_mul_d, one_mul, mul_one]

def conjₗ : (G3 → ℂ) →ₗ[ℂ] (G3 → ℂ) where
  toFun := conj v
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

@[scoped simp] theorem conjₗ_apply (F : G3 → ℂ) : conjₗ v F = conj v F := rfl

end SFδ
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_localZeta_conj_diagonal_signFlip.SFδ"

open IsDedekindDomain NumberField NumberField.AdelicLevel AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory LanglandsTunnell.TateLocal NumberField.TateGlobal UnramifiedWhittaker LanglandsTunnell.CubicInduction

theorem solution
    (v : HeightOneSpectrum (𝓞 ℚ)) (W : LocalGL3 v → ℂ)
    (ωv : (v.adicCompletion ℚ)ˣ →* ℂˣ)
    (hω : ∀ (t : (v.adicCompletion ℚ)ˣ) (h : LocalGL3 v),
      W (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h) = ((ωv t : ℂˣ) : ℂ) * W h) :
    let δ : LocalGL3 v := iotaGL (Matrix.GeneralLinearGroup.scalar (Fin 2) (-1 : (v.adicCompletion ℚ)ˣ) * diagOne (-1 : (v.adicCompletion ℚ)ˣ))
    let W₀ : LocalGL3 v → ℂ := fun g => W (δ * g * δ⁻¹)
    letI := localBorel ℚ v
    (dualWhittakerFn3 W₀ = fun g => dualWhittakerFn3 W (δ * g * δ⁻¹)) ∧
    (∀ (χ : (v.adicCompletion ℚ)ˣ →* ℂˣ) (s : ℂ) (g : LocalGL3 v),
      localZeta30 v (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ v))) W₀ χ s g =
        localZeta30 v (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ v))) W χ s (δ * g * δ⁻¹)) ∧
    (∀ (χ : (v.adicCompletion ℚ)ˣ →* ℂˣ) (g : LocalGL3 v) (σ₀ : ℝ),
      IsLocalZeta30ConvergentAbove v (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ v))) W₀ χ g σ₀ ↔
        IsLocalZeta30ConvergentAbove v (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ v))) W χ (δ * g * δ⁻¹) σ₀) ∧
    (∀ (χ : (v.adicCompletion ℚ)ˣ →* ℂˣ) (s : ℂ) (g : LocalGL3 v),
      localZetaDual31 v (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ v))) (selfDualHaarAt ℚ v) W₀ χ s g =
        ((ωv (-1) : ℂˣ) : ℂ) * ((χ (-1) : ℂˣ) : ℂ) *
          localZetaDual31 v (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ v))) (selfDualHaarAt ℚ v) W χ s
            (δ * g * δ⁻¹)) ∧
    (∀ (χ : (v.adicCompletion ℚ)ˣ →* ℂˣ) (g : LocalGL3 v) (σ₁ : ℝ),
      IsLocalZeta31ConvergentAbove v (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ v))) (selfDualHaarAt ℚ v)
          (dualWhittakerFn3 W₀) χ (weylPrime3 * transposeInv3 g) σ₁ ↔
        IsLocalZeta31ConvergentAbove v (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ v))) (selfDualHaarAt ℚ v)
          (dualWhittakerFn3 W) χ (weylPrime3 * transposeInv3 (δ * g * δ⁻¹)) σ₁) := by
  intro δ W₀
  letI mK : MeasurableSpace (v.adicCompletion ℚ) := localBorel ℚ v
  haveI : BorelSpace (v.adicCompletion ℚ) := borelSpace_localBorel ℚ v
  haveI := SFδ.borelSpace_units v
  haveI hadd : (selfDualHaarAt ℚ v).IsAddHaarMeasure := by
    show (((Ideal.absNorm v.asIdeal : NNReal) ^ (-(addCharLevel (NumberField.StandardAddChar.psiLocal ℚ v) : ℝ) / 2)) •
      Measure.addHaarMeasure (integersPositiveCompacts ℚ v)).IsAddHaarMeasure
    refine Measure.IsAddHaarMeasure.nnreal_smul _ ?_
    apply ne_of_gt
    apply NNReal.rpow_pos
    have h0 : Ideal.absNorm v.asIdeal ≠ 0 := Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot
    exact_mod_cast Nat.pos_of_ne_zero h0
  haveI hHaar := LanglandsTunnell.TateLocal.isHaarMeasure_comap_val_mulMeasure ℚ v (selfDualHaarAt ℚ v)
  have hδ : δ = SFδ.d v := rfl
  have hδ' : δ⁻¹ = SFδ.d v := by rw [hδ, SFδ.d_inv]
  have hW₀ : W₀ = SFδ.conj v W := by
    funext g
    show W (δ * g * δ⁻¹) = W (SFδ.d v * g * SFδ.d v)
    rw [hδ', hδ]
  have hm1 : (-1 : (v.adicCompletion ℚ)ˣ)⁻¹ = -1 := inv_eq_of_mul_eq_one_right (by rw [neg_mul_neg, one_mul])
  have hdgd : ∀ g : LocalGL3 v, SFδ.d v * (SFδ.d v * g * SFδ.d v) * SFδ.d v = g := fun g => by
    calc SFδ.d v * (SFδ.d v * g * SFδ.d v) * SFδ.d v = (SFδ.d v * SFδ.d v) * g * (SFδ.d v * SFδ.d v) := by
          simp only [mul_assoc]
      _ = g := by rw [SFδ.d_mul_d, one_mul, mul_one]
  simp only [hW₀, hδ, SFδ.d_inv]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [SFδ.dual_conj]; rfl
  · intro χ s g
    exact SFδ.localZeta30_conj_chi v _ W χ s g
  · intro χ g σ₀
    constructor
    · intro h
      have := SFδ.isLocalZeta30ConvergentAbove_conj_chi v _ (SFδ.conj v W) χ (SFδ.d v * g * SFδ.d v) σ₀
        (by rw [hdgd]; exact h)
      rwa [SFδ.conj_conj] at this
    · exact SFδ.isLocalZeta30ConvergentAbove_conj_chi v _ W χ g σ₀
  · intro χ s g
    rw [SFδ.localZetaDual31_conj_chi v _ _ W ωv hω χ s g, hm1, MonoidHom.inv_apply, ← map_inv, hm1]
  · intro χ g σ₁
    constructor
    · intro h
      have := SFδ.isLocalZeta31ConvergentAbove_conj_chi v _ _ (SFδ.conj v W) ωv ?_ χ (SFδ.d v * g * SFδ.d v) σ₁
        (by rw [hdgd]; exact h)
      · rwa [SFδ.conj_conj] at this
      · intro t h'
        show W (SFδ.d v * (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h') * SFδ.d v) = _ * W (SFδ.d v * h' * SFδ.d v)
        have : SFδ.d v * (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h') * SFδ.d v =
            Matrix.GeneralLinearGroup.scalar (Fin 3) t * (SFδ.d v * h' * SFδ.d v) := by
          calc SFδ.d v * (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h') * SFδ.d v
              = (SFδ.d v * Matrix.GeneralLinearGroup.scalar (Fin 3) t) * h' * SFδ.d v := by simp only [mul_assoc]
            _ = (Matrix.GeneralLinearGroup.scalar (Fin 3) t * SFδ.d v) * h' * SFδ.d v := by rw [SFδ.scalar_comm]
            _ = _ := by simp only [mul_assoc]
        rw [this, hω]
    · exact SFδ.isLocalZeta31ConvergentAbove_conj_chi v _ _ W ωv hω χ g σ₁

end
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_localZeta_conj_diagonal_signFlip.SFδ"
