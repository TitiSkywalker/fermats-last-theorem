import Mathlib
import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries2
import Definitions.Def_LanglandsTunnell_StandardLocalConstantsAt
import Definitions.Def_AutomorphicForm_LocalOrbitalBase
import Definitions.Def_AutomorphicForm_SmoothingKernel
import Definitions.Def_NumberField_AdelicLevel
import Definitions.Def_HaarQuotient
import Definitions.Def_AutomorphicForm_WhittakerCoefficient
import Theorems.Thm_HaarQuotient_integrable_setIntegral_mul_out_and_setIntegral_eq_integral_setIntegral_mul_out
import Theorems.Thm_HaarQuotient_lintegral_eq_lintegral_lintegral_mul_out
import Theorems.Thm_LanglandsTunnell_TateLocal_modulus_adicCompletion_eq_nnnorm
import Theorems.Thm_LanglandsTunnell_TateLocal_isHaarMeasure_comap_val_mulMeasure
import Theorems.Thm_NumberField_AdelicFourier_norm_apply_eq_one_of_isGlobalAddChar
import P2M.Util
namespace P2MW.S_LanglandsTunnell_RankinSelberg_lintegral_prod_enorm_row_mul_row_mul_cpow_mul_whittaker_diagOne_eq_lintegral_shear_and_integrable_of_lt_top

set_option autoImplicit false

open MeasureTheory IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.TateLocal LanglandsTunnell.CubicInduction

open NumberField.AdelicLevel (diagOne)
open scoped ENNReal NNReal Pointwise

noncomputable section

namespace GJPC_T

section LocalField

variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => (HeightOneSpectrum.adicCompletion ℚ p)

theorem coe_modulus_eq_norm (x : F) : ((modulus x : ℝ≥0) : ℝ) = ‖x‖ := by
  rw [LanglandsTunnell.TateLocal.modulus_adicCompletion_eq_nnnorm ℚ p x, coe_nnnorm]

theorem norm_units_pos (u : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : 0 < ‖(u : F)‖ :=
  norm_pos_iff.mpr u.ne_zero

scoped instance secondCountable_units : SecondCountableTopology (HeightOneSpectrum.adicCompletion ℚ p)ˣ :=
  Units.isEmbedding_val₀.secondCountableTopology

theorem borelSpace_units {G₀ : Type*} [GroupWithZero G₀] [TopologicalSpace G₀] [ContinuousInv₀ G₀]
    [MeasurableSpace G₀] [BorelSpace G₀] : BorelSpace G₀ˣ := by
  refine ⟨?_⟩
  have hind : (inferInstance : TopologicalSpace G₀ˣ) = TopologicalSpace.induced Units.val inferInstance :=
    (Units.isEmbedding_val₀ (G₀ := G₀)).eq_induced
  show MeasurableSpace.comap Units.val (inferInstance : MeasurableSpace G₀) = borel G₀ˣ
  rw [BorelSpace.measurable_eq (α := G₀), ← borel_comap, ← hind]

attribute [local instance] LanglandsTunnell.TateLocal.localBorel LanglandsTunnell.TateLocal.borelSpace_localBorel

theorem isAddHaarMeasure_selfDualHaarAt : (selfDualHaarAt ℚ p : Measure F).IsAddHaarMeasure := by
  have hq : (Ideal.absNorm p.asIdeal : ℝ≥0) ≠ 0 := by
    have h : 1 < Ideal.absNorm p.asIdeal := NumberField.HeightOneSpectrum.one_lt_absNorm p
    exact_mod_cast (show Ideal.absNorm p.asIdeal ≠ 0 by omega)
  have hc : ((Ideal.absNorm p.asIdeal : ℝ≥0) ^
      (-(addCharLevel (NumberField.StandardAddChar.psiLocal ℚ p) : ℝ) / 2)) ≠ 0 :=
    (NNReal.rpow_pos (pos_iff_ne_zero.mpr hq)).ne'
  show ((((Ideal.absNorm p.asIdeal : ℝ≥0) ^ (-(addCharLevel (NumberField.StandardAddChar.psiLocal ℚ p) : ℝ) / 2))
      • Measure.addHaarMeasure (integersPositiveCompacts ℚ p) : Measure F)).IsAddHaarMeasure
  rw [ENNReal.smul_def]
  exact Measure.IsAddHaarMeasure.smul _ (by exact_mod_cast hc) ENNReal.coe_ne_top

end LocalField

section GL2

variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => (HeightOneSpectrum.adicCompletion ℚ p)
local notation "G" => (GL (Fin 2) (HeightOneSpectrum.adicCompletion ℚ p))
local notation "Mat" => (Matrix (Fin 2) (Fin 2) (HeightOneSpectrum.adicCompletion ℚ p))

scoped instance : SecondCountableTopology (Matrix (Fin 2) (Fin 2) (HeightOneSpectrum.adicCompletion ℚ p)) :=
  inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → HeightOneSpectrum.adicCompletion ℚ p))

scoped instance : SecondCountableTopology (Matrix (Fin 2) (Fin 2) (HeightOneSpectrum.adicCompletion ℚ p))ᵐᵒᵖ :=
  MulOpposite.opHomeomorph.symm.secondCountableTopology

scoped instance secondCountableTopology_localGL : SecondCountableTopology G :=
  Units.isEmbedding_embedProduct.isInducing.secondCountableTopology

scoped instance locallyCompactSpace_localGL' : LocallyCompactSpace G := locallyCompactSpace_localGL ℚ p

theorem continuous_entry (i j : Fin 2) : Continuous fun g : G => (g : Mat) i j :=
  (Units.continuous_val).matrix_elem i j

theorem continuous_row (i : Fin 2) : Continuous fun g : G => (g : Mat) i :=
  continuous_pi fun j => continuous_entry p i j

abbrev unip : Subgroup G := (unipotentGL2Hom (R := HeightOneSpectrum.adicCompletion ℚ p)).range

theorem coe_unip_eq :
    ((unip p : Subgroup G) : Set G) = {g : G | (g : Mat) 0 0 = 1 ∧ (g : Mat) 1 0 = 0 ∧ (g : Mat) 1 1 = 1} := by
  ext g
  simp only [SetLike.mem_coe, MonoidHom.mem_range, Set.mem_setOf_eq]
  constructor
  · rintro ⟨x, rfl⟩
    simp [unipotentGL2Hom, unipotentGL2_coe]
  · rintro ⟨h00, h10, h11⟩
    refine ⟨Multiplicative.ofAdd ((g : Mat) 0 1), Units.ext ?_⟩
    change ((unipotentGL2 ((g : Mat) 0 1) : G) : Mat) = (g : Mat)
    rw [unipotentGL2_coe]
    ext i j; fin_cases i <;> fin_cases j <;> simp [h00, h10, h11]

theorem isClosed_unip : IsClosed ((unip p : Subgroup G) : Set G) := by
  rw [coe_unip_eq]
  exact ((isClosed_singleton.preimage (continuous_entry p 0 0)).inter
    ((isClosed_singleton.preimage (continuous_entry p 1 0)).inter
      (isClosed_singleton.preimage (continuous_entry p 1 1))))

