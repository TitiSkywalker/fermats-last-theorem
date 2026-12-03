import Definitions.Def_AutomorphicForm_WeightedOrbitalRelation
import Definitions.Def_AutomorphicForm_LocalWeightedOrbital
import Theorems.Thm_LocalGL2_iwasawa_decomposition
import Definitions.Def_LocalLanglands_CartanDecomposition
import P2M.Sol.S_MeasureTheory_integrable_and_integral_mul_mul_eq_of_integral_subgroup_translate_eq_one_of_continuous
import Theorems.Thm_AutomorphicForm_localHaar_setOf_unipotentGL2_mul_eq_relIndex_and_setIntegral_weight_eq_of_norm_eq_inv
import Theorems.Thm_AutomorphicForm_twistedCentralizer_diagUnits2_eq_map_toTensorGL_centralizer_of_normString_eq_of_isUnit_sub
import Theorems.Thm_AutomorphicForm_mem_semiLocalIntegralSet_iff_and_semiLocalHaar_doubleCoset_localEmbed_eq_localHaar_and_map_baseChangeAlgEquiv_eq_smul_pi
import Theorems.Thm_AutomorphicForm_exists_isCompact_forall_exists_includeRight_mul_mem_of_sigmaTensor_mul_inv_mem_adicCompletion
import Definitions.Def_AutomorphicForm_ConstantTerm
import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
import P2M.Util
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
namespace P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

open MeasureTheory NumberField IsDedekindDomain TopologicalSpace Filter Set
open scoped NNReal ENNReal
open LanglandsTunnell.CubicInduction (diagUnits2)

noncomputable section

namespace P2mUnitWeightK

open AutomorphicForm

section Norms

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

abbrev qv : ℝ := (Ideal.absNorm v.asIdeal : ℝ)

theorem one_lt_qv : 1 < qv K v := by
  have := NumberField.HeightOneSpectrum.one_lt_absNorm v
  unfold qv
  exact_mod_cast this

theorem qv_pos : 0 < qv K v := lt_trans zero_lt_one (one_lt_qv K v)

theorem qv_ne_zero : qv K v ≠ 0 := (qv_pos K v).ne'

theorem mem_integers_iff_norm (y : v.adicCompletion K) :
    y ∈ v.adicCompletionIntegers K ↔ ‖y‖ ≤ 1 := by
  rw [HeightOneSpectrum.mem_adicCompletionIntegers, Valued.toNormedField.norm_le_one_iff]

theorem exists_norm_eq_zpow {x : v.adicCompletion K} (hx : x ≠ 0) : ∃ n : ℤ, ‖x‖ = qv K v ^ n := by
  have hv0 : (Valued.v x : WithZero (Multiplicative ℤ)) ≠ 0 :=
    (Valuation.ne_zero_iff _).2 hx
  refine ⟨Multiplicative.toAdd (WithZero.unzero hv0), ?_⟩
  rw [NumberField.FinitePlace.norm_def, WithZeroMulInt.toNNReal_neg_apply _ hv0]
  push_cast
  rfl

theorem norm_eq_zero_or_zpow (x : v.adicCompletion K) : ‖x‖ = 0 ∨ ∃ n : ℤ, ‖x‖ = qv K v ^ n := by
  by_cases hx : x = 0
  · exact Or.inl (by rw [hx, norm_zero])
  · exact Or.inr (exists_norm_eq_zpow K v hx)

