module
public import Mathlib
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries2
public import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import Definitions.Def_AutomorphicForm_SmoothingKernel
public import Definitions.Def_HaarQuotient
public import Theorems.Thm_HaarQuotient_integrable_setIntegral_mul_out_and_setIntegral_eq_integral_setIntegral_mul_out
public import Theorems.Thm_LanglandsTunnell_TateLocal_modulus_adicCompletion_eq_nnnorm
public import Theorems.Thm_LanglandsTunnell_TateLocal_isHaarMeasure_comap_val_mulMeasure
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_RankinSelberg_exists_pos_forall_integral_dual_jacquetIntegral_godementSection_mul_row_eq_mul_integral_rot_row_mul_row_mul_dualTorusZeta

set_option autoImplicit false

open MeasureTheory IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.TateLocal LanglandsTunnell.CubicInduction

open NumberField.AdelicLevel (diagOne)
open scoped ENNReal NNReal Pointwise

noncomputable section

namespace RS22GodementRefoldDual

section LocalField

variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => (HeightOneSpectrum.adicCompletion ℚ p)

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

abbrev unip : Subgroup G := (unipotentGL2Hom (R := HeightOneSpectrum.adicCompletion ℚ p)).range

theorem coe_unip_eq :
    ((unip p : Subgroup G) : Set G) = {g : G | (g : Mat) 0 0 = 1 ∧ (g : Mat) 1 0 = 0 ∧ (g : Mat) 1 1 = 1} := by
  ext g
  simp only [SetLike.mem_coe, Set.mem_setOf_eq]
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
  simp only [SetLike.mem_coe, Set.mem_setOf_eq]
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

theorem continuous_diagOne : Continuous fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ => (diagOne y : G) := by
  rw [Units.continuous_iff]
  constructor
  · show Continuous fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ => ((diagOne y : G) : Mat)
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp [coe_diagOne] <;>
      first | exact continuous_const | exact Units.continuous_val
  · have h : (fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ => (((diagOne y : G)⁻¹ : G) : Mat)) =
        fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ =>
          Matrix.diagonal ![((y⁻¹ : (HeightOneSpectrum.adicCompletion ℚ p)ˣ) : F), 1] :=
      funext fun y => rfl
    show Continuous fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ => (((diagOne y : G)⁻¹ : G) : Mat)
    rw [h]
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp <;>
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

scoped instance isMulRightInvariant_mulHaar : (mulHaar p).IsMulRightInvariant := by
  refine ⟨fun y₀ => ?_⟩
  have h : (fun y : (HeightOneSpectrum.adicCompletion ℚ p)ˣ => y * y₀) = fun y => y₀ * y := funext fun y => mul_comm y y₀
  rw [h]
  exact map_mul_left_eq_self (mulHaar p) y₀

end Main

end RS22GodementRefoldDual
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_pos_forall_integral_dual_jacquetIntegral_godementSection_mul_row_eq_mul_integral_rot_row_mul_row_mul_dualTorusZeta.RS22GodementRefoldDual"