theorem unip_eq_unipotentGL2 (n : unip p) : (n : G) = unipotentGL2 (((n : G) : Mat) 0 1) := by
  obtain ⟨z, hz⟩ := n.2
  rw [← hz]
  change (unipotentGL2 z.toAdd : G) = unipotentGL2 (((unipotentGL2 z.toAdd : G) : Mat) 0 1)
  have h01 : (((unipotentGL2 z.toAdd : G) : Mat) 0 1) = z.toAdd := by simp [unipotentGL2_coe]
  rw [h01]

theorem continuous_unipotentGL2 : Continuous fun y : F => (unipotentGL2 y : G) := by
  rw [Units.continuous_iff]
  constructor
  · have h : (Units.val ∘ fun y : F => (unipotentGL2 y : G)) = fun y => !![1, y; 0, 1] := funext fun y => rfl
    rw [h]
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp <;> first | exact continuous_const | exact continuous_id
  · have h : (fun y : F => (((unipotentGL2 y : G)⁻¹ : G) : Mat)) = fun y => !![1, -y; 0, 1] :=
      funext fun y => rfl
    show Continuous fun y : F => (((unipotentGL2 y : G)⁻¹ : G) : Mat)
    rw [h]
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp <;> first | exact continuous_const | exact continuous_neg

def unipHomeo : F ≃ₜ (unip p) where
  toFun y := ⟨unipotentGL2 y, ⟨Multiplicative.ofAdd y, rfl⟩⟩
  invFun n := ((n : G) : Mat) 0 1
  left_inv y := by simp [unipotentGL2_coe]
  right_inv n := Subtype.ext (unip_eq_unipotentGL2 p n).symm
  continuous_toFun := (continuous_unipotentGL2 p).subtype_mk _
  continuous_invFun := (continuous_entry p 0 1).comp continuous_subtype_val

theorem unipHomeo_apply_coe (y : F) : ((unipHomeo p y : unip p) : G) = unipotentGL2 y := rfl

theorem unipHomeo_add (y y' : F) : unipHomeo p (y + y') = unipHomeo p y * unipHomeo p y' :=
  Subtype.ext (by simp [unipHomeo_apply_coe, unipotentGL2_add])

abbrev torA : Subgroup G := (diagOne (A := HeightOneSpectrum.adicCompletion ℚ p)).range

theorem coe_diagOne (y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) :
    ((diagOne y : G) : Mat) = Matrix.diagonal ![(y : F), 1] := rfl

theorem det_diagOne (y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) :
    Matrix.GeneralLinearGroup.det (diagOne y : G) = y := by
  refine Units.ext ?_
  rw [Matrix.GeneralLinearGroup.val_det_apply, coe_diagOne, Matrix.det_diagonal]
  simp [Fin.prod_univ_two]