theorem exists_norm_eq_inv : ∃ ϖ : v.adicCompletion K, ‖ϖ‖ = (qv K v)⁻¹ := by
  obtain ⟨π, hπ⟩ := HeightOneSpectrum.valuation_exists_uniformizer K v
  refine ⟨(π : v.adicCompletion K), ?_⟩
  have hval : (Valued.v (π : v.adicCompletion K) : WithZero (Multiplicative ℤ)) = WithZero.exp (-1) := by
    rw [HeightOneSpectrum.valuedAdicCompletion_eq_valuation']
    exact hπ
  have hv0 : (Valued.v (π : v.adicCompletion K) : WithZero (Multiplicative ℤ)) ≠ 0 := by
    rw [hval]; exact WithZero.coe_ne_zero
  rw [NumberField.FinitePlace.norm_def, WithZeroMulInt.toNNReal_neg_apply _ hv0]
  push_cast
  have h3 : WithZero.unzero hv0 = Multiplicative.ofAdd (-1 : ℤ) := by
    apply WithZero.coe_injective
    rw [WithZero.coe_unzero hv0, hval]
    rfl
  have : Multiplicative.toAdd (WithZero.unzero hv0) = -1 := by rw [h3]; rfl
  rw [this, zpow_neg, zpow_one]

end Norms

section Residue

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

abbrev kv : Type := IsLocalRing.ResidueField (v.adicCompletionIntegers K)

scoped instance : Finite (kv K v) := inferInstance

noncomputable scoped instance : Fintype (kv K v) := Fintype.ofFinite _

def rep (c : kv K v) : v.adicCompletion K :=
  ((Function.surjInv (IsLocalRing.residue_surjective (R := v.adicCompletionIntegers K)) c :
    v.adicCompletionIntegers K) : v.adicCompletion K)

end Residue

section IntegralPoints

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v

theorem norm_entry_le_one_of_mem {g : GL (Fin 2) Kv} (hg : g ∈ localIntegralSet K v)
    (i j : Fin 2) : ‖(g : Matrix (Fin 2) (Fin 2) Kv) i j‖ ≤ 1 :=
  (mem_integers_iff_norm K v _).1 (((mem_localIntegralSet K v).1 hg).1 i j)

theorem norm_inv_entry_le_one_of_mem {g : GL (Fin 2) Kv} (hg : g ∈ localIntegralSet K v)
    (i j : Fin 2) : ‖((g⁻¹ : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv) i j‖ ≤ 1 :=
  (mem_integers_iff_norm K v _).1 (((mem_localIntegralSet K v).1 hg).2 i j)

theorem norm_det_le_mul_max (M : Matrix (Fin 2) (Fin 2) Kv) :
    ‖M.det‖ ≤ max ‖M 0 0‖ ‖M 0 1‖ * max ‖M 1 0‖ ‖M 1 1‖ := by
  rw [Matrix.det_fin_two, sub_eq_add_neg]
  refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le ?_ ?_)
  · rw [norm_mul]
    exact mul_le_mul (le_max_left _ _) (le_max_right _ _) (norm_nonneg _)
      ((norm_nonneg _).trans (le_max_left _ _))
  · rw [norm_neg, norm_mul]
    exact mul_le_mul (le_max_right _ _) (le_max_left _ _) (norm_nonneg _)
      ((norm_nonneg _).trans (le_max_left _ _))

theorem norm_det_le_one {M : Matrix (Fin 2) (Fin 2) Kv} (hM : ∀ i j, ‖M i j‖ ≤ 1) : ‖M.det‖ ≤ 1 :=
  (norm_det_le_mul_max K v M).trans
    (mul_le_one₀ (max_le (hM 0 0) (hM 0 1)) (le_max_of_le_left (norm_nonneg _)) (max_le (hM 1 0) (hM 1 1)))

theorem norm_det_mul_norm_det_inv (g : GL (Fin 2) Kv) :
    ‖(g : Matrix (Fin 2) (Fin 2) Kv).det‖ * ‖((g⁻¹ : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv).det‖ = 1 := by
  rw [← norm_mul, ← Matrix.det_mul, ← Units.val_mul, mul_inv_cancel, Units.val_one, Matrix.det_one, norm_one]

theorem norm_det_eq_one_of_mem {g : GL (Fin 2) Kv} (hg : g ∈ localIntegralSet K v) :
    ‖(g : Matrix (Fin 2) (Fin 2) Kv).det‖ = 1 := by
  have h1 : ‖(g : Matrix (Fin 2) (Fin 2) Kv).det‖ ≤ 1 := norm_det_le_one K v (norm_entry_le_one_of_mem K v hg)
  have h2 : ‖((g⁻¹ : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv).det‖ ≤ 1 :=
    norm_det_le_one K v (norm_inv_entry_le_one_of_mem K v hg)
  have hn := norm_det_mul_norm_det_inv K v g
  by_contra hne
  have hlt : ‖(g : Matrix (Fin 2) (Fin 2) Kv).det‖ < 1 := lt_of_le_of_ne h1 hne
  exact (mul_lt_one_of_nonneg_of_lt_one_left (norm_nonneg _) hlt h2).ne hn

theorem mem_localIntegralSet_of_norm {g : GL (Fin 2) Kv}
    (h1 : ∀ i j, ‖(g : Matrix (Fin 2) (Fin 2) Kv) i j‖ ≤ 1)
    (h2 : ‖(g : Matrix (Fin 2) (Fin 2) Kv).det‖ = 1) : g ∈ localIntegralSet K v := by
  refine (mem_localIntegralSet K v).2 ⟨fun i j => (mem_integers_iff_norm K v _).2 (h1 i j), fun i j => ?_⟩
  rw [mem_integers_iff_norm, Matrix.coe_units_inv, Matrix.inv_def, Matrix.adjugate_fin_two, Ring.inverse_eq_inv',
    Matrix.smul_apply, smul_eq_mul, norm_mul, norm_inv, h2, inv_one, one_mul]
  fin_cases i <;> fin_cases j
  · exact h1 1 1
  · simpa using h1 0 1
  · simpa using h1 1 0
  · exact h1 0 0

theorem mem_localIntegralSet_iff_norm (g : GL (Fin 2) Kv) :
    g ∈ localIntegralSet K v ↔ (∀ i j, ‖(g : Matrix (Fin 2) (Fin 2) Kv) i j‖ ≤ 1) ∧
      ‖(g : Matrix (Fin 2) (Fin 2) Kv).det‖ = 1 :=
  ⟨fun hg => ⟨norm_entry_le_one_of_mem K v hg, norm_det_eq_one_of_mem K v hg⟩,
    fun h => mem_localIntegralSet_of_norm K v h.1 h.2⟩

end IntegralPoints

section Algebra

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v

theorem mem_centralizer_iff {a b : Kvˣ} (hab : a ≠ b) (t : GL (Fin 2) Kv) :
    t ∈ localCentralizer K v (diagUnits2 a b) ↔
      (t : Matrix (Fin 2) (Fin 2) Kv) 0 1 = 0 ∧ (t : Matrix (Fin 2) (Fin 2) Kv) 1 0 = 0 := by
  rw [localCentralizer, Subgroup.mem_centralizer_singleton_iff]
  have hab' : (a : Kv) ≠ b := fun h => hab (Units.ext h)
  have hba : (b : Kv) - a ≠ 0 := sub_ne_zero.2 (Ne.symm hab')
  constructor
  · intro h
    have h' := congrArg (fun g : GL (Fin 2) Kv => (g : Matrix (Fin 2) (Fin 2) Kv)) h
    simp only [Units.val_mul, LanglandsTunnell.CubicInduction.coe_diagUnits2] at h'
    have e01 := congrFun (congrFun h' 0) 1
    have e10 := congrFun (congrFun h' 1) 0
    simp [Matrix.mul_apply, Fin.sum_univ_two] at e01 e10
    refine ⟨?_, ?_⟩
    · have : (t : Matrix (Fin 2) (Fin 2) Kv) 0 1 * ((b : Kv) - a) = 0 := by
        rw [mul_sub, sub_eq_zero, e01, mul_comm]
      exact (mul_eq_zero.1 this).resolve_right hba
    · have : (t : Matrix (Fin 2) (Fin 2) Kv) 1 0 * ((b : Kv) - a) = 0 := by
        rw [mul_sub, sub_eq_zero, mul_comm, e10]
      exact (mul_eq_zero.1 this).resolve_right hba
  · rintro ⟨h01, h10⟩
    apply Units.ext
    simp only [Units.val_mul, LanglandsTunnell.CubicInduction.coe_diagUnits2]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, h01, h10, mul_comm]

theorem centralizer_entries {a b : Kvˣ} (hab : a ≠ b) (t : localCentralizer K v (diagUnits2 a b)) :
    ((t : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv) 0 1 = 0 ∧
      ((t : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv) 1 0 = 0 :=
  (mem_centralizer_iff K v hab _).1 t.2

theorem centralizer_diag_ne_zero {a b : Kvˣ} (hab : a ≠ b) (t : localCentralizer K v (diagUnits2 a b)) :
    ((t : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv) 0 0 ≠ 0 ∧
      ((t : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv) 1 1 ≠ 0 := by
  obtain ⟨h01, h10⟩ := centralizer_entries K v hab t
  have hdet : ((t : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv).det ≠ 0 :=
    (Matrix.isUnits_det_units (t : GL (Fin 2) Kv)).ne_zero
  rw [Matrix.det_fin_two, h01, zero_mul, sub_zero] at hdet
  exact ⟨left_ne_zero_of_mul hdet, right_ne_zero_of_mul hdet⟩

theorem diagUnits2_mem_centralizer {a b : Kvˣ} (hab : a ≠ b) (t₁ t₂ : Kvˣ) :
    diagUnits2 t₁ t₂ ∈ localCentralizer K v (diagUnits2 a b) := by
  rw [mem_centralizer_iff K v hab, LanglandsTunnell.CubicInduction.coe_diagUnits2]
  simp

theorem centralizer_eq_diagUnits2 {a b : Kvˣ} (hab : a ≠ b) (t : localCentralizer K v (diagUnits2 a b)) :
    (t : GL (Fin 2) Kv) =
      diagUnits2 (Units.mk0 _ (centralizer_diag_ne_zero K v hab t).1)
        (Units.mk0 _ (centralizer_diag_ne_zero K v hab t).2) := by
  obtain ⟨h01, h10⟩ := centralizer_entries K v hab t
  apply Units.ext
  rw [LanglandsTunnell.CubicInduction.coe_diagUnits2]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [h01, h10]

theorem unipotentGL2_inv (y : Kv) : (unipotentGL2 y)⁻¹ = unipotentGL2 (-y) := by
  rw [eq_comm, ← mul_eq_one_iff_eq_inv, ← unipotentGL2_add, neg_add_cancel, unipotentGL2_zero]

theorem coe_unipotent_conj (a b : Kvˣ) (y : Kv) :
    (((unipotentGL2 y)⁻¹ * diagUnits2 a b * unipotentGL2 y : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv) =
      !![(a : Kv), ((a : Kv) - b) * y; 0, (b : Kv)] := by
  rw [unipotentGL2_inv, Units.val_mul, Units.val_mul, LanglandsTunnell.CubicInduction.coe_diagUnits2,
    unipotentGL2_coe, unipotentGL2_coe]
  ext i j
  fin_cases i <;> fin_cases j <;> (simp [Matrix.mul_apply, Fin.sum_univ_two]; try ring)

theorem unipotent_conj_mem_iff (a b : Kvˣ) (y : Kv) :
    (unipotentGL2 y)⁻¹ * diagUnits2 a b * unipotentGL2 y ∈ localIntegralSet K v ↔
      ‖(a : Kv)‖ = 1 ∧ ‖(b : Kv)‖ = 1 ∧ ‖((a : Kv) - b) * y‖ ≤ 1 := by
  rw [mem_localIntegralSet_iff_norm, coe_unipotent_conj, Matrix.det_fin_two_of]
  simp only [mul_zero, sub_zero, norm_mul]
  constructor
  · rintro ⟨h1, h2⟩
    have ha : ‖(a : Kv)‖ ≤ 1 := by simpa using h1 0 0
    have hb : ‖(b : Kv)‖ ≤ 1 := by simpa using h1 1 1
    have hy : ‖(a : Kv) - b‖ * ‖y‖ ≤ 1 := by simpa using h1 0 1
    have ha1 : ‖(a : Kv)‖ = 1 := by
      by_contra hne
      exact (mul_lt_one_of_nonneg_of_lt_one_left (norm_nonneg _) (lt_of_le_of_ne ha hne) hb).ne h2
    exact ⟨ha1, by rwa [ha1, one_mul] at h2, hy⟩
  · rintro ⟨ha, hb, hy⟩
    refine ⟨fun i j => ?_, by rw [ha, hb, one_mul]⟩
    fin_cases i <;> fin_cases j
    · simpa using ha.le
    · simpa using hy
    · simp
    · simpa using hb.le

end Algebra

section Iwasawa

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v

end Iwasawa

namespace WeightKit

open AutomorphicForm.LocalWeight

variable {F : Type*} [NormedField F]

section Ultra

variable [IsUltrametricDist F]

end Ultra

end WeightKit

section Shells

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v

theorem secondCountableTopology_GL : SecondCountableTopology (GL (Fin 2) Kv) := by
  haveI : SecondCountableTopology (Matrix (Fin 2) (Fin 2) Kv) :=
    inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → Kv))
  haveI : SecondCountableTopology (Matrix (Fin 2) (Fin 2) Kv)ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.isInducing.secondCountableTopology
  exact Units.isEmbedding_embedProduct.isInducing.secondCountableTopology

attribute [local instance] AutomorphicForm.localGLBorel AutomorphicForm.borelSpace_localGLBorel
  AutomorphicForm.isHaarMeasure_localHaar AutomorphicForm.locallyCompactSpace_localGL secondCountableTopology_GL

def U (s : ℕ) : Set (GL (Fin 2) Kv) :=
  {x | ∃ (y : Kv) (k : GL (Fin 2) Kv), ‖y‖ ≤ qv K v ^ s ∧ k ∈ localIntegralSet K v ∧ x = unipotentGL2 y * k}

theorem uniformizer_ne_zero {ϖ : Kv} (hϖ : ‖ϖ‖ = (qv K v)⁻¹) : ϖ ≠ 0 := by
  intro h; rw [h, norm_zero] at hϖ; exact (inv_ne_zero (qv_ne_zero K v)) hϖ.symm

end Shells

section SectionFn

open scoped Classical

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v

attribute [local instance] AutomorphicForm.localGLBorel AutomorphicForm.borelSpace_localGLBorel
  AutomorphicForm.isHaarMeasure_localHaar AutomorphicForm.locallyCompactSpace_localGL secondCountableTopology_GL

private theorem _root_.P2mUnitWeightK.diagUnits2_mul_diagUnits2 (s₁ s₂ t₁ t₂ : Kvˣ) :
    diagUnits2 s₁ s₂ * diagUnits2 t₁ t₂ = (diagUnits2 (s₁ * t₁) (s₂ * t₂) : GL (Fin 2) Kv) := by
  apply Units.ext
  simp only [Units.val_mul, LanglandsTunnell.CubicInduction.coe_diagUnits2]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

p2m_export "P2mUnitWeightK" "diagUnits2_mul_diagUnits2"

private theorem _root_.P2mUnitWeightK.diagUnits2_mem_iff (t₁ t₂ : Kvˣ) :
    diagUnits2 t₁ t₂ ∈ localIntegralSet K v ↔ ‖(t₁ : Kv)‖ = 1 ∧ ‖(t₂ : Kv)‖ = 1 := by
  have := unipotent_conj_mem_iff K v t₁ t₂ 0
  rw [unipotentGL2_zero, inv_one, one_mul, mul_one] at this
  rw [this]
  simp

p2m_export "P2mUnitWeightK" "diagUnits2_mem_iff"

variable {K v}

variable (K v)

end SectionFn

section Main

open scoped Classical

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v

attribute [local instance] AutomorphicForm.localGLBorel AutomorphicForm.borelSpace_localGLBorel
  AutomorphicForm.isHaarMeasure_localHaar AutomorphicForm.locallyCompactSpace_localGL secondCountableTopology_GL

end Main

end P2mUnitWeightK
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

end
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

open MeasureTheory NumberField IsDedekindDomain TopologicalSpace Filter Set
open scoped NNReal ENNReal
open LanglandsTunnell.CubicInduction (diagUnits2)

noncomputable section

namespace P2mInertUnitE2

open AutomorphicForm

section Norms

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

private abbrev _root_.P2mInertUnitE2.qv : ℝ := (Ideal.absNorm v.asIdeal : ℝ)

p2m_export "P2mInertUnitE2" "qv"
private theorem _root_.P2mInertUnitE2.one_lt_qv : 1 < qv K v := by
  have := NumberField.HeightOneSpectrum.one_lt_absNorm v
  unfold qv
  exact_mod_cast this

p2m_export "P2mInertUnitE2" "one_lt_qv"
private theorem _root_.P2mInertUnitE2.qv_pos : 0 < qv K v := lt_trans zero_lt_one (one_lt_qv K v)

p2m_export "P2mInertUnitE2" "qv_pos"
private theorem _root_.P2mInertUnitE2.qv_ne_zero : qv K v ≠ 0 := (qv_pos K v).ne'

p2m_export "P2mInertUnitE2" "qv_ne_zero"
theorem mem_integers_iff_norm (y : v.adicCompletion K) :
    y ∈ v.adicCompletionIntegers K ↔ ‖y‖ ≤ 1 := by
  rw [HeightOneSpectrum.mem_adicCompletionIntegers, Valued.toNormedField.norm_le_one_iff]

theorem exists_norm_eq_zpow_and_v_eq {x : v.adicCompletion K} (hx : x ≠ 0) :
    ∃ k : ℤ, ‖x‖ = qv K v ^ k ∧ (Valued.v x : WithZero (Multiplicative ℤ)) = WithZero.exp k := by
  have hv0 : (Valued.v x : WithZero (Multiplicative ℤ)) ≠ 0 := (Valuation.ne_zero_iff _).2 hx
  refine ⟨Multiplicative.toAdd (WithZero.unzero hv0), ?_, ?_⟩
  · rw [NumberField.FinitePlace.norm_def, WithZeroMulInt.toNNReal_neg_apply _ hv0]
    push_cast
    rfl
  · conv_lhs => rw [← WithZero.coe_unzero hv0]
    rfl

private theorem _root_.P2mInertUnitE2.norm_eq_zero_or_zpow (x : v.adicCompletion K) : ‖x‖ = 0 ∨ ∃ n : ℤ, ‖x‖ = qv K v ^ n := by
  by_cases hx : x = 0
  · exact Or.inl (by rw [hx, norm_zero])
  · obtain ⟨k, hk, -⟩ := exists_norm_eq_zpow_and_v_eq K v hx
    exact Or.inr ⟨k, hk⟩

p2m_export "P2mInertUnitE2" "norm_eq_zero_or_zpow"

theorem v_eq_exp_of_norm_eq_zpow {x : v.adicCompletion K} {k : ℤ} (h : ‖x‖ = qv K v ^ k) :
    (Valued.v x : WithZero (Multiplicative ℤ)) = WithZero.exp k := by
  have hx : x ≠ 0 := by
    intro hx
    rw [hx, norm_zero] at h
    exact (zpow_pos (qv_pos K v) k).ne h
  obtain ⟨k', hk', hv⟩ := exists_norm_eq_zpow_and_v_eq K v hx
  rw [hk'] at h
  have hk : k' = k := zpow_right_injective₀ (qv_pos K v) (one_lt_qv K v).ne' h
  rw [hv, hk]

theorem norm_eq_zpow_of_v_eq_exp {x : v.adicCompletion K} {k : ℤ}
    (h : (Valued.v x : WithZero (Multiplicative ℤ)) = WithZero.exp k) : ‖x‖ = qv K v ^ k := by
  have hx : x ≠ 0 := by
    intro hx
    rw [hx, map_zero] at h
    exact WithZero.coe_ne_zero h.symm
  obtain ⟨k', hk', hv⟩ := exists_norm_eq_zpow_and_v_eq K v hx
  rw [hv] at h
  have : k' = k := WithZero.exp_injective h
  rw [hk', this]

theorem norm_eq_one_iff_v (x : v.adicCompletion K) :
    ‖x‖ = 1 ↔ (Valued.v x : WithZero (Multiplicative ℤ)) = 1 := by
  constructor
  · intro h
    have := v_eq_exp_of_norm_eq_zpow K v (k := 0) (by rw [h, zpow_zero])
    rwa [WithZero.exp_zero] at this
  · intro h
    have := norm_eq_zpow_of_v_eq_exp K v (k := 0) (by rw [h, WithZero.exp_zero])
    rwa [zpow_zero] at this

private theorem _root_.P2mInertUnitE2.exists_norm_eq_inv : ∃ ϖ : v.adicCompletion K, ‖ϖ‖ = (qv K v)⁻¹ := by
  obtain ⟨x, hx⟩ := HeightOneSpectrum.valuedAdicCompletion_surjective K v (WithZero.exp (-1))
  exact ⟨x, by rw [norm_eq_zpow_of_v_eq_exp K v hx, zpow_neg, zpow_one]⟩

p2m_export "P2mInertUnitE2" "exists_norm_eq_inv"
end Norms
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

section IntegralPoints

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v

theorem norm_entry_le_one_of_mem {g : GL (Fin 2) Kv} (hg : g ∈ localIntegralSet K v)
    (i j : Fin 2) : ‖(g : Matrix (Fin 2) (Fin 2) Kv) i j‖ ≤ 1 :=
  (mem_integers_iff_norm K v _).1 (((mem_localIntegralSet K v).1 hg).1 i j)

theorem norm_inv_entry_le_one_of_mem {g : GL (Fin 2) Kv} (hg : g ∈ localIntegralSet K v)
    (i j : Fin 2) : ‖((g⁻¹ : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv) i j‖ ≤ 1 :=
  (mem_integers_iff_norm K v _).1 (((mem_localIntegralSet K v).1 hg).2 i j)

theorem norm_det_le_mul_max (M : Matrix (Fin 2) (Fin 2) Kv) :
    ‖M.det‖ ≤ max ‖M 0 0‖ ‖M 0 1‖ * max ‖M 1 0‖ ‖M 1 1‖ := by
  rw [Matrix.det_fin_two, sub_eq_add_neg]
  refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le ?_ ?_)
  · rw [norm_mul]
    exact mul_le_mul (le_max_left _ _) (le_max_right _ _) (norm_nonneg _)
      ((norm_nonneg _).trans (le_max_left _ _))
  · rw [norm_neg, norm_mul]
    exact mul_le_mul (le_max_right _ _) (le_max_left _ _) (norm_nonneg _)
      ((norm_nonneg _).trans (le_max_left _ _))

theorem norm_det_le_one {M : Matrix (Fin 2) (Fin 2) Kv} (hM : ∀ i j, ‖M i j‖ ≤ 1) : ‖M.det‖ ≤ 1 :=
  (norm_det_le_mul_max K v M).trans
    (mul_le_one₀ (max_le (hM 0 0) (hM 0 1)) (le_max_of_le_left (norm_nonneg _)) (max_le (hM 1 0) (hM 1 1)))

theorem norm_det_mul_norm_det_inv (g : GL (Fin 2) Kv) :
    ‖(g : Matrix (Fin 2) (Fin 2) Kv).det‖ * ‖((g⁻¹ : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv).det‖ = 1 := by
  rw [← norm_mul, ← Matrix.det_mul, ← Units.val_mul, mul_inv_cancel, Units.val_one, Matrix.det_one, norm_one]

theorem norm_det_eq_one_of_mem {g : GL (Fin 2) Kv} (hg : g ∈ localIntegralSet K v) :
    ‖(g : Matrix (Fin 2) (Fin 2) Kv).det‖ = 1 := by
  have h1 : ‖(g : Matrix (Fin 2) (Fin 2) Kv).det‖ ≤ 1 := norm_det_le_one K v (norm_entry_le_one_of_mem K v hg)
  have h2 : ‖((g⁻¹ : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv).det‖ ≤ 1 :=
    norm_det_le_one K v (norm_inv_entry_le_one_of_mem K v hg)
  have hn := norm_det_mul_norm_det_inv K v g
  by_contra hne
  have hlt : ‖(g : Matrix (Fin 2) (Fin 2) Kv).det‖ < 1 := lt_of_le_of_ne h1 hne
  exact (mul_lt_one_of_nonneg_of_lt_one_left (norm_nonneg _) hlt h2).ne hn

theorem mem_localIntegralSet_of_norm {g : GL (Fin 2) Kv}
    (h1 : ∀ i j, ‖(g : Matrix (Fin 2) (Fin 2) Kv) i j‖ ≤ 1)
    (h2 : ‖(g : Matrix (Fin 2) (Fin 2) Kv).det‖ = 1) : g ∈ localIntegralSet K v := by
  refine (mem_localIntegralSet K v).2 ⟨fun i j => (mem_integers_iff_norm K v _).2 (h1 i j), fun i j => ?_⟩
  rw [mem_integers_iff_norm, Matrix.coe_units_inv, Matrix.inv_def, Matrix.adjugate_fin_two, Ring.inverse_eq_inv',
    Matrix.smul_apply, smul_eq_mul, norm_mul, norm_inv, h2, inv_one, one_mul]
  fin_cases i <;> fin_cases j
  · exact h1 1 1
  · simpa using h1 0 1
  · simpa using h1 1 0
  · exact h1 0 0

theorem mem_localIntegralSet_iff_norm (g : GL (Fin 2) Kv) :
    g ∈ localIntegralSet K v ↔ (∀ i j, ‖(g : Matrix (Fin 2) (Fin 2) Kv) i j‖ ≤ 1) ∧
      ‖(g : Matrix (Fin 2) (Fin 2) Kv).det‖ = 1 :=
  ⟨fun hg => ⟨norm_entry_le_one_of_mem K v hg, norm_det_eq_one_of_mem K v hg⟩,
    fun h => mem_localIntegralSet_of_norm K v h.1 h.2⟩

theorem upper_mem_iff {g : GL (Fin 2) Kv} {A B D : Kv}
    (hg : (g : Matrix (Fin 2) (Fin 2) Kv) = !![A, B; 0, D]) :
    g ∈ localIntegralSet K v ↔ ‖A‖ = 1 ∧ ‖D‖ = 1 ∧ ‖B‖ ≤ 1 := by
  rw [mem_localIntegralSet_iff_norm, hg, Matrix.det_fin_two_of]
  simp only [mul_zero, sub_zero, norm_mul]
  constructor
  · rintro ⟨h1, h2⟩
    have ha : ‖A‖ ≤ 1 := by simpa using h1 0 0
    have hb : ‖D‖ ≤ 1 := by simpa using h1 1 1
    have hy : ‖B‖ ≤ 1 := by simpa using h1 0 1
    have ha1 : ‖A‖ = 1 := by
      by_contra hne
      exact (mul_lt_one_of_nonneg_of_lt_one_left (norm_nonneg _) (lt_of_le_of_ne ha hne) hb).ne h2
    exact ⟨ha1, by rwa [ha1, one_mul] at h2, hy⟩
  · rintro ⟨ha, hb, hy⟩
    refine ⟨fun i j => ?_, by rw [ha, hb, one_mul]⟩
    fin_cases i <;> fin_cases j
    · simpa using ha.le
    · simpa using hy
    · simp
    · simpa using hb.le

theorem diagUnits2_mem_iff (t₁ t₂ : Kvˣ) :
    diagUnits2 t₁ t₂ ∈ localIntegralSet K v ↔ ‖(t₁ : Kv)‖ = 1 ∧ ‖(t₂ : Kv)‖ = 1 := by
  rw [upper_mem_iff K v (A := (t₁ : Kv)) (B := 0) (D := (t₂ : Kv))
    (by rw [LanglandsTunnell.CubicInduction.coe_diagUnits2])]
  simp

end IntegralPoints
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

section Algebra

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v

theorem mem_centralizer_iff {a b : Kvˣ} (hab : a ≠ b) (t : GL (Fin 2) Kv) :
    t ∈ localCentralizer K v (diagUnits2 a b) ↔
      (t : Matrix (Fin 2) (Fin 2) Kv) 0 1 = 0 ∧ (t : Matrix (Fin 2) (Fin 2) Kv) 1 0 = 0 := by
  rw [localCentralizer, Subgroup.mem_centralizer_singleton_iff]
  have hab' : (a : Kv) ≠ b := fun h => hab (Units.ext h)
  have hba : (b : Kv) - a ≠ 0 := sub_ne_zero.2 (Ne.symm hab')
  constructor
  · intro h
    have h' := congrArg (fun g : GL (Fin 2) Kv => (g : Matrix (Fin 2) (Fin 2) Kv)) h
    simp only [Units.val_mul, LanglandsTunnell.CubicInduction.coe_diagUnits2] at h'
    have e01 := congrFun (congrFun h' 0) 1
    have e10 := congrFun (congrFun h' 1) 0
    simp [Matrix.mul_apply, Fin.sum_univ_two] at e01 e10
    refine ⟨?_, ?_⟩
    · have : (t : Matrix (Fin 2) (Fin 2) Kv) 0 1 * ((b : Kv) - a) = 0 := by
        rw [mul_sub, sub_eq_zero, e01, mul_comm]
      exact (mul_eq_zero.1 this).resolve_right hba
    · have : (t : Matrix (Fin 2) (Fin 2) Kv) 1 0 * ((b : Kv) - a) = 0 := by
        rw [mul_sub, sub_eq_zero, mul_comm, e10]
      exact (mul_eq_zero.1 this).resolve_right hba
  · rintro ⟨h01, h10⟩
    apply Units.ext
    simp only [Units.val_mul, LanglandsTunnell.CubicInduction.coe_diagUnits2]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, h01, h10, mul_comm]

private theorem _root_.P2mInertUnitE2.diagUnits2_mem_centralizer {a b : Kvˣ} (hab : a ≠ b) (t₁ t₂ : Kvˣ) :
    diagUnits2 t₁ t₂ ∈ localCentralizer K v (diagUnits2 a b) := by
  rw [mem_centralizer_iff K v hab, LanglandsTunnell.CubicInduction.coe_diagUnits2]
  simp

p2m_export "P2mInertUnitE2" "diagUnits2_mem_centralizer"

theorem diagUnits2_mul_diagUnits2 (s₁ s₂ t₁ t₂ : Kvˣ) :
    diagUnits2 s₁ s₂ * diagUnits2 t₁ t₂ = (diagUnits2 (s₁ * t₁) (s₂ * t₂) : GL (Fin 2) Kv) := by
  apply Units.ext
  simp only [Units.val_mul, LanglandsTunnell.CubicInduction.coe_diagUnits2]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem diagUnits2_inv (t₁ t₂ : Kvˣ) : (diagUnits2 t₁ t₂ : GL (Fin 2) Kv)⁻¹ = diagUnits2 t₁⁻¹ t₂⁻¹ := by
  rw [eq_comm, ← mul_eq_one_iff_eq_inv, diagUnits2_mul_diagUnits2, inv_mul_cancel, inv_mul_cancel]
  apply Units.ext
  rw [LanglandsTunnell.CubicInduction.coe_diagUnits2]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem map_diagUnits2 {R S : Type} [CommRing R] [CommRing S] (f : R →+* S) (s t : Rˣ) :
    Matrix.GeneralLinearGroup.map f (diagUnits2 s t) =
      diagUnits2 (Units.map (f : R →* S) s) (Units.map (f : R →* S) t) := by
  apply Units.ext
  ext i j
  fin_cases i <;> fin_cases j <;> simp [LanglandsTunnell.CubicInduction.coe_diagUnits2]

end Algebra
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

section Iwasawa

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v

end Iwasawa
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

namespace WeightKit

open AutomorphicForm.LocalWeight

variable {F : Type*} [NormedField F]

section Ultra

variable [IsUltrametricDist F]

end Ultra
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

end WeightKit
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

section Instances

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v

theorem secondCountableTopology_GL : SecondCountableTopology (GL (Fin 2) Kv) := by
  haveI : SecondCountableTopology (Matrix (Fin 2) (Fin 2) Kv) :=
    inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → Kv))
  haveI : SecondCountableTopology (Matrix (Fin 2) (Fin 2) Kv)ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.isInducing.secondCountableTopology
  exact Units.isEmbedding_embedProduct.isInducing.secondCountableTopology

end Instances
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

section Unramified

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) (w : v.Extension (𝓞 L))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v
local notation "Lw" => HeightOneSpectrum.adicCompletion L (Subtype.val w)

scoped instance isScalarTower_int : IsScalarTower (v.adicCompletionIntegers K) (w.1.adicCompletionIntegers L)
    (w.1.adicCompletion L) :=
  IsScalarTower.of_algebraMap_eq fun _ => rfl

variable (hw : Ideal.ramificationIdx' (HeightOneSpectrum.under (𝓞 K) w.1).asIdeal w.1.asIdeal = 1)
include hw

variable (θ : (w.1.adicCompletion L) ≃ₐ[v.adicCompletion K] (w.1.adicCompletion L))

end Unramified
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

section Shells

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v

abbrev OK : AddSubgroup Kv := (v.adicCompletionIntegers K).toAddSubgroup

variable (Λ : AddSubgroup (v.adicCompletion K)) (π : v.adicCompletion K)

def Lam (s : ℕ) : AddSubgroup Kv := Λ ⊓ (OK K v).comap (AddMonoidHom.mulLeft (π ^ s))

def V (s : ℕ) : Set (GL (Fin 2) Kv) :=
  {x | ∃ (y : Kv) (k : GL (Fin 2) Kv), (y ∈ Λ ∧ π ^ s * y ∈ v.adicCompletionIntegers K) ∧
    k ∈ localIntegralSet K v ∧ x = unipotentGL2 y * k}

variable (hπ : ‖π‖ = (qv K v)⁻¹)
include hπ

end Shells
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

section Twisted

open scoped Classical

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) (w : v.Extension (𝓞 L))
  (θ : (w.1.adicCompletion L) ≃ₐ[v.adicCompletion K] (w.1.adicCompletion L))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v
local notation "Lw" => HeightOneSpectrum.adicCompletion L (Subtype.val w)
local notation "θG" => Matrix.GeneralLinearGroup.map (AlgHom.toRingHom (AlgEquiv.toAlgHom θ))
local notation "θU" => Units.map (MonoidHomClass.toMonoidHom (AlgHom.toRingHom (AlgEquiv.toAlgHom θ)))

attribute [local instance] AutomorphicForm.localGLBorel AutomorphicForm.borelSpace_localGLBorel
  AutomorphicForm.isHaarMeasure_localHaar AutomorphicForm.locallyCompactSpace_localGL secondCountableTopology_GL

def LamC (c : Lw) : AddSubgroup Lw :=
  (w.1.adicCompletionIntegers L).toAddSubgroup.comap
    ((AlgHom.toRingHom (AlgEquiv.toAlgHom θ)).toAddMonoidHom - AddMonoidHom.mulLeft c)

section UnitCase

variable {α β : (w.1.adicCompletion L)ˣ} (ha1 : ‖(α : w.1.adicCompletion L)‖ = 1)
  (hb1 : ‖(β : w.1.adicCompletion L)‖ = 1)
include ha1 hb1

variable (π : w.1.adicCompletion L) (hπ : ‖π‖ = (qv L w.1)⁻¹) (M : ℕ)
  (hidx : ∀ s : ℕ, (OK L w.1).relIndex
    (Lam L w.1 (LamC K L v w θ ((β * α⁻¹ : (w.1.adicCompletion L)ˣ) : w.1.adicCompletion L)) π s) =
      Ideal.absNorm v.asIdeal ^ min s M)
include hπ hidx

end UnitCase
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

end Twisted
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

section Main

open scoped Classical

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) (w : v.Extension (𝓞 L))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v
local notation "Lw" => HeightOneSpectrum.adicCompletion L (Subtype.val w)

attribute [local instance] AutomorphicForm.localGLBorel AutomorphicForm.borelSpace_localGLBorel
  AutomorphicForm.isHaarMeasure_localHaar AutomorphicForm.locallyCompactSpace_localGL secondCountableTopology_GL

end Main
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK"

end P2mInertUnitE2
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"

end
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

noncomputable section

namespace E8A
namespace A0

open MeasureTheory NumberField IsDedekindDomain AutomorphicForm
open LanglandsTunnell.CubicInduction (diagUnits2)
open scoped TensorProduct TensorProduct.RightActions Classical

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) (w₀ : v.Extension (𝓞 L))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v
local notation "EE" => L ⊗[K] HeightOneSpectrum.adicCompletion K v
local notation "Lw" => HeightOneSpectrum.adicCompletion L (Subtype.val w₀)

def cw (x : EE) : Lw := HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv K L (𝓞 L) v x w₀

theorem cw_mul (x y : EE) : cw K L v w₀ (x * y) = cw K L v w₀ x * cw K L v w₀ y := by
  simp only [cw, map_mul, Pi.mul_apply]

theorem cw_one : cw K L v w₀ 1 = 1 := by
  simp only [cw, map_one, Pi.one_apply]

theorem cw_tmul_one (y : Kv) : cw K L v w₀ ((1 : L) ⊗ₜ[K] y) = algebraMap Kv Lw y := by
  show HeightOneSpectrum.adicCompletion.baseChange K L (𝓞 L) v ((1 : L) ⊗ₜ[K] y) w₀ = _
  rw [HeightOneSpectrum.adicCompletion.baseChange_tmul_apply, map_one, one_mul]

theorem continuous_cw : Continuous (cw K L v w₀) := by
  have h : cw K L v w₀ = fun x => HeightOneSpectrum.adicCompletion.baseChangeContinuousAlgEquiv K L (𝓞 L) v x w₀ := rfl
  rw [h]
  exact (continuous_apply w₀).comp (HeightOneSpectrum.adicCompletion.baseChangeContinuousAlgEquiv K L (𝓞 L) v).continuous

theorem cw_ne_zero_of_isUnit {x : EE} (hx : IsUnit x) : cw K L v w₀ x ≠ 0 := by
  obtain ⟨u, rfl⟩ := hx
  intro h0
  have h1 : cw K L v w₀ ((u : EE) * (u⁻¹ : (EE)ˣ)) = 1 := by rw [Units.mul_inv, cw_one]
  rw [cw_mul, h0, zero_mul] at h1
  exact zero_ne_one h1

theorem v_algebraMap (y : Kv) :
    (Valued.v (algebraMap Kv Lw y) : WithZero (Multiplicative ℤ)) =
      Valued.v y ^ (w₀.1.under (𝓞 K)).asIdeal.ramificationIdx' w₀.1.asIdeal :=
  HeightOneSpectrum.Extension.valued_adicCompletionSemialgHom K L w₀ y

theorem ramificationIdx_ne_zero : (w₀.1.under (𝓞 K)).asIdeal.ramificationIdx' w₀.1.asIdeal ≠ 0 := by
  have h2 : HeightOneSpectrum.under (𝓞 K) w₀.1 = v := w₀.2
  rw [h2]
  haveI : w₀.1.asIdeal.LiesOver v.asIdeal := ⟨(congrArg HeightOneSpectrum.asIdeal w₀.2).symm⟩
  exact Ideal.IsDedekindDomain.ramificationIdx_ne_zero_of_liesOver w₀.1.asIdeal v.ne_bot

theorem norm_algebraMap_eq_one_iff (y : Kv) : ‖algebraMap Kv Lw y‖ = 1 ↔ ‖y‖ = 1 := by
  rw [P2mInertUnitE2.norm_eq_one_iff_v, P2mInertUnitE2.norm_eq_one_iff_v, v_algebraMap]
  constructor
  · intro h1
    rcases pow_eq_one_iff.1 h1 with h | h
    · exact h
    · exact absurd h (ramificationIdx_ne_zero K L v w₀)
  · intro h1; rw [h1, one_pow]

theorem norm_algebraMap_lt_one_of_norm_lt_one {y : Kv} (hy : ‖y‖ < 1) : ‖algebraMap Kv Lw y‖ < 1 := by
  rw [Valued.toNormedField.norm_lt_one_iff] at hy ⊢
  rw [v_algebraMap]
  exact pow_lt_one₀ zero_le' hy (ramificationIdx_ne_zero K L v w₀)

end E8A.A0
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"

namespace E8A
namespace A0

open MeasureTheory NumberField IsDedekindDomain AutomorphicForm
open LanglandsTunnell.CubicInduction (diagUnits2)
open scoped TensorProduct TensorProduct.RightActions Classical

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) (w₀ : v.Extension (𝓞 L))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v
local notation "EE" => L ⊗[K] HeightOneSpectrum.adicCompletion K v
local notation "Lw" => HeightOneSpectrum.adicCompletion L (Subtype.val w₀)

def piU : Kvˣ := Units.mk0 (Classical.choose (P2mUnitWeightK.exists_norm_eq_inv K v))
  (P2mUnitWeightK.uniformizer_ne_zero K v (Classical.choose_spec (P2mUnitWeightK.exists_norm_eq_inv K v)))

theorem norm_piU : ‖((piU K v : Kvˣ) : Kv)‖ = (P2mUnitWeightK.qv K v)⁻¹ :=
  Classical.choose_spec (P2mUnitWeightK.exists_norm_eq_inv K v)

def Q : ℝ := ‖algebraMap Kv Lw ((piU K v : Kvˣ) : Kv)‖⁻¹

theorem norm_algebraMap_piU : ‖algebraMap Kv Lw ((piU K v : Kvˣ) : Kv)‖ = (Q K L v w₀)⁻¹ := by
  rw [Q, inv_inv]

theorem norm_algebraMap_piU_pos : 0 < ‖algebraMap Kv Lw ((piU K v : Kvˣ) : Kv)‖ :=
  norm_pos_iff.2 ((map_ne_zero _).2 (piU K v).ne_zero)

theorem one_lt_Q : 1 < Q K L v w₀ := by
  rw [Q]
  have h1 : ‖algebraMap Kv Lw ((piU K v : Kvˣ) : Kv)‖ < 1 := by
    apply norm_algebraMap_lt_one_of_norm_lt_one
    rw [norm_piU]
    exact inv_lt_one_of_one_lt₀ (P2mUnitWeightK.one_lt_qv K v)
  exact one_lt_inv₀ (norm_algebraMap_piU_pos K L v w₀) |>.2 h1

theorem Q_pos : 0 < Q K L v w₀ := lt_trans one_pos (one_lt_Q K L v w₀)

theorem exists_eq_piU_zpow_mul (d : Kvˣ) : ∃ (n : ℤ) (u : Kvˣ), ‖(u : Kv)‖ = 1 ∧ d = piU K v ^ n * u := by
  rcases P2mUnitWeightK.norm_eq_zero_or_zpow K v (d : Kv) with h0 | ⟨m, hm⟩
  · exact absurd (norm_eq_zero.1 h0) d.ne_zero
  refine ⟨-m, piU K v ^ m * d, ?_, by group⟩
  rw [Units.val_mul, Units.val_zpow_eq_zpow_val, norm_mul, norm_zpow, norm_piU, hm, inv_zpow', zpow_neg]
  exact inv_mul_cancel₀ (zpow_ne_zero m (P2mUnitWeightK.qv_ne_zero K v))

theorem norm_algebraMap_piU_zpow_mul (n : ℤ) {u : Kvˣ} (hu : ‖(u : Kv)‖ = 1) :
    ‖algebraMap Kv Lw ((piU K v ^ n * u : Kvˣ) : Kv)‖ = Q K L v w₀ ^ (-n) := by
  rw [Units.val_mul, Units.val_zpow_eq_zpow_val, map_mul, map_zpow₀, norm_mul, norm_zpow,
    norm_algebraMap_piU, (norm_algebraMap_eq_one_iff K L v w₀ _).2 hu, mul_one, inv_zpow']

def box : Set EE := {x | (Q K L v w₀)⁻¹ < ‖cw K L v w₀ x‖ ∧ ‖cw K L v w₀ x‖ ≤ 1}

theorem box_eq_preimage : box K L v w₀ = (fun x => ‖cw K L v w₀ x‖) ⁻¹' Set.Ioc (Q K L v w₀)⁻¹ 1 := rfl

theorem measurableSet_box [MeasurableSpace EE] [BorelSpace EE] : MeasurableSet (box K L v w₀) := by
  rw [box_eq_preimage]
  exact (continuous_cw K L v w₀).norm.measurable measurableSet_Ioc

def βs (p : EE × EE) : ℝ := (box K L v w₀ ×ˢ box K L v w₀).indicator (fun _ => (1 : ℝ)) p

theorem measurable_βs [MeasurableSpace EE] [BorelSpace EE] : Measurable (βs K L v w₀) :=
  measurable_const.indicator ((measurableSet_box K L v w₀).prod (measurableSet_box K L v w₀))

theorem βs_nonneg_le_one (p : EE × EE) : 0 ≤ βs K L v w₀ p ∧ βs K L v w₀ p ≤ 1 := by
  unfold βs
  rw [Set.indicator_apply]
  split_ifs <;> simp

theorem βs_ne_zero_iff (p : EE × EE) : βs K L v w₀ p ≠ 0 ↔ p.1 ∈ box K L v w₀ ∧ p.2 ∈ box K L v w₀ := by
  unfold βs
  rw [Set.indicator_apply]
  split_ifs with h
  · exact ⟨fun _ => h, fun _ => one_ne_zero⟩
  · exact ⟨fun h0 => absurd rfl h0, fun h' => absurd h' h⟩

theorem exists_zpow_mul_mem_box (r : ℝ) (hr : 0 < r) :
    ∃ n : ℤ, (Q K L v w₀)⁻¹ < Q K L v w₀ ^ (-n) * r ∧ Q K L v w₀ ^ (-n) * r ≤ 1 := by
  obtain ⟨m, hm1, hm2⟩ := exists_mem_Ioc_zpow hr (one_lt_Q K L v w₀)
  have hQ := Q_pos K L v w₀
  refine ⟨m + 1, ?_, ?_⟩
  · have : (Q K L v w₀)⁻¹ = Q K L v w₀ ^ (-(m + 1)) * Q K L v w₀ ^ m := by
      rw [← zpow_add₀ hQ.ne', ← zpow_neg_one]; congr 1; ring
    rw [this]
    exact mul_lt_mul_of_pos_left hm1 (zpow_pos hQ _)
  · have : (1 : ℝ) = Q K L v w₀ ^ (-(m + 1)) * Q K L v w₀ ^ (m + 1) := by
      rw [← zpow_add₀ hQ.ne', neg_add_cancel, zpow_zero]
    rw [this]
    exact mul_le_mul_of_nonneg_left hm2 (zpow_nonneg hQ.le _)

theorem zpow_mul_mem_box_unique {r : ℝ} (hr : 0 < r) {n n' : ℤ}
    (hn : (Q K L v w₀)⁻¹ < Q K L v w₀ ^ (-n) * r ∧ Q K L v w₀ ^ (-n) * r ≤ 1)
    (hn' : (Q K L v w₀)⁻¹ < Q K L v w₀ ^ (-n') * r ∧ Q K L v w₀ ^ (-n') * r ≤ 1) : n = n' := by
  have hQ := Q_pos K L v w₀
  have hQ1 := one_lt_Q K L v w₀

  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  ·
    have h1 : Q K L v w₀ ^ (-n') * r ≤ Q K L v w₀ ^ (-n - 1) * r :=
      mul_le_mul_of_nonneg_right (zpow_le_zpow_right₀ hQ1.le (by omega)) hr.le
    have h2 : Q K L v w₀ ^ (-n - 1) * r = (Q K L v w₀)⁻¹ * (Q K L v w₀ ^ (-n) * r) := by
      rw [← mul_assoc, ← zpow_neg_one, ← zpow_add₀ hQ.ne']; congr 1; ring
    have h3 : (Q K L v w₀)⁻¹ * (Q K L v w₀ ^ (-n) * r) ≤ (Q K L v w₀)⁻¹ * 1 :=
      mul_le_mul_of_nonneg_left hn.2 (inv_nonneg.2 hQ.le)
    linarith [hn'.1]
  · have h1 : Q K L v w₀ ^ (-n) * r ≤ Q K L v w₀ ^ (-n' - 1) * r :=
      mul_le_mul_of_nonneg_right (zpow_le_zpow_right₀ hQ1.le (by omega)) hr.le
    have h2 : Q K L v w₀ ^ (-n' - 1) * r = (Q K L v w₀)⁻¹ * (Q K L v w₀ ^ (-n') * r) := by
      rw [← mul_assoc, ← zpow_neg_one, ← zpow_add₀ hQ.ne']; congr 1; ring
    have h3 : (Q K L v w₀)⁻¹ * (Q K L v w₀ ^ (-n') * r) ≤ (Q K L v w₀)⁻¹ * 1 :=
      mul_le_mul_of_nonneg_left hn'.2 (inv_nonneg.2 hQ.le)
    linarith [hn.1]

theorem tmul_mul_mem_box_iff {p : EE} (hp : cw K L v w₀ p ≠ 0) (n : ℤ)
    (hn : (Q K L v w₀)⁻¹ < Q K L v w₀ ^ (-n) * ‖cw K L v w₀ p‖ ∧ Q K L v w₀ ^ (-n) * ‖cw K L v w₀ p‖ ≤ 1)
    (d : Kvˣ) :
    ((1 : L) ⊗ₜ[K] ((d : Kvˣ) : Kv)) * p ∈ box K L v w₀ ↔ ‖((piU K v ^ (-n) * d : Kvˣ) : Kv)‖ = 1 := by
  obtain ⟨m, u, hu, rfl⟩ := exists_eq_piU_zpow_mul K v d
  have hnorm : ‖cw K L v w₀ (((1 : L) ⊗ₜ[K] ((piU K v ^ m * u : Kvˣ) : Kv)) * p)‖ = Q K L v w₀ ^ (-m) * ‖cw K L v w₀ p‖ := by
    rw [cw_mul, cw_tmul_one, norm_mul, norm_algebraMap_piU_zpow_mul K L v w₀ m hu]
  have hkey : ‖((piU K v ^ (-n) * (piU K v ^ m * u) : Kvˣ) : Kv)‖ = 1 ↔ m = n := by
    rw [← mul_assoc, ← zpow_add, Units.val_mul, norm_mul, hu, mul_one, Units.val_zpow_eq_zpow_val, norm_zpow, norm_piU]
    constructor
    · intro h
      have h' : ((P2mUnitWeightK.qv K v)⁻¹) ^ (-n + m) = ((P2mUnitWeightK.qv K v)⁻¹) ^ (0 : ℤ) := by rw [h, zpow_zero]
      have hinj := zpow_right_injective₀ (inv_pos.2 (P2mUnitWeightK.qv_pos K v))
        (inv_lt_one_of_one_lt₀ (P2mUnitWeightK.one_lt_qv K v)).ne h'
      omega
    · intro h; rw [h, neg_add_cancel, zpow_zero]
  rw [hkey]
  constructor
  · intro hmem
    exact zpow_mul_mem_box_unique K L v w₀ (norm_pos_iff.2 hp) (by rw [← hnorm]; exact hmem) hn
  · intro hmn
    subst hmn
    show _ ∈ box K L v w₀
    rw [box, Set.mem_setOf_eq, hnorm]
    exact hn

end E8A.A0
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"

namespace E8A
namespace A0

open MeasureTheory NumberField IsDedekindDomain AutomorphicForm
open LanglandsTunnell.CubicInduction (diagUnits2)
open scoped TensorProduct TensorProduct.RightActions Classical

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) (w₀ : v.Extension (𝓞 L))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v
local notation "EE" => L ⊗[K] HeightOneSpectrum.adicCompletion K v
local notation "Lw" => HeightOneSpectrum.adicCompletion L (Subtype.val w₀)

theorem toTensorGL_diag_apply (d₁ d₂ : Kvˣ) (i : Fin 2) :
    ((toTensorGL K L Kv (diagUnits2 d₁ d₂) : GL (Fin 2) EE) : Matrix (Fin 2) (Fin 2) EE) i i =
      (1 : L) ⊗ₜ[K] (((diagUnits2 d₁ d₂ : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv) i i) := rfl

theorem diag00 (d₁ d₂ : Kvˣ) : (((diagUnits2 d₁ d₂ : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv) 0 0) = (d₁ : Kv) := by
  rw [LanglandsTunnell.CubicInduction.coe_diagUnits2]; rfl

theorem diag11 (d₁ d₂ : Kvˣ) : (((diagUnits2 d₁ d₂ : GL (Fin 2) Kv) : Matrix (Fin 2) (Fin 2) Kv) 1 1) = (d₂ : Kv) := by
  rw [LanglandsTunnell.CubicInduction.coe_diagUnits2]; rfl

theorem map_cw_toTensorGL (w : v.Extension (𝓞 L)) (g : GL (Fin 2) Kv) :
    Matrix.GeneralLinearGroup.map
        ((Pi.evalRingHom (fun w' : v.Extension (𝓞 L) => w'.1.adicCompletion L) w).comp
          (HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv K L (𝓞 L) v :
            EE →+* Π w' : v.Extension (𝓞 L), w'.1.adicCompletion L)) (toTensorGL K L Kv g) =
      Matrix.GeneralLinearGroup.map (algebraMap Kv (w.1.adicCompletion L)) g := by
  apply Units.ext
  ext i j
  simp only [toTensorGL, Matrix.GeneralLinearGroup.val_map_apply, Matrix.map_apply, RingHom.coe_comp,
    Function.comp_apply, Pi.evalRingHom_apply]
  show HeightOneSpectrum.adicCompletion.baseChange K L (𝓞 L) v
      ((Algebra.TensorProduct.includeRight : Kv →ₐ[K] EE).toRingHom ((g : Matrix (Fin 2) (Fin 2) Kv) i j)) w = _
  show HeightOneSpectrum.adicCompletion.baseChange K L (𝓞 L) v ((1 : L) ⊗ₜ[K] ((g : Matrix (Fin 2) (Fin 2) Kv) i j)) w = _
  rw [HeightOneSpectrum.adicCompletion.baseChange_tmul_apply, map_one, one_mul]

include w₀ in

theorem toTensorGL_diag_mem_iff (e₁ e₂ : Kvˣ) :
    toTensorGL K L Kv (diagUnits2 e₁ e₂) ∈ semiLocalIntegralSet K L v ↔ ‖(e₁ : Kv)‖ = 1 ∧ ‖(e₂ : Kv)‖ = 1 := by
  letI := HeightOneSpectrum.Extension.fintype (𝓞 K) K L (𝓞 L) v
  rw [(AutomorphicForm.mem_semiLocalIntegralSet_iff_and_semiLocalHaar_doubleCoset_localEmbed_eq_localHaar_and_map_baseChangeAlgEquiv_eq_smul_pi
    K L v).1]
  constructor
  · intro h
    have h0 := h w₀
    rw [map_cw_toTensorGL, P2mInertUnitE2.map_diagUnits2, P2mInertUnitE2.diagUnits2_mem_iff] at h0
    simp only [Units.coe_map, MonoidHom.coe_coe] at h0
    exact ⟨(norm_algebraMap_eq_one_iff K L v w₀ _).1 h0.1, (norm_algebraMap_eq_one_iff K L v w₀ _).1 h0.2⟩
  · rintro ⟨h1, h2⟩ w
    rw [map_cw_toTensorGL, P2mInertUnitE2.map_diagUnits2, P2mInertUnitE2.diagUnits2_mem_iff]
    simp only [Units.coe_map, MonoidHom.coe_coe]
    exact ⟨(norm_algebraMap_eq_one_iff K L v w _).2 h1, (norm_algebraMap_eq_one_iff K L v w _).2 h2⟩

theorem section_property
    [FiniteDimensional K L] [IsGalois K L]
    (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (α β : (EE)ˣ) (a b : Kvˣ) (hab : a ≠ b)
    (hN : normString K L Kv σ (diagUnits2 α β) = toTensorGL K L Kv (diagUnits2 a b))
    (τ' : @Measure (twistedCentralizer K L Kv σ (diagUnits2 α β)) (twistedCentralizerBorel K L Kv σ (diagUnits2 α β)))
    (hτ' : @Measure.IsHaarMeasure _ _ _ (twistedCentralizerBorel K L Kv σ (diagUnits2 α β)) τ')
    (hτ'1 : τ' {x | (x : GL (Fin 2) EE) ∈ semiLocalIntegralSet K L v} = 1)
    (p : EE × EE) (hp1 : IsUnit p.1) (hp2 : IsUnit p.2) :
    @integral _ ℝ _ _ (twistedCentralizerBorel K L Kv σ (diagUnits2 α β)) τ'
      (fun t => βs K L v w₀ ((((t : GL (Fin 2) EE) : Matrix (Fin 2) (Fin 2) EE) 0 0) * p.1,
        (((t : GL (Fin 2) EE) : Matrix (Fin 2) (Fin 2) EE) 1 1) * p.2)) = 1 := by
  haveI := AutomorphicForm.isTopologicalRing_tensor K L Kv
  letI : MeasurableSpace (twistedCentralizer K L Kv σ (diagUnits2 α β)) := twistedCentralizerBorel K L Kv σ (diagUnits2 α β)
  haveI : BorelSpace (twistedCentralizer K L Kv σ (diagUnits2 α β)) := ⟨rfl⟩
  haveI := hτ'

  have hT : twistedCentralizer K L Kv σ (diagUnits2 α β) =
      (Subgroup.centralizer ({diagUnits2 a b} : Set (GL (Fin 2) Kv))).map (toTensorGL K L Kv) :=
    AutomorphicForm.twistedCentralizer_diagUnits2_eq_map_toTensorGL_centralizer_of_normString_eq_of_isUnit_sub
      K L σ hgen Kv a b (isUnit_iff_ne_zero.2 (sub_ne_zero.2 fun h => hab (Units.ext h))) α β hN
  have hdiag : ∀ t : twistedCentralizer K L Kv σ (diagUnits2 α β), ∃ d₁ d₂ : Kvˣ,
      (t : GL (Fin 2) EE) = toTensorGL K L Kv (diagUnits2 d₁ d₂) := by
    intro t
    have ht : (t : GL (Fin 2) EE) ∈ (Subgroup.centralizer ({diagUnits2 a b} : Set (GL (Fin 2) Kv))).map (toTensorGL K L Kv) := by
      rw [← hT]; exact t.2
    obtain ⟨s, hs, hst⟩ := Subgroup.mem_map.1 ht
    have h := P2mUnitWeightK.centralizer_eq_diagUnits2 K v hab ⟨s, hs⟩
    exact ⟨_, _, by rw [← hst]; exact congrArg (toTensorGL K L Kv) h⟩
  have hmemT : ∀ d₁ d₂ : Kvˣ, toTensorGL K L Kv (diagUnits2 d₁ d₂) ∈ twistedCentralizer K L Kv σ (diagUnits2 α β) := by
    intro d₁ d₂
    rw [hT]
    exact Subgroup.mem_map_of_mem _ (P2mUnitWeightK.diagUnits2_mem_centralizer K v hab d₁ d₂)

  have hp1' : cw K L v w₀ p.1 ≠ 0 := cw_ne_zero_of_isUnit K L v w₀ hp1
  have hp2' : cw K L v w₀ p.2 ≠ 0 := cw_ne_zero_of_isUnit K L v w₀ hp2
  obtain ⟨n₁, hn₁⟩ := exists_zpow_mul_mem_box K L v w₀ _ (norm_pos_iff.2 hp1')
  obtain ⟨n₂, hn₂⟩ := exists_zpow_mul_mem_box K L v w₀ _ (norm_pos_iff.2 hp2')
  set t₀ : twistedCentralizer K L Kv σ (diagUnits2 α β) :=
    ⟨toTensorGL K L Kv (diagUnits2 (piU K v ^ n₁) (piU K v ^ n₂)), hmemT _ _⟩ with ht₀
  set B : Set (twistedCentralizer K L Kv σ (diagUnits2 α β)) := {x | (x : GL (Fin 2) EE) ∈ semiLocalIntegralSet K L v}
    with hB
  have hBm : MeasurableSet B := ((isOpen_semiLocalIntegralSet K L v).preimage continuous_subtype_val).measurableSet

  have hfun : (fun t : twistedCentralizer K L Kv σ (diagUnits2 α β) =>
      βs K L v w₀ ((((t : GL (Fin 2) EE) : Matrix (Fin 2) (Fin 2) EE) 0 0) * p.1,
        (((t : GL (Fin 2) EE) : Matrix (Fin 2) (Fin 2) EE) 1 1) * p.2)) =
      ((fun t => t₀⁻¹ * t) ⁻¹' B).indicator fun _ => (1 : ℝ) := by
    funext t
    obtain ⟨d₁, d₂, hd⟩ := hdiag t
    have h00 : (((t : GL (Fin 2) EE) : Matrix (Fin 2) (Fin 2) EE) 0 0) = (1 : L) ⊗ₜ[K] ((d₁ : Kvˣ) : Kv) := by
      rw [hd, toTensorGL_diag_apply, diag00]
    have h11 : (((t : GL (Fin 2) EE) : Matrix (Fin 2) (Fin 2) EE) 1 1) = (1 : L) ⊗ₜ[K] ((d₂ : Kvˣ) : Kv) := by
      rw [hd, toTensorGL_diag_apply, diag11]
    have hmem : t ∈ (fun t => t₀⁻¹ * t) ⁻¹' B ↔
        ‖((piU K v ^ (-n₁) * d₁ : Kvˣ) : Kv)‖ = 1 ∧ ‖((piU K v ^ (-n₂) * d₂ : Kvˣ) : Kv)‖ = 1 := by
      rw [Set.mem_preimage, hB, Set.mem_setOf_eq]
      have : ((t₀⁻¹ * t : twistedCentralizer K L Kv σ (diagUnits2 α β)) : GL (Fin 2) EE) =
          toTensorGL K L Kv (diagUnits2 (piU K v ^ (-n₁) * d₁) (piU K v ^ (-n₂) * d₂)) := by
        rw [Subgroup.coe_mul, Subgroup.coe_inv, hd]
        change (toTensorGL K L Kv (diagUnits2 (piU K v ^ n₁) (piU K v ^ n₂)))⁻¹ * toTensorGL K L Kv (diagUnits2 d₁ d₂) = _
        rw [← map_inv, ← map_mul, P2mInertUnitE2.diagUnits2_inv, P2mInertUnitE2.diagUnits2_mul_diagUnits2, zpow_neg, zpow_neg]
      rw [this, toTensorGL_diag_mem_iff K L v w₀]
    unfold βs
    rw [Set.indicator_apply, Set.indicator_apply]
    have hiff : ((((t : GL (Fin 2) EE) : Matrix (Fin 2) (Fin 2) EE) 0 0) * p.1,
        (((t : GL (Fin 2) EE) : Matrix (Fin 2) (Fin 2) EE) 1 1) * p.2) ∈ box K L v w₀ ×ˢ box K L v w₀ ↔
        t ∈ (fun t => t₀⁻¹ * t) ⁻¹' B := by
      rw [hmem, Set.mem_prod, h00, h11, tmul_mul_mem_box_iff K L v w₀ hp1' n₁ hn₁ d₁,
        tmul_mul_mem_box_iff K L v w₀ hp2' n₂ hn₂ d₂]
    by_cases h : t ∈ (fun t => t₀⁻¹ * t) ⁻¹' B
    · rw [if_pos (hiff.2 h), if_pos h]
    · rw [if_neg (fun h' => h (hiff.1 h')), if_neg h]
  rw [hfun, integral_indicator_const _ (measurableSet_preimage (measurable_const_mul _) hBm), smul_eq_mul, mul_one,
    measureReal_def, measure_preimage_mul, hB, hτ'1, ENNReal.toReal_one]

end E8A.A0
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"

namespace E8A
namespace A0

open MeasureTheory NumberField IsDedekindDomain AutomorphicForm Topology
open LanglandsTunnell.CubicInduction (diagUnits2)
open scoped TensorProduct TensorProduct.RightActions Classical

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) (w₀ : v.Extension (𝓞 L))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v
local notation "EE" => L ⊗[K] HeightOneSpectrum.adicCompletion K v
local notation "Lw" => HeightOneSpectrum.adicCompletion L (Subtype.val w₀)

theorem isCompact_annulus (r₁ r₂ : ℝ) :
    IsCompact {d : Kvˣ | (r₁ ≤ ‖(d : Kv)‖ ∧ ‖(d : Kv)‖ ≤ r₂) ∧
      (r₂⁻¹ ≤ ‖((d⁻¹ : Kvˣ) : Kv)‖ ∧ ‖((d⁻¹ : Kvˣ) : Kv)‖ ≤ r₁⁻¹)} := by
  have hc : ∀ (s₁ s₂ : ℝ), IsCompact {x : Kv | s₁ ≤ ‖x‖ ∧ ‖x‖ ≤ s₂} := by
    intro s₁ s₂
    refine (isCompact_closedBall (0 : Kv) s₂).of_isClosed_subset ?_ ?_
    · exact (isClosed_le continuous_const continuous_norm).inter (isClosed_le continuous_norm continuous_const)
    · intro x hx
      rw [Metric.mem_closedBall, dist_zero_right]
      exact hx.2
  have hK : IsCompact ({x : Kv | r₁ ≤ ‖x‖ ∧ ‖x‖ ≤ r₂} ×ˢ (MulOpposite.op '' {x : Kv | r₂⁻¹ ≤ ‖x‖ ∧ ‖x‖ ≤ r₁⁻¹})) :=
    (hc r₁ r₂).prod ((hc _ _).image MulOpposite.continuous_op)
  have hpre : {d : Kvˣ | (r₁ ≤ ‖(d : Kv)‖ ∧ ‖(d : Kv)‖ ≤ r₂) ∧
      (r₂⁻¹ ≤ ‖((d⁻¹ : Kvˣ) : Kv)‖ ∧ ‖((d⁻¹ : Kvˣ) : Kv)‖ ≤ r₁⁻¹)} =
      Units.embedProduct Kv ⁻¹' ({x : Kv | r₁ ≤ ‖x‖ ∧ ‖x‖ ≤ r₂} ×ˢ (MulOpposite.op '' {x : Kv | r₂⁻¹ ≤ ‖x‖ ∧ ‖x‖ ≤ r₁⁻¹})) := by
    ext d
    simp only [Set.mem_setOf_eq, Set.mem_preimage, Units.embedProduct_apply, Set.mem_prod, Set.mem_image]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨h1, ⟨_, h2, rfl⟩⟩
    · rintro ⟨h1, ⟨y, hy, hy'⟩⟩
      refine ⟨h1, ?_⟩
      have : y = ((d⁻¹ : Kvˣ) : Kv) := MulOpposite.op_injective hy'
      rw [← this]; exact hy
  rw [hpre]
  exact Units.isClosedEmbedding_embedProduct.isCompact_preimage hK

theorem exists_isCompact_norm_algebraMap_mem (r₁ r₂ : ℝ) (hr₁ : 0 < r₁) :
    ∃ P : Set Kvˣ, IsCompact P ∧ ∀ d : Kvˣ,
      r₁ ≤ ‖algebraMap Kv Lw (d : Kv)‖ → ‖algebraMap Kv Lw (d : Kv)‖ ≤ r₂ → d ∈ P := by
  have hQ := one_lt_Q K L v w₀
  have hQ0 := Q_pos K L v w₀
  have hq := P2mUnitWeightK.one_lt_qv K v
  have hq0 := P2mUnitWeightK.qv_pos K v
  obtain ⟨N₁, hN₁⟩ := exists_pow_lt_of_lt_one hr₁ (inv_lt_one_of_one_lt₀ hQ)
  obtain ⟨N₂, hN₂⟩ := pow_unbounded_of_one_lt r₂ hQ
  refine ⟨{d : Kvˣ | ((P2mUnitWeightK.qv K v) ^ (-(N₁ : ℤ)) ≤ ‖(d : Kv)‖ ∧ ‖(d : Kv)‖ ≤ (P2mUnitWeightK.qv K v) ^ (N₂ : ℤ)) ∧
      (((P2mUnitWeightK.qv K v) ^ (N₂ : ℤ))⁻¹ ≤ ‖((d⁻¹ : Kvˣ) : Kv)‖ ∧
        ‖((d⁻¹ : Kvˣ) : Kv)‖ ≤ ((P2mUnitWeightK.qv K v) ^ (-(N₁ : ℤ)))⁻¹)},
    isCompact_annulus K v _ _, fun d h1 h2 => ?_⟩
  obtain ⟨n, u, hu, rfl⟩ := exists_eq_piU_zpow_mul K v d
  rw [norm_algebraMap_piU_zpow_mul K L v w₀ n hu] at h1 h2
  have hn1 : n < N₁ := by
    by_contra hle
    push_neg at hle
    have : Q K L v w₀ ^ (-n) ≤ (Q K L v w₀)⁻¹ ^ N₁ := by
      rw [← zpow_natCast, inv_zpow', zpow_le_zpow_iff_right₀ hQ]; omega
    linarith
  have hn2 : -(N₂ : ℤ) < n := by
    by_contra hle
    push_neg at hle
    have : Q K L v w₀ ^ (N₂ : ℤ) ≤ Q K L v w₀ ^ (-n) := by
      rw [zpow_le_zpow_iff_right₀ hQ]; omega
    rw [zpow_natCast] at this
    linarith
  have hnorm : ‖((piU K v ^ n * u : Kvˣ) : Kv)‖ = P2mUnitWeightK.qv K v ^ (-n) := by
    rw [Units.val_mul, Units.val_zpow_eq_zpow_val, norm_mul, norm_zpow, norm_piU, hu, mul_one, inv_zpow']
  have hnorm' : ‖(((piU K v ^ n * u)⁻¹ : Kvˣ) : Kv)‖ = (P2mUnitWeightK.qv K v ^ (-n))⁻¹ := by
    rw [Units.val_inv_eq_inv_val, norm_inv, hnorm]
  simp only [Set.mem_setOf_eq, hnorm, hnorm']
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · rw [zpow_le_zpow_iff_right₀ hq]; omega
  · rw [zpow_le_zpow_iff_right₀ hq]; omega
  · rw [inv_le_inv₀ (zpow_pos hq0 _) (zpow_pos hq0 _), zpow_le_zpow_iff_right₀ hq]; omega
  · rw [inv_le_inv₀ (zpow_pos hq0 _) (zpow_pos hq0 _), zpow_le_zpow_iff_right₀ hq]; omega

theorem exists_bounds_of_isCompact {C : Set (EE)ˣ} (hC : IsCompact C) :
    ∃ m M : ℝ, 0 < m ∧ m ≤ M ∧ ∀ c ∈ C, m ≤ ‖cw K L v w₀ (c : EE)‖ ∧ ‖cw K L v w₀ (c : EE)‖ ≤ M := by
  haveI := AutomorphicForm.isTopologicalRing_tensor K L Kv
  have hcont : Continuous fun c : (EE)ˣ => ‖cw K L v w₀ (c : EE)‖ :=
    ((continuous_cw K L v w₀).comp Units.continuous_val).norm
  by_cases hne : C.Nonempty
  · obtain ⟨c₀, hc₀, hmin⟩ := hC.exists_isMinOn hne hcont.continuousOn
    obtain ⟨c₁, hc₁, hmax⟩ := hC.exists_isMaxOn hne hcont.continuousOn
    exact ⟨‖cw K L v w₀ (c₀ : EE)‖, ‖cw K L v w₀ (c₁ : EE)‖,
      norm_pos_iff.2 (cw_ne_zero_of_isUnit K L v w₀ (Units.isUnit c₀)), hmax hc₀,
      fun c hc => ⟨hmin hc, hmax hc⟩⟩
  · exact ⟨1, 1, one_pos, le_rfl, fun c hc => absurd ⟨c, hc⟩ hne⟩

def iotaU : Kvˣ →* (EE)ˣ :=
  Units.map ((Algebra.TensorProduct.includeRight : Kv →ₐ[K] EE) : Kv →* EE)

theorem continuous_iotaU [FiniteDimensional K L] : Continuous (iotaU K L v) := by
  haveI := AutomorphicForm.isTopologicalRing_tensor K L Kv
  apply Continuous.units_map
  have h : Continuous (algebraMap Kv EE) := IsModuleTopology.continuous_of_linearMap (Algebra.linearMap Kv EE)
  have heq : (((Algebra.TensorProduct.includeRight : Kv →ₐ[K] EE) : Kv →* EE) : Kv → EE) = algebraMap Kv EE := by
    funext r
    show Algebra.TensorProduct.includeRight (R := K) (A := L) r = algebraMap Kv EE r
    rw [Algebra.TensorProduct.includeRight_apply, TensorProduct.RightActions.algebraMap_eval]
  rw [heq]; exact h

theorem properness
    [FiniteDimensional K L] [IsGalois K L]
    (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (C : Set ((EE)ˣ × (EE)ˣ)) (hC : IsCompact C) :
    ∃ D : Set ((EE)ˣ × (EE)ˣ), IsCompact D ∧
      ∀ q : (EE)ˣ × (EE)ˣ, βs K L v w₀ ((q.1 : EE), (q.2 : EE)) ≠ 0 →
        ((Units.map (sigmaTensor K L Kv σ : EE →* EE)) q.1 * q.1⁻¹,
          (Units.map (sigmaTensor K L Kv σ : EE →* EE)) q.2 * q.2⁻¹) ∈ C → q ∈ D := by
  haveI := AutomorphicForm.isTopologicalRing_tensor K L Kv
  obtain ⟨C₁, hC₁, h₁⟩ :=
    AutomorphicForm.exists_isCompact_forall_exists_includeRight_mul_mem_of_sigmaTensor_mul_inv_mem_adicCompletion
      K L σ hgen v (Prod.fst '' C) (hC.image continuous_fst)
  obtain ⟨C₂, hC₂, h₂⟩ :=
    AutomorphicForm.exists_isCompact_forall_exists_includeRight_mul_mem_of_sigmaTensor_mul_inv_mem_adicCompletion
      K L σ hgen v (Prod.snd '' C) (hC.image continuous_snd)
  obtain ⟨m₁, M₁, hm₁, hmM₁, hb₁⟩ := exists_bounds_of_isCompact K L v w₀ hC₁
  obtain ⟨m₂, M₂, hm₂, hmM₂, hb₂⟩ := exists_bounds_of_isCompact K L v w₀ hC₂
  have hQ0 := Q_pos K L v w₀
  obtain ⟨P₁, hP₁, hP₁mem⟩ := exists_isCompact_norm_algebraMap_mem K L v w₀ m₁ (M₁ * Q K L v w₀) hm₁
  obtain ⟨P₂, hP₂, hP₂mem⟩ := exists_isCompact_norm_algebraMap_mem K L v w₀ m₂ (M₂ * Q K L v w₀) hm₂
  set F : Kvˣ × (EE)ˣ → (EE)ˣ := fun pc => (iotaU K L v pc.1)⁻¹ * pc.2 with hF
  have hFc : Continuous F := ((continuous_iotaU K L v).comp continuous_fst).inv.mul continuous_snd
  refine ⟨(F '' (P₁ ×ˢ C₁)) ×ˢ (F '' (P₂ ×ˢ C₂)), ((hP₁.prod hC₁).image hFc).prod ((hP₂.prod hC₂).image hFc), ?_⟩
  intro q hq hqC
  rw [βs_ne_zero_iff] at hq

  have key : ∀ (qi : (EE)ˣ) (Ci : Set (EE)ˣ) (Pi : Set Kvˣ) (mi Mi : ℝ), 0 < mi →
      (∀ c ∈ Ci, mi ≤ ‖cw K L v w₀ (c : EE)‖ ∧ ‖cw K L v w₀ (c : EE)‖ ≤ Mi) →
      (∀ d : Kvˣ, mi ≤ ‖algebraMap Kv Lw (d : Kv)‖ → ‖algebraMap Kv Lw (d : Kv)‖ ≤ Mi * Q K L v w₀ → d ∈ Pi) →
      (qi : EE) ∈ box K L v w₀ →
      (∃ p : Kvˣ, Units.map ((Algebra.TensorProduct.includeRight : Kv →ₐ[K] EE) : Kv →* EE) p * qi ∈ Ci) →
      qi ∈ F '' (Pi ×ˢ Ci) := by
    intro qi Ci Pi mi Mi hmi hbi hPi hbox ⟨p, hp⟩
    refine ⟨(p, iotaU K L v p * qi), ⟨?_, hp⟩, by simp only [hF, inv_mul_cancel_left]⟩
    have hc := hbi _ hp
    have hval : ((Units.map ((Algebra.TensorProduct.includeRight : Kv →ₐ[K] EE) : Kv →* EE) p : (EE)ˣ) : EE) =
        (1 : L) ⊗ₜ[K] (p : Kv) := rfl
    have hcw : cw K L v w₀ ((Units.map ((Algebra.TensorProduct.includeRight : Kv →ₐ[K] EE) : Kv →* EE) p * qi : (EE)ˣ) : EE) =
        algebraMap Kv Lw (p : Kv) * cw K L v w₀ (qi : EE) := by
      rw [Units.val_mul, cw_mul, hval, cw_tmul_one]
    rw [hcw, norm_mul] at hc
    rw [box, Set.mem_setOf_eq] at hbox
    have hN0 : 0 ≤ ‖algebraMap Kv Lw (p : Kv)‖ := norm_nonneg _
    apply hPi
    ·
      exact hc.1.trans (mul_le_of_le_one_right hN0 hbox.2)
    ·
      have h3 : ‖algebraMap Kv Lw (p : Kv)‖ * (Q K L v w₀)⁻¹ ≤ Mi :=
        (mul_le_mul_of_nonneg_left hbox.1.le hN0).trans hc.2
      rwa [mul_inv_le_iff₀ hQ0] at h3
  refine ⟨key q.1 C₁ P₁ m₁ M₁ hm₁ hb₁ hP₁mem hq.1 (h₁ q.1 ⟨_, hqC, rfl⟩),
    key q.2 C₂ P₂ m₂ M₂ hm₂ hb₂ hP₂mem hq.2 (h₂ q.2 ⟨_, hqC, rfl⟩)⟩

end E8A.A0
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"

namespace E8A
namespace A0

open MeasureTheory NumberField IsDedekindDomain AutomorphicForm
open LanglandsTunnell.CubicInduction (diagUnits2)
open scoped TensorProduct TensorProduct.RightActions Classical

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K))

theorem nonempty_extension : Nonempty (v.Extension (𝓞 L)) := by
  haveI := v.isMaximal
  obtain ⟨Q, hQmax, hQover⟩ := Ideal.exists_maximal_ideal_liesOver_of_isIntegral (S := 𝓞 L) v.asIdeal
  have hQ : Q ≠ ⊥ := Ideal.ne_bot_of_liesOver_of_ne_bot v.ne_bot Q
  refine ⟨⟨⟨Q, hQmax.isPrime, hQ⟩, ?_⟩⟩
  apply HeightOneSpectrum.ext
  simp only [HeightOneSpectrum.under_asIdeal]
  exact hQover.over.symm

end E8A.A0
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"

end
p2m_reactivate "P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mUnitWeightK P2MW.S_AutomorphicForm_exists_torusSection_forall_normString_diagUnits2_eq.P2mInertUnitE2"

open MeasureTheory NumberField IsDedekindDomain
open LanglandsTunnell.CubicInduction (diagUnits2)
open scoped TensorProduct TensorProduct.RightActions Classical

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L]
    (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (v : HeightOneSpectrum (𝓞 K))
    [MeasurableSpace (L ⊗[K] v.adicCompletion K)] [BorelSpace (L ⊗[K] v.adicCompletion K)] :
    ∃ βs : (L ⊗[K] v.adicCompletion K) × (L ⊗[K] v.adicCompletion K) → ℝ, Measurable βs ∧ (∀ p, 0 ≤ βs p ∧ βs p ≤ 1) ∧
      (∀ C : Set ((L ⊗[K] v.adicCompletion K)ˣ × (L ⊗[K] v.adicCompletion K)ˣ), IsCompact C →
        ∃ D : Set ((L ⊗[K] v.adicCompletion K)ˣ × (L ⊗[K] v.adicCompletion K)ˣ), IsCompact D ∧
          ∀ q : (L ⊗[K] v.adicCompletion K)ˣ × (L ⊗[K] v.adicCompletion K)ˣ, βs ((q.1 : (L ⊗[K] v.adicCompletion K)), (q.2 : (L ⊗[K] v.adicCompletion K))) ≠ 0 →
            ((Units.map (AutomorphicForm.sigmaTensor K L (v.adicCompletion K) σ : (L ⊗[K] v.adicCompletion K) →* (L ⊗[K] v.adicCompletion K))) q.1 * q.1⁻¹, (Units.map (AutomorphicForm.sigmaTensor K L (v.adicCompletion K) σ : (L ⊗[K] v.adicCompletion K) →* (L ⊗[K] v.adicCompletion K))) q.2 * q.2⁻¹) ∈ C → q ∈ D) ∧
      ∀ (α β : (L ⊗[K] v.adicCompletion K)ˣ) (a b : (v.adicCompletion K)ˣ), a ≠ b →
        AutomorphicForm.normString K L (v.adicCompletion K) σ (diagUnits2 α β) =
          AutomorphicForm.toTensorGL K L (v.adicCompletion K) (diagUnits2 a b) →
        ∀ (τ' : @Measure (AutomorphicForm.twistedCentralizer K L (v.adicCompletion K) σ (diagUnits2 α β))
            (AutomorphicForm.twistedCentralizerBorel K L (v.adicCompletion K) σ (diagUnits2 α β))),
          @Measure.IsHaarMeasure _ _ _
            (AutomorphicForm.twistedCentralizerBorel K L (v.adicCompletion K) σ (diagUnits2 α β)) τ' →
          τ' {x | (x : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) ∈ AutomorphicForm.semiLocalIntegralSet K L v} = 1 →
        ∀ p : (L ⊗[K] v.adicCompletion K) × (L ⊗[K] v.adicCompletion K), IsUnit p.1 → IsUnit p.2 →
          @integral _ ℝ _ _ (AutomorphicForm.twistedCentralizerBorel K L (v.adicCompletion K) σ (diagUnits2 α β)) τ'
            (fun t => βs ((((t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)) 0 0) * p.1,
              (((t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)) 1 1) * p.2)) = 1 := by
  obtain ⟨w₀⟩ := E8A.A0.nonempty_extension K L v
  refine ⟨E8A.A0.βs K L v w₀, E8A.A0.measurable_βs K L v w₀, E8A.A0.βs_nonneg_le_one K L v w₀,
    fun C hC => E8A.A0.properness K L v w₀ σ hgen C hC, ?_⟩
  intro α β a b hab hN τ' hτ' hτ'1 p hp1 hp2
  exact E8A.A0.section_property K L v w₀ σ hgen α β a b hab hN τ' hτ' hτ'1 p hp1 hp2