theorem coe_torA_eq :
    ((torA p : Subgroup G) : Set G) = {g : G | (g : Mat) 0 1 = 0 ∧ (g : Mat) 1 0 = 0 ∧ (g : Mat) 1 1 = 1} := by
  ext g
  simp only [SetLike.mem_coe, MonoidHom.mem_range, Set.mem_setOf_eq]
  constructor
  · rintro ⟨y, rfl⟩
    simp [coe_diagOne]
  · rintro ⟨h01, h10, h11⟩
    refine ⟨Matrix.GeneralLinearGroup.det g, Units.ext ?_⟩
    have hdet : ((Matrix.GeneralLinearGroup.det g : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F) = (g : Mat) 0 0 := by
      rw [Matrix.GeneralLinearGroup.val_det_apply, Matrix.det_fin_two, h01, h11]
      ring
    change ((diagOne (Matrix.GeneralLinearGroup.det g) : G) : Mat) = (g : Mat)
    rw [coe_diagOne, hdet]
    ext i j; fin_cases i <;> fin_cases j <;> simp [h01, h10, h11]

theorem isClosed_torA : IsClosed ((torA p : Subgroup G) : Set G) := by
  rw [coe_torA_eq]
  exact ((isClosed_singleton.preimage (continuous_entry p 0 1)).inter
    ((isClosed_singleton.preimage (continuous_entry p 1 0)).inter
      (isClosed_singleton.preimage (continuous_entry p 1 1))))

theorem torA_eq_diagOne (a : torA p) : (a : G) = diagOne (Matrix.GeneralLinearGroup.det (a : G)) := by
  obtain ⟨y, hy⟩ := a.2
  rw [← hy, det_diagOne]

theorem row_diagOne_mul (y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) (h : G) :
    (((diagOne y * h : G)) : Mat) 1 = (h : Mat) 1 := by
  funext j
  simp [Units.val_mul, Matrix.mul_apply, Fin.sum_univ_two, coe_diagOne]

theorem continuous_diagOne : Continuous fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ => (diagOne y : G) := by
  rw [Units.continuous_iff]
  constructor
  · show Continuous fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ => ((diagOne y : G) : Mat)
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp [coe_diagOne, Matrix.diagonal] <;>
      first | exact continuous_const | exact Units.continuous_val
  · have h : (fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ => (((diagOne y : G)⁻¹ : G) : Mat)) =
        fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
          Matrix.diagonal ![((y⁻¹ : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F), 1] :=
      funext fun y => rfl
    show Continuous fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ => (((diagOne y : G)⁻¹ : G) : Mat)
    rw [h]
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp [Matrix.diagonal] <;>
      first
        | exact continuous_const
        | exact Units.continuous_coe_inv
        | exact Units.continuous_val.inv₀ fun u => u.ne_zero

def torHomeo : (HeightOneSpectrum.adicCompletion ℚ p)ˣ ≃ₜ (torA p) where
  toFun y := ⟨diagOne y, ⟨y, rfl⟩⟩
  invFun a := Matrix.GeneralLinearGroup.det (a : G)
  left_inv y := det_diagOne p y
  right_inv a := Subtype.ext (torA_eq_diagOne p a).symm
  continuous_toFun := (continuous_diagOne p).subtype_mk _
  continuous_invFun := Matrix.GeneralLinearGroup.continuous_det.comp continuous_subtype_val

theorem torHomeo_apply_coe (y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : ((torHomeo p y : torA p) : G) = diagOne y :=
  rfl

theorem torHomeo_mul (y y' : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) :
    torHomeo p (y * y') = torHomeo p y * torHomeo p y' :=
  Subtype.ext (by simp [torHomeo_apply_coe])

theorem continuous_modulus_det :
    Continuous fun g : G =>
      ((modulus ((Matrix.GeneralLinearGroup.det g : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F) : ℝ) : ℂ) := by
  have : (fun g : G => ((modulus ((Matrix.GeneralLinearGroup.det g : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F) :
      ℝ) : ℂ)) = fun g : G => ((‖(g : Mat).det‖ : ℝ) : ℂ) := by
    funext g
    rw [coe_modulus_eq_norm, Matrix.GeneralLinearGroup.val_det_apply]
  rw [this]
  exact Complex.continuous_ofReal.comp (continuous_norm.comp (Units.continuous_val.matrix_det))

end GL2

section SubgroupHaar

variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => (HeightOneSpectrum.adicCompletion ℚ p)
local notation "G" => (GL (Fin 2) (HeightOneSpectrum.adicCompletion ℚ p))
local notation "Mat" => (Matrix (Fin 2) (Fin 2) (HeightOneSpectrum.adicCompletion ℚ p))

attribute [local instance] LanglandsTunnell.TateLocal.localBorel LanglandsTunnell.TateLocal.borelSpace_localBorel
  AutomorphicForm.localGLBorel AutomorphicForm.borelSpace_localGLBorel

scoped instance borelSpace_units_local : BorelSpace (HeightOneSpectrum.adicCompletion ℚ p)ˣ := borelSpace_units

scoped instance locallyCompactSpace_unip : LocallyCompactSpace (unip p) := (isClosed_unip p).locallyCompactSpace

scoped instance secondCountable_unip : SecondCountableTopology (unip p) :=
  TopologicalSpace.Subtype.secondCountableTopology ((unip p : Subgroup G) : Set G)

scoped instance locallyCompactSpace_torA : LocallyCompactSpace (torA p) := (isClosed_torA p).locallyCompactSpace

scoped instance secondCountable_torA : SecondCountableTopology (torA p) :=
  TopologicalSpace.Subtype.secondCountableTopology ((torA p : Subgroup G) : Set G)

def unipMeasure (ν : Measure F) : Measure (unip p) := Measure.map (unipHomeo p) ν

theorem measurable_unipHomeo : Measurable (unipHomeo p) := (unipHomeo p).continuous.measurable

scoped instance isHaarMeasure_unipMeasure (ν : Measure F) [ν.IsAddHaarMeasure] : (unipMeasure p ν).IsHaarMeasure where
  map_mul_left_eq_self n₀ := by
    obtain ⟨y₀, rfl⟩ : ∃ y₀, unipHomeo p y₀ = n₀ := ⟨(unipHomeo p).symm n₀, (unipHomeo p).apply_symm_apply n₀⟩
    unfold unipMeasure
    rw [Measure.map_map (measurable_const_mul _) (measurable_unipHomeo p)]
    have hcomp : ((fun n : unip p => unipHomeo p y₀ * n) ∘ (unipHomeo p)) = (unipHomeo p) ∘ fun y : F => y₀ + y := by
      funext y
      simp [Function.comp_apply, unipHomeo_add]
    rw [hcomp, ← Measure.map_map (measurable_unipHomeo p) (measurable_const_add _), map_add_left_eq_self]
  lt_top_of_isCompact K hK := by
    unfold unipMeasure
    rw [Measure.map_apply (measurable_unipHomeo p) hK.measurableSet]
    have : (unipHomeo p) ⁻¹' K = (unipHomeo p).symm '' K := by
      rw [← Homeomorph.image_symm]
    rw [this]
    exact (hK.image (unipHomeo p).symm.continuous).measure_lt_top
  open_pos U hU hne := by
    unfold unipMeasure
    rw [Measure.map_apply (measurable_unipHomeo p) hU.measurableSet]
    exact (hU.preimage (unipHomeo p).continuous).measure_ne_zero ν (hne.preimage (unipHomeo p).surjective)

def torMeasure (τ : Measure (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : Measure (torA p) := Measure.map (torHomeo p) τ

theorem measurable_torHomeo : Measurable (torHomeo p) := (torHomeo p).continuous.measurable

scoped instance isHaarMeasure_torMeasure (τ : Measure (HeightOneSpectrum.adicCompletion ℚ p)ˣ) [τ.IsHaarMeasure] :
    (torMeasure p τ).IsHaarMeasure where
  map_mul_left_eq_self a₀ := by
    obtain ⟨y₀, rfl⟩ : ∃ y₀, torHomeo p y₀ = a₀ := ⟨(torHomeo p).symm a₀, (torHomeo p).apply_symm_apply a₀⟩
    unfold torMeasure
    rw [Measure.map_map (measurable_const_mul _) (measurable_torHomeo p)]
    have hcomp : ((fun a : torA p => torHomeo p y₀ * a) ∘ (torHomeo p)) =
        (torHomeo p) ∘ fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ => y₀ * y := by
      funext y
      simp [Function.comp_apply, torHomeo_mul]
    rw [hcomp, ← Measure.map_map (measurable_torHomeo p) (measurable_const_mul _), map_mul_left_eq_self]
  lt_top_of_isCompact K hK := by
    unfold torMeasure
    rw [Measure.map_apply (measurable_torHomeo p) hK.measurableSet]
    have : (torHomeo p) ⁻¹' K = (torHomeo p).symm '' K := by
      rw [← Homeomorph.image_symm]
    rw [this]
    exact (hK.image (torHomeo p).symm.continuous).measure_lt_top
  open_pos U hU hne := by
    unfold torMeasure
    rw [Measure.map_apply (measurable_torHomeo p) hU.measurableSet]
    exact (hU.preimage (torHomeo p).continuous).measure_ne_zero τ (hne.preimage (torHomeo p).surjective)

end SubgroupHaar

section Unfold

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
  [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]

end Unfold

section Main

variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => (HeightOneSpectrum.adicCompletion ℚ p)
local notation "G" => (GL (Fin 2) (HeightOneSpectrum.adicCompletion ℚ p))
local notation "Mat" => (Matrix (Fin 2) (Fin 2) (HeightOneSpectrum.adicCompletion ℚ p))

attribute [local instance] LanglandsTunnell.TateLocal.localBorel LanglandsTunnell.TateLocal.borelSpace_localBorel
  AutomorphicForm.localGLBorel AutomorphicForm.borelSpace_localGLBorel

def mulHaar : Measure (HeightOneSpectrum.adicCompletion ℚ p)ˣ :=
  Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))

scoped instance isHaarMeasure_mulHaar : (mulHaar p).IsHaarMeasure := by
  haveI := isAddHaarMeasure_selfDualHaarAt p
  exact LanglandsTunnell.TateLocal.isHaarMeasure_comap_val_mulMeasure ℚ p (selfDualHaarAt ℚ p)

def adet (g : G) : ℝ :=
  ((modulus ((Matrix.GeneralLinearGroup.det g : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F) : ℝ))

theorem adet_pos (g : G) : 0 < adet p g := by
  simp only [adet, coe_modulus_eq_norm]
  exact norm_units_pos p _

theorem adet_diagOne_mul (y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) (h : G) :
    adet p (diagOne y * h) = ‖(y : F)‖ * adet p h := by
  simp only [adet, map_mul, det_diagOne, Units.val_mul, coe_modulus_eq_norm, norm_mul]

theorem row_zero_diagOne_mul (y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) (h : G) (j : Fin 2) :
    (((diagOne y * h : G)) : Mat) 0 j = (y : F) * (h : Mat) 0 j := by
  simp [Units.val_mul, Matrix.mul_apply, Fin.sum_univ_two, coe_diagOne]

scoped instance isMulRightInvariant_mulHaar : (mulHaar p).IsMulRightInvariant := by
  refine ⟨fun y₀ => ?_⟩
  have h : (fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ => y * y₀) = fun y => y₀ * y := funext fun y => mul_comm y y₀
  rw [h]
  exact map_mul_left_eq_self (mulHaar p) y₀

theorem isOpen_setOf_valued_units_eq (γ : WithZero (Multiplicative ℤ)) :
    IsOpen {y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ | Valued.v (y : F) = γ} := by
  rcases eq_or_ne γ 0 with rfl | hγ
  · convert isOpen_empty
    ext y
    simp [Units.ne_zero]
  obtain ⟨m, hm⟩ : ∃ m : ℤ, γ = WithZero.exp m := ⟨_, (WithZero.exp_log hγ).symm⟩
  obtain ⟨π, hπ0, hπ⟩ := NumberField.AdelicLevel.exists_valued_eq_exp_neg (K := ℚ) p 1
  have hvzpow : ∀ k : ℤ, Valued.v (π ^ k) = WithZero.exp (-k) := by
    intro k
    rw [map_zpow₀, hπ, ← WithZero.exp_zsmul]
    congr 1
    simp
  set t : F := π ^ (-m) with ht
  have hvt : Valued.v t = WithZero.exp m := by rw [ht, hvzpow, neg_neg]
  have ht0 : t ≠ 0 := zpow_ne_zero _ hπ0
  have htπ0 : t * π ≠ 0 := mul_ne_zero ht0 hπ0
  have hvtπ : Valued.v (t * π) = WithZero.exp (m - 1) := by
    rw [map_mul, hvt, hπ, ← WithZero.exp_add]
    congr 1
  have hset : {y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ | Valued.v (y : F) = γ}
      = Units.val ⁻¹' ({x : F | Valued.v x ≤ Valued.v t} ∩ {x : F | Valued.v x ≤ Valued.v (t * π)}ᶜ) := by
    ext y
    simp only [Set.mem_setOf_eq, Set.mem_preimage, Set.mem_inter_iff, Set.mem_compl_iff, hvt, hvtπ, hm]
    have hy0 : Valued.v (y : F) ≠ 0 := (Valuation.ne_zero_iff _).mpr y.ne_zero
    obtain ⟨k, hk⟩ : ∃ k : ℤ, Valued.v (y : F) = WithZero.exp k := ⟨_, (WithZero.exp_log hy0).symm⟩
    rw [hk, WithZero.exp_le_exp, WithZero.exp_le_exp, WithZero.exp_injective.eq_iff]
    omega
  rw [hset]
  exact ((NumberField.AdelicLevel.isOpen_setOf_valued_le p t ht0).inter
    (NumberField.AdelicLevel.isClosed_setOf_valued_le p (t * π) htπ0).isOpen_compl).preimage
    Units.continuous_val

theorem continuous_comp_valued {X : Type*} [TopologicalSpace X] {ι : Type*}
    (φ : X → ι) (hφ : ∀ i, IsOpen (φ ⁻¹' {i})) (ω : ι → ℂ) : Continuous (ω ∘ φ) := by
  refine continuous_def.mpr fun s _ => ?_
  have : (ω ∘ φ) ⁻¹' s = ⋃ i ∈ ω ⁻¹' s, φ ⁻¹' {i} := by
    ext x; simp
  rw [this]
  exact isOpen_biUnion fun i _ => hφ i

theorem continuous_weightGJ (ω : WithZero (Multiplicative ℤ) → WithZero (Multiplicative ℤ) → ℂ) :
    Continuous fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
      ω (Valued.v (q.2 : F)) (Valued.v ((Matrix.GeneralLinearGroup.det q.1 : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F)) := by
  have h := continuous_comp_valued
    (fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
      (Valued.v (q.2 : F), Valued.v ((Matrix.GeneralLinearGroup.det q.1 : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F)))
    (fun i => ?_) (fun i => ω i.1 i.2)
  · exact h
  · have : (fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
        (Valued.v (q.2 : F), Valued.v ((Matrix.GeneralLinearGroup.det q.1 : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F))) ⁻¹' {i}
        = (fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => q.2) ⁻¹' {y | Valued.v (y : F) = i.1} ∩
          (fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => Matrix.GeneralLinearGroup.det q.1) ⁻¹'
            {y | Valued.v (y : F) = i.2} := by
      ext q; simp [Prod.ext_iff]
    rw [this]
    exact ((isOpen_setOf_valued_units_eq p i.1).preimage continuous_snd).inter
      ((isOpen_setOf_valued_units_eq p i.2).preimage (Matrix.GeneralLinearGroup.continuous_det.comp continuous_fst))

theorem continuous_weightN (ω : WithZero (Multiplicative ℤ) → WithZero (Multiplicative ℤ) → ℂ) :
    Continuous fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
      ω (Valued.v (q.2 : F))⁻¹ (Valued.v (q.2 : F) *
        Valued.v ((Matrix.GeneralLinearGroup.det q.1 : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F)) := by
  have h := continuous_comp_valued
    (fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
      (Valued.v (q.2 : F), Valued.v ((Matrix.GeneralLinearGroup.det q.1 : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F)))
    (fun i => ?_) (fun i => ω i.1⁻¹ (i.1 * i.2))
  · exact h
  · have : (fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
        (Valued.v (q.2 : F), Valued.v ((Matrix.GeneralLinearGroup.det q.1 : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F))) ⁻¹' {i}
        = (fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => q.2) ⁻¹' {y | Valued.v (y : F) = i.1} ∩
          (fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => Matrix.GeneralLinearGroup.det q.1) ⁻¹'
            {y | Valued.v (y : F) = i.2} := by
      ext q; simp [Prod.ext_iff]
    rw [this]
    exact ((isOpen_setOf_valued_units_eq p i.1).preimage continuous_snd).inter
      ((isOpen_setOf_valued_units_eq p i.2).preimage (Matrix.GeneralLinearGroup.continuous_det.comp continuous_fst))

def shear : (HeightOneSpectrum.adicCompletion ℚ p)ˣ × G ≃ᵐ (HeightOneSpectrum.adicCompletion ℚ p)ˣ × G where
  toFun q := (q.1, (diagOne q.1)⁻¹ * q.2)
  invFun q := (q.1, diagOne q.1 * q.2)
  left_inv q := by simp
  right_inv q := by simp
  measurable_toFun := (continuous_fst.prodMk
    (((continuous_diagOne p).comp continuous_fst).inv.mul continuous_snd)).measurable
  measurable_invFun := (continuous_fst.prodMk
    (((continuous_diagOne p).comp continuous_fst).mul continuous_snd)).measurable

theorem shear_apply (q : (HeightOneSpectrum.adicCompletion ℚ p)ˣ × G) : shear p q = (q.1, (diagOne q.1)⁻¹ * q.2) := rfl

theorem measurePreserving_shear (μ₂ : Measure G) [μ₂.IsHaarMeasure] :
    MeasurePreserving (shear p) ((mulHaar p).prod μ₂) ((mulHaar p).prod μ₂) := by
  have h := MeasurePreserving.skew_product (μa := mulHaar p) (μc := μ₂) (μd := μ₂)
    (g := fun (y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) (g : G) => (diagOne y)⁻¹ * g)
    (MeasurePreserving.id (mulHaar p))
    ((((continuous_diagOne p).comp continuous_fst).inv.mul continuous_snd).measurable)
    (Filter.Eventually.of_forall fun y => map_mul_left_eq_self μ₂ _)
  exact h

def outerW (χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ)) (Φ₁ Φ₂ : (Fin 2 → F) → ℂ) (s : ℂ) (g : G) : ℂ :=
  Φ₁ ((g : Mat) 0) * Φ₂ ((g : Mat) 1) * ((χ 0 (Matrix.GeneralLinearGroup.det g) : ℂˣ) : ℂ) *
    ((adet p g : ℝ) : ℂ) ^ (s + 1 / 2)

def innerW (w : G → ℂ) (χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ)) (wt : WithZero (Multiplicative ℤ) → WithZero (Multiplicative ℤ) → ℂ) (s : ℂ) (g : G) (y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : ℂ :=
  wt (Valued.v (y : F)) (Valued.v ((Matrix.GeneralLinearGroup.det g : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F)) *
    w (diagOne y * g) * ((χ 1 y : ℂˣ) : ℂ) * ((modulus (y : F) : ℝ) : ℂ) ^ (s - 1 / 2)

def kerW (w : G → ℂ) (χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ)) (Φ₁ Φ₂ : (Fin 2 → F) → ℂ) (wt : WithZero (Multiplicative ℤ) → WithZero (Multiplicative ℤ) → ℂ) (s : ℂ)
    (q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : ℂ :=
  outerW p χ Φ₁ Φ₂ s q.1 * innerW p w χ wt s q.1 q.2

def kXi (χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ)) (Φ₁ : (Fin 2 → F) → ℂ) (wt : WithZero (Multiplicative ℤ) → WithZero (Multiplicative ℤ) → ℂ) (h : G) (t : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : ℂ :=
  wt (Valued.v (t : F))⁻¹ (Valued.v (t : F) * Valued.v ((Matrix.GeneralLinearGroup.det h : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F)) *
    Φ₁ (fun j : Fin 2 => (t : F) * (h : Mat) 0 j) * ((χ 0 t : ℂˣ) : ℂ) * (((χ 1 t : ℂˣ) : ℂ))⁻¹ *
    ((modulus (t : F) : ℝ) : ℂ)

def cXi (w : G → ℂ) (χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ)) (Φ₂ : (Fin 2 → F) → ℂ) (s : ℂ) (h : G) : ℂ :=
  w h * Φ₂ ((h : Mat) 1) * ((χ 0 (Matrix.GeneralLinearGroup.det h) : ℂˣ) : ℂ) * ((adet p h : ℝ) : ℂ) ^ (s + 1 / 2)

theorem scalar_identity6 (u a : ℝ) (hu : 0 < u) (ha : 0 < a) (s : ℂ) :
    ((u * a : ℝ) : ℂ) ^ (s + 1 / 2) * ((u⁻¹ : ℝ) : ℂ) ^ (s - 1 / 2) = ((u : ℝ) : ℂ) * ((a : ℝ) : ℂ) ^ (s + 1 / 2) := by
  have hu0 : ((u : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hu.ne'
  have ha0 : ((a : ℝ) : ℂ) ≠ 0 := by exact_mod_cast ha.ne'
  have hua0 : ((u * a : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (mul_pos hu ha).ne'
  have hui0 : ((u⁻¹ : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (inv_pos.mpr hu).ne'
  have e1 : ((u * a : ℝ) : ℂ) ^ (s + 1 / 2) = Complex.exp (((Real.log u + Real.log a : ℝ) : ℂ) * (s + 1 / 2)) := by
    rw [Complex.cpow_def_of_ne_zero hua0, ← Complex.ofReal_log (mul_pos hu ha).le, Real.log_mul hu.ne' ha.ne']
  have e2 : ((u⁻¹ : ℝ) : ℂ) ^ (s - 1 / 2) = Complex.exp (((-Real.log u : ℝ) : ℂ) * (s - 1 / 2)) := by
    rw [Complex.cpow_def_of_ne_zero hui0, ← Complex.ofReal_log (inv_pos.mpr hu).le, Real.log_inv]
  have e3 : ((u : ℝ) : ℂ) = Complex.exp (((Real.log u : ℝ) : ℂ)) := by
    rw [← Complex.ofReal_exp, Real.exp_log hu]
  have e4 : ((a : ℝ) : ℂ) ^ (s + 1 / 2) = Complex.exp (((Real.log a : ℝ) : ℂ) * (s + 1 / 2)) := by
    rw [Complex.cpow_def_of_ne_zero ha0, ← Complex.ofReal_log ha.le]
  rw [e1, e2, e4, e3, ← Complex.exp_add, ← Complex.exp_add]
  congr 1
  push_cast
  ring

theorem kerW_shear (w : G → ℂ) (χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ)) (Φ₁ Φ₂ : (Fin 2 → F) → ℂ) (wt : WithZero (Multiplicative ℤ) → WithZero (Multiplicative ℤ) → ℂ) (s : ℂ)
    (y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) (h : G) :
    kerW p w χ Φ₁ Φ₂ wt s ((diagOne y)⁻¹ * h, y) = cXi p w χ Φ₂ s h * kXi p χ Φ₁ wt h y⁻¹ := by
  have hrow0 : ((((diagOne y)⁻¹ * h : G)) : Mat) 0 = fun j => (((y⁻¹ : (HeightOneSpectrum.adicCompletion ℚ p)ˣ)) : F) * (h : Mat) 0 j := by
    rw [← map_inv]; exact funext (row_zero_diagOne_mul p y⁻¹ h)
  have hrow1 : ((((diagOne y)⁻¹ * h : G)) : Mat) 1 = (h : Mat) 1 := by
    rw [← map_inv]; exact row_diagOne_mul p y⁻¹ h
  have hdet : Matrix.GeneralLinearGroup.det ((diagOne y)⁻¹ * h) = y⁻¹ * Matrix.GeneralLinearGroup.det h := by
    rw [← map_inv, map_mul, det_diagOne]
  have hadet : adet p ((diagOne y)⁻¹ * h) = ‖(((y⁻¹ : (HeightOneSpectrum.adicCompletion ℚ p)ˣ)) : F)‖ * adet p h := by
    rw [← map_inv]; exact adet_diagOne_mul p y⁻¹ h
  have hw : w (diagOne y * ((diagOne y)⁻¹ * h)) = w h := by rw [mul_inv_cancel_left]
  have hv : Valued.v (((y⁻¹ : (HeightOneSpectrum.adicCompletion ℚ p)ˣ)) : F) = (Valued.v (y : F))⁻¹ := by
    rw [Units.val_inv_eq_inv_val, map_inv₀]
  simp only [kerW, outerW, innerW, cXi, kXi]
  rw [hrow0, hrow1, hdet, hadet, hw, map_mul (χ 0), Units.val_mul, Units.val_mul, map_mul Valued.v, hv, inv_inv,
    map_inv (χ 1), Units.val_inv_eq_inv_val (χ 1 y), inv_inv, coe_modulus_eq_norm, coe_modulus_eq_norm,
    Units.val_inv_eq_inv_val y, norm_inv]
  have key := scalar_identity6 ‖(y : F)‖⁻¹ (adet p h) (inv_pos.mpr (norm_units_pos p y)) (adet_pos p h) s
  rw [inv_inv] at key
  linear_combination (Φ₁ (fun j => ((y : F))⁻¹ * (h : Mat) 0 j) * Φ₂ ((h : Mat) 1) *
    ((χ 0 y⁻¹ : ℂˣ) : ℂ) * ((χ 0 (Matrix.GeneralLinearGroup.det h) : ℂˣ) : ℂ) *
    wt (Valued.v (y : F)) ((Valued.v (y : F))⁻¹ * Valued.v ((Matrix.GeneralLinearGroup.det h : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F)) *
    w h * ((χ 1 y : ℂˣ) : ℂ)) * key

theorem continuous_coe_modulus_snd :
    Continuous fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
      ((modulus ((q.2 : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F) : ℝ) : ℂ) := by
  have e : (fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
      ((modulus ((q.2 : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F) : ℝ) : ℂ)) =
      fun q => (((‖((q.2 : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F)‖ : ℝ)) : ℂ) := by
    funext q; rw [coe_modulus_eq_norm]
  rw [e]
  exact Complex.continuous_ofReal.comp (continuous_norm.comp (Units.continuous_val.comp continuous_snd))

theorem measurable_kerW {w : G → ℂ} (hw : IsLocallyConstant w)
    {χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ)} (hχ : ∀ i, IsLocallyConstant (χ i))
    {Φ₁ Φ₂ : (Fin 2 → F) → ℂ} (hΦ₁ : IsLocallyConstant Φ₁) (hΦ₂ : IsLocallyConstant Φ₂)
    (wt : WithZero (Multiplicative ℤ) → WithZero (Multiplicative ℤ) → ℂ) (s : ℂ) :
    Measurable (kerW p w χ Φ₁ Φ₂ wt s) := by
  have h1 : Continuous fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => Φ₁ ((q.1 : Mat) 0) :=
    hΦ₁.continuous.comp ((continuous_row p 0).comp continuous_fst)
  have h2 : Continuous fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => Φ₂ ((q.1 : Mat) 1) :=
    hΦ₂.continuous.comp ((continuous_row p 1).comp continuous_fst)
  have h3 : Continuous fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
      ((χ 0 (Matrix.GeneralLinearGroup.det q.1) : ℂˣ) : ℂ) :=
    Units.continuous_val.comp ((hχ 0).continuous.comp (Matrix.GeneralLinearGroup.continuous_det.comp continuous_fst))
  have h4 : Measurable fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => ((adet p q.1 : ℝ) : ℂ) ^ (s + 1 / 2) :=
    ((continuous_modulus_det p).comp continuous_fst).measurable.pow_const _
  have h5 := continuous_weightGJ p wt
  have h6 : Continuous fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => w (diagOne q.2 * q.1) :=
    hw.continuous.comp (((continuous_diagOne p).comp continuous_snd).mul continuous_fst)
  have h7 : Continuous fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => ((χ 1 q.2 : ℂˣ) : ℂ) :=
    Units.continuous_val.comp ((hχ 1).continuous.comp continuous_snd)
  have h8 : Measurable fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
      ((modulus ((q.2 : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F) : ℝ) : ℂ) ^ (s - 1 / 2) :=
    (continuous_coe_modulus_snd p).measurable.pow_const _
  unfold kerW outerW innerW
  exact ((((h1.mul h2).mul h3).measurable).mul h4).mul (((((h5.mul h6).mul h7).measurable).mul h8))

theorem measurable_kXi {χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ)} (hχ : ∀ i, IsLocallyConstant (χ i))
    {Φ₁ : (Fin 2 → F) → ℂ} (hΦ₁ : IsLocallyConstant Φ₁)
    (wt : WithZero (Multiplicative ℤ) → WithZero (Multiplicative ℤ) → ℂ) :
    Measurable fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => kXi p χ Φ₁ wt q.1 q.2 := by
  have h1 := continuous_weightN p wt
  have h2 : Continuous fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
      Φ₁ (fun j : Fin 2 => ((q.2 : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F) * (q.1 : Mat) 0 j) := by
    refine hΦ₁.continuous.comp (continuous_pi fun j => ?_)
    exact (Units.continuous_val.comp continuous_snd).mul ((continuous_entry p 0 j).comp continuous_fst)
  have h3 : Continuous fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => ((χ 0 q.2 : ℂˣ) : ℂ) :=
    Units.continuous_val.comp ((hχ 0).continuous.comp continuous_snd)
  have h4 : Continuous fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => (((χ 1 q.2 : ℂˣ) : ℂ))⁻¹ :=
    (Units.continuous_val.comp ((hχ 1).continuous.comp continuous_snd)).inv₀ (fun q => Units.ne_zero _)
  have h5 := continuous_coe_modulus_snd p
  unfold kXi
  exact ((((h1.mul h2).mul h3).mul h4).mul h5).measurable

theorem measurable_cXi {w : G → ℂ} (hw : IsLocallyConstant w)
    {χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ)} (hχ : ∀ i, IsLocallyConstant (χ i))
    {Φ₂ : (Fin 2 → F) → ℂ} (hΦ₂ : IsLocallyConstant Φ₂) (s : ℂ) :
    Measurable (cXi p w χ Φ₂ s) := by
  have h1 : Continuous w := hw.continuous
  have h2 : Continuous fun g : G => Φ₂ ((g : Mat) 1) := hΦ₂.continuous.comp (continuous_row p 1)
  have h3 : Continuous fun g : G => ((χ 0 (Matrix.GeneralLinearGroup.det g) : ℂˣ) : ℂ) :=
    Units.continuous_val.comp ((hχ 0).continuous.comp Matrix.GeneralLinearGroup.continuous_det)
  have h4 : Measurable fun g : G => ((adet p g : ℝ) : ℂ) ^ (s + 1 / 2) :=
    (continuous_modulus_det p).measurable.pow_const _
  unfold cXi
  exact (((h1.mul h2).mul h3).measurable).mul h4

theorem lintegral_enorm_kerW_one_eq (μ₂ : Measure G) [μ₂.IsHaarMeasure]
    {w : G → ℂ} (hw : IsLocallyConstant w)
    {χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ)} (hχ : ∀ i, IsLocallyConstant (χ i))
    {Φ₁ Φ₂ : (Fin 2 → F) → ℂ} (hΦ₁ : IsLocallyConstant Φ₁) (hΦ₂ : IsLocallyConstant Φ₂) (s : ℂ) :
    ∫⁻ q, ‖kerW p w χ Φ₁ Φ₂ (fun _ _ => 1) s q‖ₑ ∂(μ₂.prod (mulHaar p))
      = ∫⁻ h, ‖cXi p w χ Φ₂ s h‖ₑ * ∫⁻ t, ‖kXi p χ Φ₁ (fun _ _ => 1) h t‖ₑ ∂(mulHaar p) ∂μ₂ := by
  set τ := mulHaar p with hτ
  have hCm : Measurable (cXi p w χ Φ₂ s) := measurable_cXi p hw hχ hΦ₂ s
  have hkm : Measurable fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => kXi p χ Φ₁ (fun _ _ => 1) q.1 q.2⁻¹ := by
    have := (measurable_kXi p hχ hΦ₁ (fun _ _ => 1)).comp
      ((measurable_fst.prodMk measurable_snd.inv :
        Measurable fun q : G × (HeightOneSpectrum.adicCompletion ℚ p)ˣ => (q.1, q.2⁻¹)))
    simpa only [Function.comp_def] using this
  have hFm : Measurable fun q : (HeightOneSpectrum.adicCompletion ℚ p)ˣ × G =>
      ‖cXi p w χ Φ₂ s q.2 * kXi p χ Φ₁ (fun _ _ => 1) q.2 q.1⁻¹‖ₑ :=
    (((hCm.comp measurable_snd).mul (hkm.comp (measurable_snd.prodMk measurable_fst))).enorm)
  have h1 : ∫⁻ q, ‖kerW p w χ Φ₁ Φ₂ (fun _ _ => 1) s q‖ₑ ∂(μ₂.prod τ)
      = ∫⁻ q : (HeightOneSpectrum.adicCompletion ℚ p)ˣ × G, ‖cXi p w χ Φ₂ s q.2 * kXi p χ Φ₁ (fun _ _ => 1) q.2 q.1⁻¹‖ₑ ∂(τ.prod μ₂) := by
    rw [← lintegral_prod_swap]
    rw [← (measurePreserving_shear p μ₂).lintegral_comp_emb (shear p).measurableEmbedding]
    congr 1; funext q
    rw [shear_apply, Prod.swap_prod_mk, kerW_shear]
  have h2 : ∫⁻ q : (HeightOneSpectrum.adicCompletion ℚ p)ˣ × G, ‖cXi p w χ Φ₂ s q.2 * kXi p χ Φ₁ (fun _ _ => 1) q.2 q.1⁻¹‖ₑ ∂(τ.prod μ₂)
      = ∫⁻ h, ‖cXi p w χ Φ₂ s h‖ₑ * ∫⁻ y, ‖kXi p χ Φ₁ (fun _ _ => 1) h y⁻¹‖ₑ ∂τ ∂μ₂ := by
    rw [lintegral_prod_symm _ hFm.aemeasurable]
    congr 1; funext h
    rw [← lintegral_const_mul' _ _ enorm_ne_top]
    congr 1; funext y
    rw [enorm_mul]
  have h3 : ∀ h : G, ∫⁻ y, ‖kXi p χ Φ₁ (fun _ _ => 1) h y⁻¹‖ₑ ∂τ = ∫⁻ t, ‖kXi p χ Φ₁ (fun _ _ => 1) h t‖ₑ ∂τ := by
    intro h
    exact (Measure.measurePreserving_inv τ).lintegral_comp_emb (MeasurableEquiv.inv _).measurableEmbedding
      (fun t => ‖kXi p χ Φ₁ (fun _ _ => 1) h t‖ₑ)
  rw [h1, h2]
  simp_rw [h3]

theorem enorm_cXi (w : G → ℂ) (χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ))
    (Φ₂ : (Fin 2 → F) → ℂ) (s : ℂ) (h : G) :
    ‖cXi p w χ Φ₂ s h‖ₑ = ‖w h‖ₑ * ‖Φ₂ ((h : Mat) 1)‖ₑ * ‖((χ 0 (Matrix.GeneralLinearGroup.det h) : ℂˣ) : ℂ)‖ₑ *
      ENNReal.ofReal ((adet p h) ^ (s.re + 1 / 2)) := by
  simp only [cXi, enorm_mul]
  congr 1
  rw [← ofReal_norm, Complex.norm_cpow_eq_rpow_re_of_pos (adet_pos p h)]
  congr 2
  simp [Complex.add_re]

theorem enorm_kXi_one (χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ))
    (Φ₁ : (Fin 2 → F) → ℂ) (h : G) (t : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) :
    ‖kXi p χ Φ₁ (fun _ _ => 1) h t‖ₑ = ‖Φ₁ (fun j : Fin 2 => (t : F) * (h : Mat) 0 j)‖ₑ *
      ‖((χ 0 t : ℂˣ) : ℂ)‖ₑ * ‖(((χ 1 t : ℂˣ) : ℂ))⁻¹‖ₑ * ENNReal.ofReal ((modulus (t : F) : ℝ)) := by
  simp only [kXi, one_mul, enorm_mul]
  congr 1
  rw [← ofReal_norm, Complex.norm_real, Real.norm_of_nonneg (NNReal.coe_nonneg _)]

end Main

end GJPC_T
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_lintegral_prod_enorm_row_mul_row_mul_cpow_mul_whittaker_diagOne_eq_lintegral_shear_and_integrable_of_lt_top.GJPC_T"

theorem solution
    (p : HeightOneSpectrum (𝓞 ℚ))
    (w : GL (Fin 2) (p.adicCompletion ℚ) → ℂ) (hw : IsLocallyConstant w)
    (χ : Fin 2 → ((p.adicCompletion ℚ)ˣ →* ℂˣ)) (hχ : ∀ i, IsLocallyConstant (χ i))
    (Φ₁ : (Fin 2 → p.adicCompletion ℚ) → ℂ) (hΦ₁ : IsLocallyConstant Φ₁)
    (Φ₂ : (Fin 2 → p.adicCompletion ℚ) → ℂ) (hΦ₂ : IsLocallyConstant Φ₂)
    (s : ℂ) :
    letI := localBorel ℚ p
    letI := localGLBorel ℚ p
    haveI := borelSpace_localGLBorel ℚ p
    ∀ (μ₂ : Measure (GL (Fin 2) (p.adicCompletion ℚ))) [μ₂.IsHaarMeasure],
      (∫⁻ q : GL (Fin 2) (p.adicCompletion ℚ) × (p.adicCompletion ℚ)ˣ,
          ‖Φ₁ ((q.1 : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 0) * Φ₂ ((q.1 : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 1) *
                ((χ 0 (Matrix.GeneralLinearGroup.det q.1) : ℂˣ) : ℂ) *
                ((modulus ((Matrix.GeneralLinearGroup.det q.1 : (p.adicCompletion ℚ)ˣ) : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (s + 1 / 2) *
              (w (diagOne q.2 * q.1) * ((χ 1 q.2 : ℂˣ) : ℂ) * ((modulus (q.2 : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (s - 1 / 2))‖ₑ
          ∂(μ₂.prod (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))))
        = ∫⁻ h : GL (Fin 2) (p.adicCompletion ℚ),
            ‖w h‖ₑ * ‖Φ₂ ((h : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 1)‖ₑ *
              ‖((χ 0 (Matrix.GeneralLinearGroup.det h) : ℂˣ) : ℂ)‖ₑ *
              ENNReal.ofReal (((modulus ((Matrix.GeneralLinearGroup.det h : (p.adicCompletion ℚ)ˣ) : p.adicCompletion ℚ) : ℝ)) ^ (s.re + 1 / 2)) *
            ∫⁻ t : (p.adicCompletion ℚ)ˣ,
              ‖Φ₁ (fun j : Fin 2 => (t : p.adicCompletion ℚ) * (h : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 0 j)‖ₑ *
                ‖((χ 0 t : ℂˣ) : ℂ)‖ₑ * ‖(((χ 1 t : ℂˣ) : ℂ))⁻¹‖ₑ *
                ENNReal.ofReal ((modulus (t : p.adicCompletion ℚ) : ℝ))
              ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))) ∂μ₂) ∧
      ((∫⁻ h : GL (Fin 2) (p.adicCompletion ℚ),
            ‖w h‖ₑ * ‖Φ₂ ((h : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 1)‖ₑ *
              ‖((χ 0 (Matrix.GeneralLinearGroup.det h) : ℂˣ) : ℂ)‖ₑ *
              ENNReal.ofReal (((modulus ((Matrix.GeneralLinearGroup.det h : (p.adicCompletion ℚ)ˣ) : p.adicCompletion ℚ) : ℝ)) ^ (s.re + 1 / 2)) *
            ∫⁻ t : (p.adicCompletion ℚ)ˣ,
              ‖Φ₁ (fun j : Fin 2 => (t : p.adicCompletion ℚ) * (h : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 0 j)‖ₑ *
                ‖((χ 0 t : ℂˣ) : ℂ)‖ₑ * ‖(((χ 1 t : ℂˣ) : ℂ))⁻¹‖ₑ *
                ENNReal.ofReal ((modulus (t : p.adicCompletion ℚ) : ℝ))
              ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))) ∂μ₂) < ⊤ →
        Integrable (fun q : GL (Fin 2) (p.adicCompletion ℚ) × (p.adicCompletion ℚ)ˣ =>
            Φ₁ ((q.1 : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 0) * Φ₂ ((q.1 : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 1) *
                ((χ 0 (Matrix.GeneralLinearGroup.det q.1) : ℂˣ) : ℂ) *
                ((modulus ((Matrix.GeneralLinearGroup.det q.1 : (p.adicCompletion ℚ)ˣ) : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (s + 1 / 2) *
              (w (diagOne q.2 * q.1) * ((χ 1 q.2 : ℂˣ) : ℂ) * ((modulus (q.2 : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (s - 1 / 2)))
          (μ₂.prod (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))))) := by
  intro μ₂ _
  letI : MeasurableSpace (p.adicCompletion ℚ) := localBorel ℚ p
  letI : MeasurableSpace (GL (Fin 2) (p.adicCompletion ℚ)) := localGLBorel ℚ p
  haveI : BorelSpace (GL (Fin 2) (p.adicCompletion ℚ)) := borelSpace_localGLBorel ℚ p
  have hK : ∀ q : GL (Fin 2) (p.adicCompletion ℚ) × (p.adicCompletion ℚ)ˣ,
      Φ₁ ((q.1 : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 0) * Φ₂ ((q.1 : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 1) *
                ((χ 0 (Matrix.GeneralLinearGroup.det q.1) : ℂˣ) : ℂ) *
                ((modulus ((Matrix.GeneralLinearGroup.det q.1 : (p.adicCompletion ℚ)ˣ) : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (s + 1 / 2) *
              (w (diagOne q.2 * q.1) * ((χ 1 q.2 : ℂˣ) : ℂ) * ((modulus (q.2 : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (s - 1 / 2))
        = GJPC_T.kerW p w χ Φ₁ Φ₂ (fun _ _ => 1) s q := by
    intro q
    simp only [GJPC_T.kerW, GJPC_T.outerW, GJPC_T.innerW, one_mul]
    rfl
  have hM : ∀ h : GL (Fin 2) (p.adicCompletion ℚ),
      ‖GJPC_T.cXi p w χ Φ₂ s h‖ₑ * ∫⁻ t, ‖GJPC_T.kXi p χ Φ₁ (fun _ _ => 1) h t‖ₑ ∂(GJPC_T.mulHaar p)
        = ‖w h‖ₑ * ‖Φ₂ ((h : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 1)‖ₑ *
              ‖((χ 0 (Matrix.GeneralLinearGroup.det h) : ℂˣ) : ℂ)‖ₑ *
              ENNReal.ofReal (((modulus ((Matrix.GeneralLinearGroup.det h : (p.adicCompletion ℚ)ˣ) : p.adicCompletion ℚ) : ℝ)) ^ (s.re + 1 / 2)) *
            ∫⁻ t : (p.adicCompletion ℚ)ˣ,
              ‖Φ₁ (fun j : Fin 2 => (t : p.adicCompletion ℚ) * (h : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 0 j)‖ₑ *
                ‖((χ 0 t : ℂˣ) : ℂ)‖ₑ * ‖(((χ 1 t : ℂˣ) : ℂ))⁻¹‖ₑ *
                ENNReal.ofReal ((modulus (t : p.adicCompletion ℚ) : ℝ))
              ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))) := by
    intro h
    rw [GJPC_T.enorm_cXi]
    simp_rw [GJPC_T.enorm_kXi_one]
    rfl
  have hEq := GJPC_T.lintegral_enorm_kerW_one_eq p μ₂ hw hχ hΦ₁ hΦ₂ s
  simp_rw [hM] at hEq
  refine ⟨?_, fun hfin => ?_⟩
  · simp_rw [hK]
    exact hEq
  · have e : (fun q : GL (Fin 2) (p.adicCompletion ℚ) × (p.adicCompletion ℚ)ˣ =>
        Φ₁ ((q.1 : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 0) * Φ₂ ((q.1 : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 1) *
                ((χ 0 (Matrix.GeneralLinearGroup.det q.1) : ℂˣ) : ℂ) *
                ((modulus ((Matrix.GeneralLinearGroup.det q.1 : (p.adicCompletion ℚ)ˣ) : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (s + 1 / 2) *
              (w (diagOne q.2 * q.1) * ((χ 1 q.2 : ℂˣ) : ℂ) * ((modulus (q.2 : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (s - 1 / 2))) = GJPC_T.kerW p w χ Φ₁ Φ₂ (fun _ _ => 1) s := funext hK
    rw [e]
    refine ⟨(GJPC_T.measurable_kerW p hw hχ hΦ₁ hΦ₂ _ s).aestronglyMeasurable, ?_⟩
    show ∫⁻ q, ‖GJPC_T.kerW p w χ Φ₁ Φ₂ (fun _ _ => 1) s q‖ₑ ∂(μ₂.prod (GJPC_T.mulHaar p)) < ⊤
    rw [hEq]
    exact hfin
