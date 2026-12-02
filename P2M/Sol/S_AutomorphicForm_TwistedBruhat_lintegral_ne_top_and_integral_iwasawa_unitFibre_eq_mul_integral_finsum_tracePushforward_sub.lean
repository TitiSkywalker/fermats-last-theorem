import Mathlib
import Definitions.Def_AutomorphicForm_TwistedOrbital
import Definitions.Def_AutomorphicForm_TwistedCuspKernel
import Definitions.Def_AutomorphicForm_FactorizableTestFn
import Definitions.Def_AutomorphicForm_AdelicKernel
import Definitions.Def_AutomorphicForm_AdelicMaximalCompact
import Definitions.Def_NumberField_IdeleProductMeasure
import Definitions.Def_NumberField_TateGlobalZeta
import Definitions.Def_TwistedNormClasses
import Definitions.Def_AutomorphicForm_GL2ConjugacyCells
import Definitions.Def_AutomorphicForm_TruncationOperator
import Definitions.Def_NumberField_AdelicHeight
import Definitions.Def_AutomorphicForm_AdelicLsXi
import Definitions.Def_AutomorphicForm_ConstantTerm
import Definitions.Def_AutomorphicForm_SigmaAdelicAction
import Definitions.Def_AutomorphicForm_CentreCutSiegelSet
import Definitions.Def_NumberField_AdelicLevel
import Definitions.Def_NumberField_AdelicBox
import Definitions.Def_NumberField_AdelicHaar
import Definitions.Def_M4aHerbrand_IdeleClassVocab
import Theorems.Thm_UnipotentTermCuspBound_exists_forall_setLIntegral_tsum_setLIntegral_enorm_mul_tsum_tsum_enorm_sub_ne_top
import Theorems.Thm_AutomorphicForm_exists_forall_setLIntegral_tsum_borelSubgroup_cosets_eq_mul_lintegral_iwasawa
import Theorems.Thm_AutomorphicForm_continuous_and_hasCompactSupport_of_isFactorizableTestFn
import Theorems.Thm_AutomorphicForm_adelicKernelLocalFiniteness
import Theorems.Thm_NumberField_AdeleRing_secondCountableTopology
import Theorems.Thm_NumberField_AdelicHeight_continuous_adelicHeight
import Theorems.Thm_AutomorphicForm_continuous_unipotentGL2
import Theorems.Thm_NumberField_AdelicHeight_adelicHeight_globalPoints_mul_of_mem_borelSubgroup
import Theorems.Thm_NumberField_AdeleRing_distribHaarChar_algebraMap
import Theorems.Thm_NumberField_TateGlobal_continuous_ideleNorm_det
import Theorems.Thm_NumberField_AdeleRing_secondCountableTopology_generalLinearGroup_finTwo
import Theorems.Thm_NumberField_TateGlobal_continuous_ideleNorm
import Definitions.Def_AutomorphicForm_FormalBaseChange
import Definitions.Def_NumberField_PrincipalLevel
import Definitions.Def_LanglandsTunnell_ConverseData
import Definitions.Def_LocalLanglands_HeckeCosetLocal
import Definitions.Def_M4aHerbrand_GenuineDescent
import Definitions.Def_AdelicDock_LocalEmbedding
import Definitions.Def_AutomorphicForm_TwistedAdelicKernel
import Definitions.Def_AutomorphicForm_CarrierPins
import Definitions.Def_AutomorphicForm_BorelSubgroup
import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
import Theorems.Thm_AutomorphicForm_ideleNorm_det_globalPoints
import Theorems.Thm_AutomorphicForm_ideleNorm_det_sigmaAdelicAct
import Theorems.Thm_NumberField_AdelicHeight_adelicHeight_unipotentGL2_mul_and_centralScalar_mul
import Theorems.Thm_NumberField_TateGlobal_exists_continuous_monoidHom_ideleNorm_apply_eq
import Theorems.Thm_NumberField_TateGlobal_exists_isCompact_subset_normOneIdeles_forall_mem_exists_eq_map_algebraMap_mul
import Theorems.Thm_NumberField_TateGlobal_exists_isFundamentalDomain_principalIdeles_forall_exists_integrableOn_min_ideleNorm_pow
import Theorems.Thm_AutomorphicForm_WindowedSiegel_exists_forall_adelicHeight_globalPoints_mul_le_of_subset_iUnion_mul_centreCutSiegelSet
import Theorems.Thm_NumberField_AdelicHeight_adelicHeight_globalPoints_mul_of_apply_one_zero_eq_zero
import Theorems.Thm_NumberField_AdelicBox_integral_cond_adelicBox_comp_mul_algebraMap
import Theorems.Thm_NumberField_AdelicHaar_exists_lintegral_adelicGLHaar_eq_mul_lintegral_iwasawa
import Theorems.Thm_NumberField_AdelicHaar_measurePreserving_mul_algebraMap_adelicAddHaar
import Definitions.Def_AutomorphicForm_AdelicTracePushforward
import Definitions.Def_AutomorphicForm_TransversalMeasure
import Theorems.Thm_AutomorphicForm_TwistedBruhat_finsum_unitFibre_iwasawa_eq_finsum_trace_ne_zero_and_finsum_unitFibre_unipotent_eq_finsum
import Theorems.Thm_AutomorphicForm_TwistedBruhat_integrableOn_and_setIntegral_indicator_constantTerm_unitFibre_eq_mul_ite_integral_tracePushforward
import Theorems.Thm_AutomorphicForm_TwistedBruhat_integrableOn_and_setIntegral_finsum_trace_ne_zero_unipotentMerge_eq_mul_finsum_tracePushforward
import P2M.Util
namespace P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub
attribute [-instance] instCountableOfNumberField_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions
attribute [-simp] ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply AutomorphicForm.mem_inducedSectionSubmodule_iff FLT.HaarFiniteOrderGates.negContinuousAddEquiv_apply FLT.HaarFiniteOrderGates.doublingContinuousAddEquiv_apply FLT.HaarFiniteOrderGates.invContinuousMulEquiv_apply

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

open MeasureTheory NumberField
open scoped Pointwise ENNReal

noncomputable section

namespace R1FibreUnfold

section Basic

open AutomorphicForm AutomorphicForm.TwistedBruhat IsDedekindDomain
open scoped TensorProduct

end Basic

section CuspIndex

open LT.TwistedNorm AutomorphicForm AutomorphicForm.TwistedBruhat

variable {K L : Type} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]

end CuspIndex

section UpperTriangular

open AutomorphicForm AutomorphicForm.TwistedBruhat

variable {K L : Type} [Field K] [Field L] [Algebra K L]

variable (L) in

def fib (p q : L) : Set (GL (Fin 2) L) :=
  {δ : GL (Fin 2) L | (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = p ∧
    (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = q}

theorem norm_inv' {x : L} (hx : x ≠ 0) : Algebra.norm K x⁻¹ = (Algebra.norm K x)⁻¹ :=
  eq_inv_of_mul_eq_one_left (by rw [← map_mul, inv_mul_cancel₀ hx, map_one])

end UpperTriangular

section AdelicAlgebra

open AutomorphicForm IsDedekindDomain

variable (K L : Type) [Field K] [Field L] [NumberField L] [Algebra K L]
variable (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)

end AdelicAlgebra

section Box

open AutomorphicForm IsDedekindDomain NumberField.AdelicHaar NumberField.AdelicBox

variable (L : Type) [Field L] [NumberField L]

attribute [local instance] NumberField.AdelicHaar.adeleBorel

theorem borelSpace_adele : BorelSpace (AdeleRing (𝓞 L) L) := borelSpace_adeleBorel (𝓞 L) L

attribute [local instance] borelSpace_adele

scoped instance isAddHaarMeasure_adelicAddHaar' : (adelicAddHaar (𝓞 L) L).IsAddHaarMeasure :=
  isAddHaarMeasure_adelicAddHaar (𝓞 L) L

theorem countable_numberField : Countable L :=
  (Module.Free.chooseBasis ℚ L).equivFun.toEquiv.countable_iff.2 inferInstance

scoped instance regular_adelicAddHaar : (adelicAddHaar (𝓞 L) L).Regular := by
  unfold adelicAddHaar; infer_instance

end Box

section FibreKernels

open AutomorphicForm AutomorphicForm.TwistedBruhat NumberField.AdelicHeight IsDedekindDomain
open NumberField.AdelicHaar NumberField.AdelicBox

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]
variable (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)

attribute [local instance] NumberField.AdelicHaar.adeleBorel
attribute [local instance] borelSpace_adele

def Bf (T : Set (GL (Fin 2) L)) (φ : AdelicGL2 (𝓞 L) L → ℂ) (x y : AdelicGL2 (𝓞 L) L) : ℂ :=
  ∑ᶠ δ ∈ T, φ (x⁻¹ * globalPoints (𝓞 L) L δ * sigmaAdelicAct K L D σ y)

def CTf (T : Set (GL (Fin 2) L)) (φ : AdelicGL2 (𝓞 L) L → ℂ) (x y : AdelicGL2 (𝓞 L) L) : ℂ :=
  constantTerm (ProbabilityTheory.cond (adelicAddHaar (𝓞 L) L) (adelicBox L)) (fun t => unipotentGL2 t)
    (Bf K L D σ T φ x) y

variable {K L D σ}

end FibreKernels

section IndexEquiv

open AutomorphicForm AutomorphicForm.TwistedBruhat NumberField.AdelicHeight IsDedekindDomain
open NumberField.AdelicHaar NumberField.AdelicBox

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]

abbrev N1 : Type := {a : Lˣ // Algebra.norm K (a : L) = 1}

variable {K L}

def mulN1 (w : Lˣ) (hw : Algebra.norm K (w : L) = 1) : N1 K L ≃ N1 K L where
  toFun a := ⟨a.1 * w, by rw [Units.val_mul, map_mul, a.2, hw, one_mul]⟩
  invFun a := ⟨a.1 * w⁻¹, by
    rw [Units.val_mul, map_mul, a.2, one_mul, Units.val_inv_eq_inv_val, norm_inv' (Units.ne_zero w), hw,
      inv_one]⟩
  left_inv a := Subtype.ext (by simp)
  right_inv a := Subtype.ext (by simp)

@[scoped simp] theorem mulN1_apply_val (w : Lˣ) (hw : Algebra.norm K (w : L) = 1) (a : N1 K L) :
    ((mulN1 w hw a).1 : Lˣ) = a.1 * w := rfl

variable (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
variable (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)

attribute [local instance] NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.glBorel
attribute [local instance] borelSpace_adele

variable (K L) in

def fibreTerm (φ : AdelicGL2 (𝓞 L) L → ℂ) (R : ℝ) (g : AdelicGL2 (𝓞 L) L) (z : (AdeleRing (𝓞 L) L)ˣ)
    (s : Lˣ) (a : {α : Lˣ // Algebra.norm K (α : L) = 1}) : ℂ :=
  (∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = (s : L) ∧
      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = (s : L) * ((a : Lˣ) : L)},
      φ (g⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
        AutomorphicForm.sigmaAdelicAct K L D σ
          (AutomorphicForm.centralScalar (𝓞 L) L z * g))) -
    Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
    (@AutomorphicForm.constantTerm _
      (adeleBorel (𝓞 L) L) _ _
      (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
      (fun t => AutomorphicForm.unipotentGL2 t)
      (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
          (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = (s : L) ∧
          (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = (s : L) * ((a : Lˣ) : L)},
        φ (g⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
          AutomorphicForm.sigmaAdelicAct K L D σ y)))
      (AutomorphicForm.centralScalar (𝓞 L) L z * g)

theorem fibreTerm_eq (φ : AdelicGL2 (𝓞 L) L → ℂ) (R : ℝ) (g : AdelicGL2 (𝓞 L) L) (z : (AdeleRing (𝓞 L) L)ˣ)
    (s : Lˣ) (a : N1 K L) :
    fibreTerm K L D σ hgen φ R g z s a =
      Bf K L D σ (normUnipotentSet K L σ hgen ∩ fib L (s : L) ((s : L) * ((a : Lˣ) : L))) φ g
          (centralScalar (𝓞 L) L z * g) -
        Set.indicator (highSet (adelicHeight L) (Real.exp R))
          (CTf K L D σ (fib L (s : L) ((s : L) * ((a : Lˣ) : L))) φ g) (centralScalar (𝓞 L) L z * g) :=
  rfl

end IndexEquiv

section Continuity

open AutomorphicForm IsDedekindDomain

variable (L : Type) [Field L] [NumberField L]

theorem exists_finite_forall_ne_zero_mem (hfin : AdelicKernelLocalFiniteness L)
    (φ : AdelicGL2 (𝓞 L) L → ℂ) (hφs : HasCompactSupport φ)
    {X Y : Set (AdelicGL2 (𝓞 L) L)} (hX : IsCompact X) (hY : IsCompact Y) :
    ∃ Γ : Set (GL (Fin 2) L), Γ.Finite ∧ ∀ x ∈ X, ∀ y ∈ Y, ∀ δ : GL (Fin 2) L,
      φ (x⁻¹ * globalPoints (𝓞 L) L δ * y) ≠ 0 → δ ∈ Γ := by
  have hC : IsCompact (X * tsupport φ * Y⁻¹) := (hX.mul hφs).mul hY.inv
  refine ⟨{δ | (1 : AdelicGL2 (𝓞 L) L)⁻¹ * globalPoints (𝓞 L) L δ * 1 ∈ X * tsupport φ * Y⁻¹}, hfin _ hC 1 1, ?_⟩
  intro x hx y hy δ hδ
  have hmem : x⁻¹ * globalPoints (𝓞 L) L δ * y ∈ tsupport φ := subset_tsupport φ hδ
  have h : globalPoints (𝓞 L) L δ = x * (x⁻¹ * globalPoints (𝓞 L) L δ * y) * y⁻¹ := by group
  change (1 : AdelicGL2 (𝓞 L) L)⁻¹ * globalPoints (𝓞 L) L δ * 1 ∈ X * tsupport φ * Y⁻¹
  rw [inv_one, one_mul, mul_one, h]
  exact Set.mul_mem_mul (Set.mul_mem_mul hx hmem) (Set.inv_mem_inv.mpr hy)

theorem finsum_mem_eq_sum_of_mem (hfin : AdelicKernelLocalFiniteness L)
    (φ : AdelicGL2 (𝓞 L) L → ℂ) (hφs : HasCompactSupport φ) (T : Set (GL (Fin 2) L))
    {X Y : Set (AdelicGL2 (𝓞 L) L)} (hX : IsCompact X) (hY : IsCompact Y) :
    ∃ t : Finset (GL (Fin 2) L), (t : Set (GL (Fin 2) L)) ⊆ T ∧ ∀ x ∈ X, ∀ y ∈ Y,
      ∑ᶠ δ ∈ T, φ (x⁻¹ * globalPoints (𝓞 L) L δ * y) = ∑ δ ∈ t, φ (x⁻¹ * globalPoints (𝓞 L) L δ * y) := by
  obtain ⟨Γ, hΓ, hmem⟩ := exists_finite_forall_ne_zero_mem L hfin φ hφs hX hY
  have hΓT : (Γ ∩ T).Finite := hΓ.subset Set.inter_subset_left
  refine ⟨hΓT.toFinset, fun δ hδ => (hΓT.mem_toFinset.mp hδ).2, fun x hx y hy => ?_⟩
  apply finsum_mem_eq_sum_of_subset
  · rintro δ ⟨hδT, hδs⟩
    exact hΓT.mem_toFinset.mpr ⟨hmem x hx y hy δ hδs, hδT⟩
  · intro δ hδ
    exact (hΓT.mem_toFinset.mp hδ).2

theorem continuous_finsum_mem (hfin : AdelicKernelLocalFiniteness L)
    (φ : AdelicGL2 (𝓞 L) L → ℂ) (hφc : Continuous φ) (hφs : HasCompactSupport φ) (T : Set (GL (Fin 2) L)) :
    Continuous fun p : AdelicGL2 (𝓞 L) L × AdelicGL2 (𝓞 L) L =>
      ∑ᶠ δ ∈ T, φ (p.1⁻¹ * globalPoints (𝓞 L) L δ * p.2) := by
  rw [continuous_iff_continuousAt]
  intro p
  obtain ⟨X, hX, hXn⟩ := exists_compact_mem_nhds p.1
  obtain ⟨Y, hY, hYn⟩ := exists_compact_mem_nhds p.2
  obtain ⟨t, -, ht⟩ := finsum_mem_eq_sum_of_mem L hfin φ hφs T hX hY
  have hsum : Continuous fun q : AdelicGL2 (𝓞 L) L × AdelicGL2 (𝓞 L) L =>
      ∑ δ ∈ t, φ (q.1⁻¹ * globalPoints (𝓞 L) L δ * q.2) := by
    refine continuous_finsetSum t fun δ _ => hφc.comp ?_
    exact (continuous_fst.inv.mul continuous_const).mul continuous_snd
  refine ((hsum.continuousOn (s := X ×ˢ Y)).congr fun q hq => ht q.1 hq.1 q.2 hq.2).continuousAt ?_
  exact prod_mem_nhds hXn hYn

theorem continuous_centralScalar : Continuous (centralScalar (𝓞 L) L) := by
  refine Units.continuous_iff.mpr ⟨?_, ?_⟩
  · refine continuous_matrix fun i j => ?_
    change Continuous fun z : (AdeleRing (𝓞 L) L)ˣ => Matrix.scalar (Fin 2) (z : AdeleRing (𝓞 L) L) i j
    simp only [Matrix.scalar_apply, Matrix.diagonal_apply]
    split_ifs
    · exact Units.continuous_val
    · exact continuous_const
  · refine continuous_matrix fun i j => ?_
    change Continuous fun z : (AdeleRing (𝓞 L) L)ˣ =>
      Matrix.scalar (Fin 2) ((z⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L) i j
    simp only [Matrix.scalar_apply, Matrix.diagonal_apply]
    split_ifs
    · exact Units.continuous_coe_inv
    · exact continuous_const

theorem secondCountableTopology_units_adeleRing : SecondCountableTopology (AdeleRing (𝓞 L) L)ˣ := by
  haveI : SecondCountableTopology (AdeleRing (𝓞 L) L) := NumberField.AdeleRing.secondCountableTopology L
  haveI : SecondCountableTopology (AdeleRing (𝓞 L) L)ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.isEmbedding.secondCountableTopology
  exact Units.isEmbedding_embedProduct.secondCountableTopology

end Continuity

section Measurability

open AutomorphicForm AutomorphicForm.TwistedBruhat NumberField.AdelicHeight IsDedekindDomain
open NumberField.AdelicHaar NumberField.AdelicBox

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]
variable (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
variable (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)

attribute [local instance] NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.glBorel
attribute [local instance] borelSpace_adele

theorem continuous_comp_pair {X W P : Type} [TopologicalSpace X] [TopologicalSpace W] [TopologicalSpace P]
    (F : X → W → ℂ) (hF : Continuous fun q : X × W => F q.1 q.2) (a : P → X) (ha : Continuous a) (e : P → W)
    (he : Continuous e) : Continuous fun p : P => F (a p) (e p) :=
  hF.comp (ha.prodMk he)

theorem continuous_unipotentGL2' :
    Continuous fun q : AdeleRing (𝓞 L) L => (unipotentGL2 q : AdelicGL2 (𝓞 L) L) :=
  AutomorphicForm.continuous_unipotentGL2 (R := AdeleRing (𝓞 L) L)

theorem continuous_Bf (hloc : AdelicKernelLocalFiniteness L) (φ : AdelicGL2 (𝓞 L) L → ℂ) (hφc : Continuous φ)
    (hφs : HasCompactSupport φ) (T' : Set (GL (Fin 2) L)) :
    Continuous fun p : AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ =>
      Bf K L D σ T' φ p.1 (centralScalar (𝓞 L) L p.2 * p.1) := by
  unfold Bf
  exact continuous_comp_pair
    (fun g w : AdelicGL2 (𝓞 L) L => ∑ᶠ δ ∈ T', φ (g⁻¹ * globalPoints (𝓞 L) L δ * w))
    (continuous_finsum_mem L hloc φ hφc hφs T') Prod.fst continuous_fst
    (fun p : AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ => sigmaAdelicAct K L D σ (centralScalar (𝓞 L) L p.2 * p.1))
    ((continuous_sigmaAdelicAct K L D σ).comp
      (((continuous_centralScalar L).comp continuous_snd).mul continuous_fst))

theorem continuous_Bf_unipotent (hloc : AdelicKernelLocalFiniteness L) (φ : AdelicGL2 (𝓞 L) L → ℂ)
    (hφc : Continuous φ) (hφs : HasCompactSupport φ) (T' : Set (GL (Fin 2) L)) :
    Continuous fun r : (AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ) × AdeleRing (𝓞 L) L =>
      Bf K L D σ T' φ r.1.1 (unipotentGL2 r.2 * (centralScalar (𝓞 L) L r.1.2 * r.1.1)) := by
  unfold Bf
  refine continuous_comp_pair
    (fun g w : AdelicGL2 (𝓞 L) L => ∑ᶠ δ ∈ T', φ (g⁻¹ * globalPoints (𝓞 L) L δ * w))
    (continuous_finsum_mem L hloc φ hφc hφs T')
    (fun r : (AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ) × AdeleRing (𝓞 L) L => r.1.1)
    (continuous_fst.comp continuous_fst)
    (fun r : (AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ) × AdeleRing (𝓞 L) L =>
      sigmaAdelicAct K L D σ (unipotentGL2 r.2 * (centralScalar (𝓞 L) L r.1.2 * r.1.1))) ?_
  exact (continuous_sigmaAdelicAct K L D σ).comp
    (((continuous_unipotentGL2' L).comp continuous_snd).mul
      ((((continuous_centralScalar L).comp (continuous_snd.comp continuous_fst))).mul
        (continuous_fst.comp continuous_fst)))

open Classical in

theorem indicator_CTf_eq_ite (R : ℝ) (φ : AdelicGL2 (𝓞 L) L → ℂ) (T' : Set (GL (Fin 2) L))
    (z : (AdeleRing (𝓞 L) L)ˣ) (g : AdelicGL2 (𝓞 L) L) :
    Set.indicator (highSet (adelicHeight L) (Real.exp R)) (CTf K L D σ T' φ g) (centralScalar (𝓞 L) L z * g) =
      if Real.exp R < adelicHeight L (centralScalar (𝓞 L) L z * g) then
        ∫ q, Bf K L D σ T' φ g (unipotentGL2 q * (centralScalar (𝓞 L) L z * g))
          ∂(ProbabilityTheory.cond (adelicAddHaar (𝓞 L) L) (adelicBox L))
      else 0 := by
  rw [Set.indicator_apply]
  rfl

theorem measurable_fibreTerm
    [MeasurableSpace (AdeleRing (𝓞 L) L)ˣ] [BorelSpace (AdeleRing (𝓞 L) L)ˣ]
    (hloc : AdelicKernelLocalFiniteness L) (φ : AdelicGL2 (𝓞 L) L → ℂ) (hφc : Continuous φ)
    (hφs : HasCompactSupport φ) (R : ℝ) (s : Lˣ) (a : N1 K L) :
    Measurable fun p : AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ => fibreTerm K L D σ hgen φ R p.1 p.2 s a := by
  classical
  haveI := NumberField.AdelicHaar.borelSpace_glBorel (Fin 2) (𝓞 L) L
  haveI : SecondCountableTopology (AdeleRing (𝓞 L) L) := NumberField.AdeleRing.secondCountableTopology L
  haveI : SecondCountableTopology (AdeleRing (𝓞 L) L)ˣ := secondCountableTopology_units_adeleRing L
  simp only [fibreTerm_eq]
  set T' : Set (GL (Fin 2) L) := normUnipotentSet K L σ hgen ∩ fib L (s : L) ((s : L) * ((a : Lˣ) : L))
  set T'' : Set (GL (Fin 2) L) := fib L (s : L) ((s : L) * ((a : Lˣ) : L))
  have hKm : Measurable fun p : AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ =>
      Bf K L D σ T' φ p.1 (centralScalar (𝓞 L) L p.2 * p.1) :=
    (continuous_Bf K L D σ hloc φ hφc hφs T').measurable
  have hhigh : MeasurableSet {p : AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ |
      Real.exp R < adelicHeight L (centralScalar (𝓞 L) L p.2 * p.1)} :=
    ((NumberField.AdelicHeight.continuous_adelicHeight L).comp
      (((continuous_centralScalar L).comp continuous_snd).mul continuous_fst)).measurable measurableSet_Ioi
  have hCT : StronglyMeasurable fun p : AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ =>
      ∫ q, (fun r : (AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ) × AdeleRing (𝓞 L) L =>
        Bf K L D σ T'' φ r.1.1 (unipotentGL2 r.2 * (centralScalar (𝓞 L) L r.1.2 * r.1.1))) (p, q)
        ∂(ProbabilityTheory.cond (adelicAddHaar (𝓞 L) L) (adelicBox L)) :=
    (continuous_Bf_unipotent K L D σ hloc φ hφc hφs T'').stronglyMeasurable.integral_prod_right'
  have hTm : Measurable fun p : AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ =>
      Set.indicator (highSet (adelicHeight L) (Real.exp R)) (CTf K L D σ T'' φ p.1)
        (centralScalar (𝓞 L) L p.2 * p.1) := by
    simp_rw [indicator_CTf_eq_ite]
    exact Measurable.ite hhigh hCT.measurable measurable_const
  exact hKm.sub hTm

end Measurability

section Shell

open AutomorphicForm NumberField.TateGlobal IsDedekindDomain NumberField.AdelicHaar

variable (L : Type) [Field L] [NumberField L]

attribute [local instance] NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.glBorel
attribute [local instance] borelSpace_adele

theorem borelSpace_GL2 : BorelSpace (AdelicGL2 (𝓞 L) L) := borelSpace_glBorel (Fin 2) (𝓞 L) L

attribute [local instance] borelSpace_GL2

end Shell

end R1FibreUnfold
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

open R1FibreUnfold
open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open AutomorphicForm
open IsDedekindDomain
open scoped TensorProduct

attribute [local instance] NumberField.AdelicHaar.glBorel

namespace G4B1
open MeasureTheory NumberField NumberField.AdelicBox NumberField.AdelicHaar IsDedekindDomain AutomorphicForm in
theorem fibreTerm_one_eq (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]
    (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (φ : AdelicGL2 (𝓞 L) L → ℂ) (R : ℝ) (g : AdelicGL2 (𝓞 L) L)
    (ζ : (AdeleRing (𝓞 L) L)ˣ) (a : R1FibreUnfold.N1 K L) :
    R1FibreUnfold.fibreTerm K L D σ hgen φ R g ζ 1 a =
      (∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = ((a : Lˣ) : L)},
                  φ (g⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * g))) -
                Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = ((a : Lˣ) : L)},
                    φ (g⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * g) := by
  simp only [R1FibreUnfold.fibreTerm, Units.val_one, one_mul]
end G4B1
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicHaar NumberField.AdelicLevel AutomorphicForm
open IsDedekindDomain
open scoped ENNReal NNReal

noncomputable section

namespace TorusUnfold

section Pieces

attribute [local instance] NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel
  NumberField.Idele.ideleBorel NumberField.Idele.borelSpace_ideleBorel
  NumberField.Idele.isHaarMeasure_idelicHaar NumberField.AdelicHaar.isAddHaarMeasure_adelicAddHaar
  NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel

variable (L : Type) [Field L] [NumberField L]

theorem secondCountableTopology_idele' : SecondCountableTopology (AdeleRing (𝓞 L) L)ˣ := by
  haveI := NumberField.AdeleRing.secondCountableTopology L
  haveI : SecondCountableTopology (AdeleRing (𝓞 L) L)ᵐᵒᵖ :=
    (MulOpposite.opHomeomorph (M := AdeleRing (𝓞 L) L)).symm.secondCountableTopology
  exact Units.isInducing_embedProduct.secondCountableTopology

theorem sigmaFinite_idelicHaar' : SigmaFinite (NumberField.Idele.idelicHaar L) := by
  haveI := secondCountableTopology_idele' L
  haveI : LocallyCompactSpace (AdeleRing (𝓞 L) L)ˣ := Units.isClosedEmbedding_embedProduct.locallyCompactSpace
  haveI : SigmaCompactSpace (AdeleRing (𝓞 L) L)ˣ := sigmaCompactSpace_of_locallyCompact_secondCountable
  infer_instance

theorem continuous_diagOne' :
    Continuous (fun t : (AdeleRing (𝓞 L) L)ˣ => (diagOne t : AdelicGL2 (𝓞 L) L)) := by
  refine Units.continuous_iff.2 ⟨?_, ?_⟩
  · show Continuous fun t : (AdeleRing (𝓞 L) L)ˣ => Matrix.diagonal ![(t : AdeleRing (𝓞 L) L), 1]
    refine Continuous.matrix_diagonal (continuous_pi fun i => ?_)
    fin_cases i
    · show Continuous fun t : (AdeleRing (𝓞 L) L)ˣ => (t : AdeleRing (𝓞 L) L)
      exact Units.continuous_val
    · exact continuous_const
  · simp_rw [← map_inv]
    show Continuous fun t : (AdeleRing (𝓞 L) L)ˣ =>
      Matrix.diagonal ![((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L), 1]
    refine Continuous.matrix_diagonal (continuous_pi fun i => ?_)
    fin_cases i
    · show Continuous fun t : (AdeleRing (𝓞 L) L)ˣ => ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)
      exact Units.continuous_coe_inv
    · exact continuous_const

theorem continuous_word :
    Continuous fun p : AdeleRing (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ × ↥(adelicMaximalCompact L) =>
      unipotentGL2 p.1 * (diagOne p.2.1 : AdelicGL2 (𝓞 L) L) * (p.2.2 : AdelicGL2 (𝓞 L) L) :=
  (((AutomorphicForm.continuous_unipotentGL2 (R := AdeleRing (𝓞 L) L)).comp continuous_fst).mul
    ((continuous_diagOne' L).comp continuous_snd.fst)).mul (continuous_subtype_val.comp continuous_snd.snd)

end Pieces
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

section Parametric

end Parametric
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

end TorusUnfold
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

end
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicHaar IsDedekindDomain AutomorphicForm
open scoped ENNReal NNReal

set_option linter.unusedSectionVars false

noncomputable section

namespace TorusUnfold

section Fubini4

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel
  NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel
  NumberField.Idele.ideleBorel NumberField.Idele.borelSpace_ideleBorel

variable (L : Type) [Field L] [NumberField L]

theorem integral4_move_x_inside (ν : Measure (AdeleRing (𝓞 L) L)ˣ) [SFinite ν]
    (X : Set (AdeleRing (𝓞 L) L)) (Ω : Set (AdeleRing (𝓞 L) L)ˣ)
    (F : AdeleRing (𝓞 L) L → (AdeleRing (𝓞 L) L)ˣ → ↥(adelicMaximalCompact L) → (AdeleRing (𝓞 L) L)ˣ → ℂ)
    (hF : Measurable fun p : AdeleRing (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ × ↥(adelicMaximalCompact L) ×
        (AdeleRing (𝓞 L) L)ˣ => F p.1 p.2.1 p.2.2.1 p.2.2.2)
    (hfin : ∫⁻ x in X, ∫⁻ t in Ω, ∫⁻ k, (∫⁻ ζ, ‖F x t k ζ‖ₑ ∂ν) *
        ENNReal.ofReal (NumberField.TateGlobal.ideleNorm L t)⁻¹
        ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L) ∂(adelicAddHaar (𝓞 L) L) ≠ ⊤) :
    ∫ x in X, ∫ t in Ω, ∫ k, (∫ ζ, F x t k ζ ∂ν) * (((NumberField.TateGlobal.ideleNorm L t)⁻¹ : ℝ) : ℂ)
        ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L) ∂(adelicAddHaar (𝓞 L) L) =
      ∫ t in Ω, ∫ k, (∫ ζ, (∫ x in X, F x t k ζ ∂(adelicAddHaar (𝓞 L) L)) ∂ν) *
          (((NumberField.TateGlobal.ideleNorm L t)⁻¹ : ℝ) : ℂ)
        ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L) := by
  haveI : SigmaFinite (NumberField.Idele.idelicHaar L) := sigmaFinite_idelicHaar' L
  haveI := NumberField.AdeleRing.secondCountableTopology L
  haveI : SigmaFinite (adelicAddHaar (𝓞 L) L) := by unfold adelicAddHaar; infer_instance
  set μX : Measure (AdeleRing (𝓞 L) L) := (adelicAddHaar (𝓞 L) L).restrict X with hμX
  set μT : Measure (AdeleRing (𝓞 L) L)ˣ := (NumberField.Idele.idelicHaar L).restrict Ω with hμT
  set μk : Measure ↥(adelicMaximalCompact L) := maximalCompactHaar L with hμk
  set c : (AdeleRing (𝓞 L) L)ˣ → ℂ := fun t => (((NumberField.TateGlobal.ideleNorm L t)⁻¹ : ℝ) : ℂ) with hc
  have hcm : Measurable c :=
    Complex.measurable_ofReal.comp (NumberField.TateGlobal.continuous_ideleNorm L).measurable.inv
  have hce : ∀ t, ‖c t‖ₑ = ENNReal.ofReal (NumberField.TateGlobal.ideleNorm L t)⁻¹ := by
    intro t
    have h0 : 0 ≤ (NumberField.TateGlobal.ideleNorm L t)⁻¹ :=
      inv_nonneg.2 (NumberField.TateGlobal.ideleNorm_pos t).le
    rw [hc, ← ofReal_norm, Complex.norm_real, Real.norm_of_nonneg h0]

  set Φ : AdeleRing (𝓞 L) L × ((AdeleRing (𝓞 L) L)ˣ × (↥(adelicMaximalCompact L) × (AdeleRing (𝓞 L) L)ˣ)) → ℂ :=
    fun p => F p.1 p.2.1 p.2.2.1 p.2.2.2 * c p.2.1 with hΦ
  have hΦm : Measurable Φ := hF.mul (hcm.comp (measurable_fst.comp measurable_snd))

  have hΦi : Integrable Φ (μX.prod (μT.prod (μk.prod ν))) := by
    refine ⟨hΦm.aestronglyMeasurable, ?_⟩
    show ∫⁻ p, ‖Φ p‖ₑ ∂(μX.prod (μT.prod (μk.prod ν))) < ⊤
    rw [lintegral_prod _ hΦm.enorm.aemeasurable]
    have e1 : ∀ x, ∫⁻ q, ‖Φ (x, q)‖ₑ ∂(μT.prod (μk.prod ν)) =
        ∫⁻ t, ∫⁻ k, (∫⁻ ζ, ‖F x t k ζ‖ₑ ∂ν) * ENNReal.ofReal (NumberField.TateGlobal.ideleNorm L t)⁻¹ ∂μk ∂μT := by
      intro x
      have hmx : Measurable fun q : (AdeleRing (𝓞 L) L)ˣ × (↥(adelicMaximalCompact L) × (AdeleRing (𝓞 L) L)ˣ) =>
          ‖Φ (x, q)‖ₑ := (hΦm.comp (measurable_const.prodMk measurable_id)).enorm
      rw [lintegral_prod _ hmx.aemeasurable]
      refine lintegral_congr fun t => ?_
      have hmxt : Measurable fun q : ↥(adelicMaximalCompact L) × (AdeleRing (𝓞 L) L)ˣ => ‖Φ (x, (t, q))‖ₑ :=
        hmx.comp (measurable_const.prodMk measurable_id)
      rw [lintegral_prod _ hmxt.aemeasurable]
      refine lintegral_congr fun k => ?_
      show ∫⁻ ζ, ‖F x t k ζ * c t‖ₑ ∂ν = _
      simp_rw [enorm_mul, hce]
      exact lintegral_mul_const' _ _ ENNReal.ofReal_ne_top
    simp_rw [e1]
    exact lt_top_iff_ne_top.2 hfin

  have lhs1 : ∀ x, (∫ t, ∫ k, (∫ ζ, F x t k ζ ∂ν) * c t ∂μk ∂μT) =
      ∫ t, ∫ k, ∫ ζ, Φ (x, (t, (k, ζ))) ∂ν ∂μk ∂μT := by
    intro x
    refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
    refine integral_congr_ae (Filter.Eventually.of_forall fun k => ?_)
    show (∫ ζ, F x t k ζ ∂ν) * c t = ∫ ζ, F x t k ζ * c t ∂ν
    exact (integral_mul_const (c t) _).symm
  have lhs2 : ∀ᵐ x ∂μX, (∫ t, ∫ k, ∫ ζ, Φ (x, (t, (k, ζ))) ∂ν ∂μk ∂μT) =
      ∫ q, Φ (x, q) ∂(μT.prod (μk.prod ν)) := by
    filter_upwards [hΦi.prod_right_ae] with x hx
    rw [integral_prod _ hx]
    refine integral_congr_ae ?_
    filter_upwards [hx.prod_right_ae] with t ht
    rw [integral_prod _ ht]

  have hI : Integrable (fun q : (AdeleRing (𝓞 L) L)ˣ × (↥(adelicMaximalCompact L) × (AdeleRing (𝓞 L) L)ˣ) =>
      ∫ x, Φ (x, q) ∂μX) (μT.prod (μk.prod ν)) := hΦi.integral_prod_right
  have rhs1 : (∫ q, ∫ x, Φ (x, q) ∂μX ∂(μT.prod (μk.prod ν))) =
      ∫ t, ∫ k, ∫ ζ, ∫ x, Φ (x, (t, (k, ζ))) ∂μX ∂ν ∂μk ∂μT := by
    rw [integral_prod _ hI]
    refine integral_congr_ae ?_
    filter_upwards [hI.prod_right_ae] with t ht
    rw [integral_prod _ ht]
  have rhs2 : ∀ t k, (∫ ζ, ∫ x, Φ (x, (t, (k, ζ))) ∂μX ∂ν) = (∫ ζ, (∫ x, F x t k ζ ∂μX) ∂ν) * c t := by
    intro t k
    rw [← integral_mul_const]
    refine integral_congr_ae (Filter.Eventually.of_forall fun ζ => ?_)
    show ∫ x, F x t k ζ * c t ∂μX = (∫ x, F x t k ζ ∂μX) * c t
    exact integral_mul_const (c t) _

  calc (∫ x in X, ∫ t in Ω, ∫ k, (∫ ζ, F x t k ζ ∂ν) * c t ∂μk ∂(NumberField.Idele.idelicHaar L) ∂(adelicAddHaar (𝓞 L) L))
      = ∫ x, ∫ q, Φ (x, q) ∂(μT.prod (μk.prod ν)) ∂μX := by
        refine integral_congr_ae ?_
        filter_upwards [lhs2] with x hx
        exact (lhs1 x).trans hx
    _ = ∫ p, Φ p ∂(μX.prod (μT.prod (μk.prod ν))) := (integral_prod _ hΦi).symm
    _ = ∫ q, ∫ x, Φ (x, q) ∂μX ∂(μT.prod (μk.prod ν)) := integral_prod_symm _ hΦi
    _ = ∫ t, ∫ k, ∫ ζ, ∫ x, Φ (x, (t, (k, ζ))) ∂μX ∂ν ∂μk ∂μT := rhs1
    _ = ∫ t in Ω, ∫ k, (∫ ζ, (∫ x in X, F x t k ζ ∂(adelicAddHaar (𝓞 L) L)) ∂ν) * c t ∂μk
          ∂(NumberField.Idele.idelicHaar L) := by
        refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
        refine integral_congr_ae (Filter.Eventually.of_forall fun k => ?_)
        exact rhs2 t k

end Fubini4
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

end TorusUnfold
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

namespace TorusUnfold

section Fubini4w

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel
  NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel
  NumberField.Idele.ideleBorel NumberField.Idele.borelSpace_ideleBorel

variable (L : Type) [Field L] [NumberField L]

theorem integral4_move_x_inside' (ν : Measure (AdeleRing (𝓞 L) L)ˣ) [SFinite ν]
    (X : Set (AdeleRing (𝓞 L) L)) (Ω : Set (AdeleRing (𝓞 L) L)ˣ)
    (w : (AdeleRing (𝓞 L) L)ˣ → ℂ) (hw : Measurable w)
    (F : AdeleRing (𝓞 L) L → (AdeleRing (𝓞 L) L)ˣ → ↥(adelicMaximalCompact L) → (AdeleRing (𝓞 L) L)ˣ → ℂ)
    (hF : Measurable fun p : AdeleRing (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ × ↥(adelicMaximalCompact L) ×
        (AdeleRing (𝓞 L) L)ˣ => F p.1 p.2.1 p.2.2.1 p.2.2.2)
    (hfin : ∫⁻ x in X, ∫⁻ t in Ω, ∫⁻ k, (∫⁻ ζ, ‖w ζ‖ₑ * ‖F x t k ζ‖ₑ ∂ν) *
        ENNReal.ofReal (NumberField.TateGlobal.ideleNorm L t)⁻¹
        ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L) ∂(adelicAddHaar (𝓞 L) L) ≠ ⊤) :
    ∫ x in X, ∫ t in Ω, ∫ k, (∫ ζ, w ζ * F x t k ζ ∂ν) * (((NumberField.TateGlobal.ideleNorm L t)⁻¹ : ℝ) : ℂ)
        ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L) ∂(adelicAddHaar (𝓞 L) L) =
      ∫ t in Ω, ∫ k, (∫ ζ, w ζ * (∫ x in X, F x t k ζ ∂(adelicAddHaar (𝓞 L) L)) ∂ν) *
          (((NumberField.TateGlobal.ideleNorm L t)⁻¹ : ℝ) : ℂ)
        ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L) := by
  have h := integral4_move_x_inside L ν X Ω (fun x t k ζ => w ζ * F x t k ζ)
    ((hw.comp measurable_snd.snd.snd).mul hF) (by simp_rw [enorm_mul]; exact hfin)
  simp_rw [integral_const_mul] at h
  exact h

end Fubini4w
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

end TorusUnfold
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

set_option autoImplicit false
set_option linter.unusedSectionVars false

open MeasureTheory NumberField NumberField.AdelicHaar IsDedekindDomain AutomorphicForm
open scoped ENNReal NNReal

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel
  NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel
  NumberField.Idele.ideleBorel NumberField.Idele.borelSpace_ideleBorel

namespace G4B3ConjI

theorem lintegral3_ne_top_of_core (L : Type) [Field L] [NumberField L]
    (ν : Measure (AdeleRing (𝓞 L) L)ˣ) [SFinite ν]
    (X : Set (AdeleRing (𝓞 L) L)) (Ω : Set (AdeleRing (𝓞 L) L)ˣ)
    (Φ : (AdeleRing (𝓞 L) L)ˣ → ℝ≥0∞) (hΦ : Measurable Φ)
    (S : AdeleRing (𝓞 L) L → (AdeleRing (𝓞 L) L)ˣ → ↥(adelicMaximalCompact L) → (AdeleRing (𝓞 L) L)ˣ → ℂ)
    (hS : Measurable fun p : AdeleRing (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ × ↥(adelicMaximalCompact L) ×
      (AdeleRing (𝓞 L) L)ˣ => S p.1 p.2.1 p.2.2.1 p.2.2.2)
    (B : (AdeleRing (𝓞 L) L)ˣ → ↥(adelicMaximalCompact L) → (AdeleRing (𝓞 L) L)ˣ → ℂ)
    (c : ℝ≥0∞) (hc0 : c ≠ 0) (hcT : c ≠ ⊤)
    (hcore : ∀ (t : (AdeleRing (𝓞 L) L)ˣ) (k : ↥(adelicMaximalCompact L)) (ζ : (AdeleRing (𝓞 L) L)ˣ),
      (c.toReal : ℂ) * B t k ζ = ∫ x in X, S x t k ζ ∂(adelicAddHaar (𝓞 L) L))
    (hfin : ∫⁻ x in X, ∫⁻ t in Ω, ∫⁻ k, (∫⁻ ζ, Φ ζ * ‖S x t k ζ‖ₑ ∂ν) *
        ENNReal.ofReal (NumberField.TateGlobal.ideleNorm L t)⁻¹
      ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L) ∂(adelicAddHaar (𝓞 L) L) ≠ ⊤) :
    ∫⁻ t in Ω, ∫⁻ k, ∫⁻ ζ, Φ ζ * ‖B t k ζ‖ₑ * ENNReal.ofReal (NumberField.TateGlobal.ideleNorm L t)⁻¹
      ∂ν ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L) ≠ ⊤ := by
  haveI : SecondCountableTopology (AdeleRing (𝓞 L) L) := NumberField.AdeleRing.secondCountableTopology L
  haveI : SigmaFinite (adelicAddHaar (𝓞 L) L) := by unfold adelicAddHaar; infer_instance
  haveI : SecondCountableTopology (AdeleRing (𝓞 L) L)ˣ := by
    haveI : SecondCountableTopology (AdeleRing (𝓞 L) L)ᵐᵒᵖ := MulOpposite.opHomeomorph.symm.secondCountableTopology
    exact Units.isEmbedding_embedProduct.isInducing.secondCountableTopology
  haveI : SigmaFinite (NumberField.Idele.idelicHaar L) := by
    haveI := NumberField.Idele.isHaarMeasure_idelicHaar L
    infer_instance
  set μ := adelicAddHaar (𝓞 L) L with hμ
  set κ := maximalCompactHaar L with hκ
  set ρ := NumberField.Idele.idelicHaar L with hρ
  set w : (AdeleRing (𝓞 L) L)ˣ → ℝ≥0∞ := fun t => ENNReal.ofReal (NumberField.TateGlobal.ideleNorm L t)⁻¹ with hw
  have hwm : Measurable w :=
    ENNReal.measurable_ofReal.comp (NumberField.TateGlobal.continuous_ideleNorm L).measurable.inv

  have hB : ∀ t k ζ, ‖B t k ζ‖ₑ ≤ c⁻¹ * ∫⁻ x in X, ‖S x t k ζ‖ₑ ∂μ := by
    intro t k ζ
    have h1 : ‖(c.toReal : ℂ) * B t k ζ‖ₑ ≤ ∫⁻ x in X, ‖S x t k ζ‖ₑ ∂μ := by
      rw [hcore]; exact enorm_integral_le_lintegral_enorm _
    have h2 : ‖(c.toReal : ℂ) * B t k ζ‖ₑ = c * ‖B t k ζ‖ₑ := by
      rw [enorm_mul]
      congr 1
      rw [show ((c.toReal : ℝ) : ℂ) = ((c.toReal : ℝ) : ℂ) from rfl, ← ofReal_norm, Complex.norm_real,
        Real.norm_eq_abs, abs_of_nonneg ENNReal.toReal_nonneg, ENNReal.ofReal_toReal hcT]
    calc ‖B t k ζ‖ₑ = c⁻¹ * (c * ‖B t k ζ‖ₑ) := by rw [← mul_assoc, ENNReal.inv_mul_cancel hc0 hcT, one_mul]
      _ ≤ c⁻¹ * ∫⁻ x in X, ‖S x t k ζ‖ₑ ∂μ := mul_le_mul_right (h2 ▸ h1) _

  set H : AdeleRing (𝓞 L) L → (AdeleRing (𝓞 L) L)ˣ → ↥(adelicMaximalCompact L) → (AdeleRing (𝓞 L) L)ˣ → ℝ≥0∞ :=
    fun x t k ζ => Φ ζ * ‖S x t k ζ‖ₑ * w t with hH
  have hHm : Measurable fun p : AdeleRing (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ × ↥(adelicMaximalCompact L) ×
      (AdeleRing (𝓞 L) L)ˣ => H p.1 p.2.1 p.2.2.1 p.2.2.2 := by
    simp only [hH]
    exact ((hΦ.comp (measurable_snd.comp (measurable_snd.comp measurable_snd))).mul hS.enorm).mul
      (hwm.comp (measurable_fst.comp measurable_snd))
  have hw_ne : ∀ t, w t ≠ ⊤ := fun t => ENNReal.ofReal_ne_top
  have hcinv : c⁻¹ ≠ ⊤ := ENNReal.inv_ne_top.mpr hc0

  have m1 : ∀ (t : (AdeleRing (𝓞 L) L)ˣ) (k : ↥(adelicMaximalCompact L)),
      Measurable fun q : (AdeleRing (𝓞 L) L)ˣ × AdeleRing (𝓞 L) L => H q.2 t k q.1 := fun t k =>
    hHm.comp (measurable_snd.prodMk (measurable_const.prodMk (measurable_const.prodMk measurable_fst)))
  have m2 : ∀ (t : (AdeleRing (𝓞 L) L)ˣ),
      Measurable fun q : ↥(adelicMaximalCompact L) × AdeleRing (𝓞 L) L => ∫⁻ ζ, H q.2 t q.1 ζ ∂ν := by
    intro t
    have h : Measurable fun p : (↥(adelicMaximalCompact L) × AdeleRing (𝓞 L) L) × (AdeleRing (𝓞 L) L)ˣ =>
        H p.1.2 t p.1.1 p.2 :=
      hHm.comp ((measurable_snd.comp measurable_fst).prodMk (measurable_const.prodMk
        ((measurable_fst.comp measurable_fst).prodMk measurable_snd)))
    exact h.lintegral_prod_right'
  have m3 : Measurable fun q : (AdeleRing (𝓞 L) L)ˣ × AdeleRing (𝓞 L) L => ∫⁻ k, ∫⁻ ζ, H q.2 q.1 k ζ ∂ν ∂κ := by
    have h : Measurable fun p : (((AdeleRing (𝓞 L) L)ˣ × AdeleRing (𝓞 L) L) × ↥(adelicMaximalCompact L)) ×
        (AdeleRing (𝓞 L) L)ˣ => H p.1.1.2 p.1.1.1 p.1.2 p.2 :=
      hHm.comp (((measurable_snd.comp measurable_fst).comp measurable_fst).prodMk
        (((measurable_fst.comp measurable_fst).comp measurable_fst).prodMk
          ((measurable_snd.comp measurable_fst).prodMk measurable_snd)))
    exact (h.lintegral_prod_right').lintegral_prod_right'
  have mx : ∀ t k ζ, Measurable fun x : AdeleRing (𝓞 L) L => ‖S x t k ζ‖ₑ := fun t k ζ =>
    (hS.comp (measurable_id.prodMk (measurable_const.prodMk (measurable_const.prodMk measurable_const)))).enorm

  have hle : (∫⁻ t in Ω, ∫⁻ k, ∫⁻ ζ, Φ ζ * ‖B t k ζ‖ₑ * w t ∂ν ∂κ ∂ρ) ≤
      ∫⁻ t in Ω, ∫⁻ k, ∫⁻ ζ, c⁻¹ * ∫⁻ x in X, H x t k ζ ∂μ ∂ν ∂κ ∂ρ := by
    refine lintegral_mono fun t => lintegral_mono fun k => lintegral_mono fun ζ => ?_
    have hI : (∫⁻ x in X, H x t k ζ ∂μ) = Φ ζ * (∫⁻ x in X, ‖S x t k ζ‖ₑ ∂μ) * w t := by
      simp only [hH]
      rw [lintegral_mul_const _ ((mx t k ζ).const_mul _), lintegral_const_mul _ (mx t k ζ)]
    rw [hI, show c⁻¹ * (Φ ζ * (∫⁻ x in X, ‖S x t k ζ‖ₑ ∂μ) * w t) =
      Φ ζ * (c⁻¹ * ∫⁻ x in X, ‖S x t k ζ‖ₑ ∂μ) * w t by ring]
    exact mul_le_mul_left (mul_le_mul_right (hB t k ζ) _) _

  have hswap : (∫⁻ t in Ω, ∫⁻ k, ∫⁻ ζ, ∫⁻ x in X, H x t k ζ ∂μ ∂ν ∂κ ∂ρ) =
      ∫⁻ x in X, ∫⁻ t in Ω, ∫⁻ k, ∫⁻ ζ, H x t k ζ ∂ν ∂κ ∂ρ ∂μ := by
    have s1 : ∀ t k, (∫⁻ ζ, ∫⁻ x in X, H x t k ζ ∂μ ∂ν) = ∫⁻ x in X, ∫⁻ ζ, H x t k ζ ∂ν ∂μ := fun t k =>
      lintegral_lintegral_swap ((m1 t k).aemeasurable)
    simp_rw [s1]
    have s2 : ∀ t, (∫⁻ k, ∫⁻ x in X, ∫⁻ ζ, H x t k ζ ∂ν ∂μ ∂κ) = ∫⁻ x in X, ∫⁻ k, ∫⁻ ζ, H x t k ζ ∂ν ∂κ ∂μ :=
      fun t => lintegral_lintegral_swap ((m2 t).aemeasurable)
    simp_rw [s2]
    exact lintegral_lintegral_swap (m3.aemeasurable)
  have hfin' : (∫⁻ x in X, ∫⁻ t in Ω, ∫⁻ k, ∫⁻ ζ, H x t k ζ ∂ν ∂κ ∂ρ ∂μ) ≠ ⊤ := by
    have heq : (∫⁻ x in X, ∫⁻ t in Ω, ∫⁻ k, ∫⁻ ζ, H x t k ζ ∂ν ∂κ ∂ρ ∂μ) =
        ∫⁻ x in X, ∫⁻ t in Ω, ∫⁻ k, (∫⁻ ζ, Φ ζ * ‖S x t k ζ‖ₑ ∂ν) * w t ∂κ ∂ρ ∂μ := by
      refine lintegral_congr fun x => lintegral_congr fun t => lintegral_congr fun k => ?_
      simp only [hH]
      rw [lintegral_mul_const' _ _ (hw_ne t)]
    rw [heq]; exact hfin
  refine ne_top_of_le_ne_top ?_ hle
  rw [lintegral_congr fun t => lintegral_congr fun k => lintegral_const_mul' c⁻¹ _ hcinv,
    lintegral_congr fun t => lintegral_const_mul' c⁻¹ _ hcinv, lintegral_const_mul' c⁻¹ _ hcinv, hswap]
  exact ENNReal.mul_ne_top hcinv hfin'

end G4B3ConjI
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open IsDedekindDomain
open AutomorphicForm AutomorphicForm.AdelicTracePushforward
open scoped TensorProduct Pointwise ENNReal

attribute [local instance] NumberField.AdelicHaar.glBorel

namespace XMerge

theorem integrableOn_and_setIntegral_unitFibre_sub_eq
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]
    (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (φ : AdelicGL2 (𝓞 L) L → ℂ) (hφc : Continuous φ) (hφs : HasCompactSupport φ) (R : ℝ)
    (X : Set (AdeleRing (𝓞 L) L))
    (hX : @IsAddFundamentalDomain (AdeleRing.principalSubgroup (𝓞 L) L) _ _ _
      (NumberField.AdelicHaar.adeleBorel (𝓞 L) L) X (adelicAddHaar (𝓞 L) L))
    [MeasurableSpace (AdeleRing (𝓞 K) K)]
    [BorelSpace (AdeleRing (𝓞 K) K)]
    (μK : Measure (AdeleRing (𝓞 K) K))
    [μK.IsAddHaarMeasure]
    (hμK1 : μK (NumberField.AdelicBox.adelicBox K) = 1)
    (c : ℝ≥0∞)
    (hc0 : c ≠ 0)
    (hcT : c ≠ ⊤)
    (hc : ∀ G : AdeleRing (𝓞 L) L → ℝ≥0∞, @Measurable _ _ (NumberField.AdelicHaar.adeleBorel (𝓞 L) L) _ G →
      ∫⁻ x, G x ∂(adelicAddHaar (𝓞 L) L) =
        c * ∫⁻ r, ∫⁻ w, G (traceFibre K L r w)
          ∂(@Measure.pi (Fin (Module.finrank K (LinearMap.ker (Algebra.trace K L)))) (fun _ => AdeleRing (𝓞 K) K) _
            (fun _ => NumberField.AdelicHaar.adeleBorel (𝓞 K) K) (fun _ => adelicAddHaar (𝓞 K) K)) ∂μK)
    (t ζ : (AdeleRing (𝓞 L) L)ˣ) (k : ↥(adelicMaximalCompact L)) :
    IntegrableOn (fun x : AdeleRing (𝓞 L) L =>
        (∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                  φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) -
        Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))
      X (adelicAddHaar (𝓞 L) L) ∧
    (∫ x in X,
        ((∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                  φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) -
        Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L)))) ∂(adelicAddHaar (𝓞 L) L)) =
      (c.toReal : ℂ) *
        ((∑ᶠ η : Kˣ, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) (algebraMap K (AdeleRing (𝓞 K) K) (η : K))) -
          (if Real.exp R < NumberField.AdelicHeight.adelicHeight L (diagOne t : AdelicGL2 (𝓞 L) L) then
            ∫ r, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) r ∂μK else 0)) := by
  obtain ⟨hIK, hK⟩ :=
    AutomorphicForm.TwistedBruhat.integrableOn_and_setIntegral_finsum_trace_ne_zero_unipotentMerge_eq_mul_finsum_tracePushforward
      K L D σ hgen φ hφc hφs X hX μK hμK1 c hc0 hcT hc t ζ k
  obtain ⟨hIT, hT⟩ :=
    AutomorphicForm.TwistedBruhat.integrableOn_and_setIntegral_indicator_constantTerm_unitFibre_eq_mul_ite_integral_tracePushforward
      K L D σ φ hφc hφs R X hX μK hμK1 c hc0 hcT hc t ζ k
  have hX1 : ∀ x : AdeleRing (𝓞 L) L,
      (∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                    (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                    (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ
                        (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) =
      ∑ᶠ b ∈ {b : L | Algebra.trace K L b ≠ 0},
        φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
          unipotentGL2 ((algebraMap L (AdeleRing (𝓞 L) L) b + actSubId K L D σ x) *
            ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
          diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
          centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
          AutomorphicForm.sigmaAdelicAct K L D σ k) := fun x =>
    (AutomorphicForm.TwistedBruhat.finsum_unitFibre_iwasawa_eq_finsum_trace_ne_zero_and_finsum_unitFibre_unipotent_eq_finsum
      K L D σ hgen φ x 0 t ζ (k : AdelicGL2 (𝓞 L) L)).1
  have hIK' : IntegrableOn (fun x : AdeleRing (𝓞 L) L => (∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                    (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                    (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ
                        (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L)))))) X (adelicAddHaar (𝓞 L) L) := by
    simp_rw [hX1]; exact hIK
  refine ⟨hIK'.sub hIT, ?_⟩
  rw [integral_sub hIK' hIT, hT, mul_sub]
  congr 1
  simp_rw [hX1]
  exact hK

end XMerge
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open IsDedekindDomain AutomorphicForm AutomorphicForm.AdelicTracePushforward AutomorphicForm.TwistedBruhat
open scoped TensorProduct Pointwise ENNReal NNReal

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel
  NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel
  NumberField.Idele.ideleBorel NumberField.Idele.borelSpace_ideleBorel

noncomputable section

namespace XMergeAssembly

def one₁ (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L] :
    R1FibreUnfold.N1 K L := ⟨1, by rw [Units.val_one, map_one]⟩

theorem xmerge_main
    (K L : Type)
    [Field K]
    [NumberField K]
    [Field L]
    [NumberField L]
    [Algebra K L]
    [IsGalois K L]
    [MeasurableSpace (AdeleRing (𝓞 L) L)ˣ]
    [BorelSpace (AdeleRing (𝓞 L) L)ˣ]
    (νZL : Measure (AdeleRing (𝓞 L) L)ˣ)
    [νZL.IsHaarMeasure]
    (ΩL : Set (AdeleRing (𝓞 L) L)ˣ)
    (hΩL : IsFundamentalDomain
      (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)).range ΩL νZL)
    (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L)
    (σ : L ≃ₐ[K] L)
    (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (ξL : (⊤ : Subgroup (AdeleRing (𝓞 L) L)ˣ) →* ℂˣ)
    (hξc : Continuous fun z : (AdeleRing (𝓞 L) L)ˣ => ((ξL ⟨z, Subgroup.mem_top z⟩ : ℂˣ) : ℂ))
    (hξt : ∀ z : (AdeleRing (𝓞 L) L)ˣ,
      z ∈ (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)).range →
        ξL ⟨z, Subgroup.mem_top z⟩ = 1)
    (φ : AdelicGL2 (𝓞 L) L → ℂ)
    (hφc : Continuous φ)
    (hφs : HasCompactSupport φ)
    (R : ℝ)
    (X : Set (AdeleRing (𝓞 L) L))
    (Ω₂K : Set (AdeleRing (𝓞 L) L)ˣ)
    (hX : @IsAddFundamentalDomain (AdeleRing.principalSubgroup (𝓞 L) L) _ _ _
      (NumberField.AdelicHaar.adeleBorel (𝓞 L) L) X (adelicAddHaar (𝓞 L) L))
    (hΩ₂Km : @MeasurableSet _ (NumberField.Idele.ideleBorel L) Ω₂K)
    (hΩ₂K : @IsFundamentalDomain
      ((AutomorphicForm.TransversalMeasure.idelesBaseChange K L).comp
        (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K))).range _ _ _
      (NumberField.Idele.ideleBorel L) Ω₂K (NumberField.Idele.idelicHaar L))
    [MeasurableSpace (AdeleRing (𝓞 K) K)]
    [BorelSpace (AdeleRing (𝓞 K) K)]
    (μK : Measure (AdeleRing (𝓞 K) K))
    [μK.IsAddHaarMeasure]
    (hμK1 : μK (NumberField.AdelicBox.adelicBox K) = 1)
    (c : ℝ≥0∞)
    (hc0 : c ≠ 0)
    (hcT : c ≠ ⊤)
    (hc : ∀ G : AdeleRing (𝓞 L) L → ℝ≥0∞, @Measurable _ _ (NumberField.AdelicHaar.adeleBorel (𝓞 L) L) _ G →
      ∫⁻ x, G x ∂(adelicAddHaar (𝓞 L) L) =
        c * ∫⁻ r, ∫⁻ w, G (traceFibre K L r w)
          ∂(@Measure.pi (Fin (Module.finrank K (LinearMap.ker (Algebra.trace K L)))) (fun _ => AdeleRing (𝓞 K) K) _
            (fun _ => NumberField.AdelicHaar.adeleBorel (𝓞 K) K) (fun _ => adelicAddHaar (𝓞 K) K)) ∂μK)
    (hfin : ∫⁻ x in X, ∫⁻ t in Ω₂K, ∫⁻ k,
            (∫⁻ ζ, ‖((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ)‖ₑ *
              ‖(∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                  φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) -
                Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L)))‖ₑ ∂νZL) *
              ENNReal.ofReal (NumberField.TateGlobal.ideleNorm L t)⁻¹
          ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L)
        ∂(adelicAddHaar (𝓞 L) L) ≠ ⊤)  :
   (∫⁻ t in Ω₂K, ∫⁻ k, ∫⁻ ζ, ‖((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ)‖ₑ * ‖((∑ᶠ η : Kˣ, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) (algebraMap K (AdeleRing (𝓞 K) K) (η : K))) -
                (if Real.exp R < NumberField.AdelicHeight.adelicHeight L (diagOne t : AdelicGL2 (𝓞 L) L) then
                  ∫ r, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) r ∂μK else 0))‖ₑ *
          ENNReal.ofReal (NumberField.TateGlobal.ideleNorm L t)⁻¹
        ∂νZL ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L) ≠ ⊤) ∧
    (∫ x in X, ∫ t in Ω₂K, ∫ k,
            (∫ ζ, ((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ) *
              ((∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                  φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) -
                Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L)))) ∂νZL) *
              (((NumberField.TateGlobal.ideleNorm L t)⁻¹ : ℝ) : ℂ)
          ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L)
        ∂(adelicAddHaar (𝓞 L) L) =
      (c.toReal : ℂ) * ∫ t in Ω₂K, ∫ k, (∫ ζ, ((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ) * ((∑ᶠ η : Kˣ, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) (algebraMap K (AdeleRing (𝓞 K) K) (η : K))) -
                (if Real.exp R < NumberField.AdelicHeight.adelicHeight L (diagOne t : AdelicGL2 (𝓞 L) L) then
                  ∫ r, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) r ∂μK else 0)) ∂νZL) *
          (((NumberField.TateGlobal.ideleNorm L t)⁻¹ : ℝ) : ℂ)
        ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L)) := by
  have hm : ‹MeasurableSpace (AdeleRing (𝓞 L) L)ˣ› = NumberField.Idele.ideleBorel L := BorelSpace.measurable_eq
  subst hm
  have hloc : AdelicKernelLocalFiniteness L := AutomorphicForm.adelicKernelLocalFiniteness L
  haveI := TorusUnfold.secondCountableTopology_idele' L
  haveI := NumberField.AdeleRing.secondCountableTopology L
  haveI := NumberField.AdeleRing.secondCountableTopology_generalLinearGroup_finTwo L

  have core := fun (t ζ : (AdeleRing (𝓞 L) L)ˣ) (k : ↥(adelicMaximalCompact L)) =>
    XMerge.integrableOn_and_setIntegral_unitFibre_sub_eq K L D σ hgen φ hφc hφs R X hX μK hμK1 c hc0 hcT hc t ζ k

  have hw : Measurable fun p : AdeleRing (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ × ↥(adelicMaximalCompact L) ×
      (AdeleRing (𝓞 L) L)ˣ =>
      ((unipotentGL2 p.1 * diagOne p.2.1 * (p.2.2.1 : AdelicGL2 (𝓞 L) L)), p.2.2.2) :=
    ((TorusUnfold.continuous_word L).measurable.comp
      (measurable_fst.prodMk ((measurable_snd.fst).prodMk measurable_snd.snd.fst))).prodMk
      measurable_snd.snd.snd
  have h1 : Measurable (fun q : AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ =>
      R1FibreUnfold.fibreTerm K L D σ hgen φ R q.1 q.2 1 (one₁ K L)) :=
    R1FibreUnfold.measurable_fibreTerm K L D σ hgen hloc φ hφc hφs R 1 (one₁ K L)
  have hS0 : Measurable ((fun q : AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ =>
      R1FibreUnfold.fibreTerm K L D σ hgen φ R q.1 q.2 1 (one₁ K L)) ∘
      (fun p : AdeleRing (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ × ↥(adelicMaximalCompact L) × (AdeleRing (𝓞 L) L)ˣ =>
        ((unipotentGL2 p.1 * diagOne p.2.1 * (p.2.2.1 : AdelicGL2 (𝓞 L) L)), p.2.2.2))) := h1.comp hw
  have hSe : (fun p : AdeleRing (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ × ↥(adelicMaximalCompact L) ×
      (AdeleRing (𝓞 L) L)ˣ => (fun x t k ζ => (∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                  φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) -
                Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L)))) p.1 p.2.1 p.2.2.1 p.2.2.2) =
      ((fun q : AdelicGL2 (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ =>
        R1FibreUnfold.fibreTerm K L D σ hgen φ R q.1 q.2 1 (one₁ K L)) ∘
      (fun p : AdeleRing (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ × ↥(adelicMaximalCompact L) × (AdeleRing (𝓞 L) L)ˣ =>
        ((unipotentGL2 p.1 * diagOne p.2.1 * (p.2.2.1 : AdelicGL2 (𝓞 L) L)), p.2.2.2))) := by
    funext p
    simp only [Function.comp_apply]
    rw [G4B1.fibreTerm_one_eq]
    rfl
  have hS : Measurable fun p : AdeleRing (𝓞 L) L × (AdeleRing (𝓞 L) L)ˣ × ↥(adelicMaximalCompact L) ×
      (AdeleRing (𝓞 L) L)ˣ => (fun x t k ζ => (∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                  φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) -
                Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L)))) p.1 p.2.1 p.2.2.1 p.2.2.2 := by
    rw [hSe]; exact hS0
  refine ⟨?_, ?_⟩
  ·
    exact G4B3ConjI.lintegral3_ne_top_of_core L νZL X Ω₂K
      (fun ζ => ‖((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ)‖ₑ) hξc.measurable.enorm
      (fun x t k ζ => (∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                  φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) -
                Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))
      hS
      (fun t k ζ => (∑ᶠ η : Kˣ, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) (algebraMap K (AdeleRing (𝓞 K) K) (η : K))) -
                (if Real.exp R < NumberField.AdelicHeight.adelicHeight L (diagOne t : AdelicGL2 (𝓞 L) L) then
                  ∫ r, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) r ∂μK else 0))
      c hc0 hcT (fun t k ζ => (core t ζ k).2.symm) hfin
  ·
    refine Eq.trans (TorusUnfold.integral4_move_x_inside' L νZL X Ω₂K (fun ζ => ((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ)) hξc.measurable
      (fun x t k ζ => (∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                  φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) -
                Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L)))) hS hfin) ?_
    beta_reduce

    have inner : ∀ (t : (AdeleRing (𝓞 L) L)ˣ) (k : ↥(adelicMaximalCompact L)),
        (∫ ζ, ((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ) * (∫ x in X, (∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                  φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) -
                Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))) ∂(adelicAddHaar (𝓞 L) L)) ∂νZL) =
          (c.toReal : ℂ) * ∫ ζ, ((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ) * ((∑ᶠ η : Kˣ, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) (algebraMap K (AdeleRing (𝓞 K) K) (η : K))) -
                (if Real.exp R < NumberField.AdelicHeight.adelicHeight L (diagOne t : AdelicGL2 (𝓞 L) L) then
                  ∫ r, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) r ∂μK else 0)) ∂νZL := by
      intro t k
      rw [← integral_const_mul]
      refine integral_congr_ae (Filter.Eventually.of_forall fun ζ => ?_)
      beta_reduce
      rw [(core t ζ k).2]
      ring
    have step : ∀ (t : (AdeleRing (𝓞 L) L)ˣ),
        (∫ k, (∫ ζ, ((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ) * (∫ x in X, (∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                  φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) -
                Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))) ∂(adelicAddHaar (𝓞 L) L)) ∂νZL) *
            (((NumberField.TateGlobal.ideleNorm L t)⁻¹ : ℝ) : ℂ) ∂(maximalCompactHaar L)) =
          (c.toReal : ℂ) * ∫ k, (∫ ζ, ((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ) * ((∑ᶠ η : Kˣ, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) (algebraMap K (AdeleRing (𝓞 K) K) (η : K))) -
                (if Real.exp R < NumberField.AdelicHeight.adelicHeight L (diagOne t : AdelicGL2 (𝓞 L) L) then
                  ∫ r, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) r ∂μK else 0)) ∂νZL) *
            (((NumberField.TateGlobal.ideleNorm L t)⁻¹ : ℝ) : ℂ) ∂(maximalCompactHaar L) := by
      intro t
      rw [← integral_const_mul]
      refine integral_congr_ae (Filter.Eventually.of_forall fun k => ?_)
      beta_reduce
      rw [inner t k, mul_assoc]
    rw [← integral_const_mul]
    exact integral_congr_ae (Filter.Eventually.of_forall fun t => step t)

end XMergeAssembly
p2m_reactivate "P2MW.S_AutomorphicForm_TwistedBruhat_lintegral_ne_top_and_integral_iwasawa_unitFibre_eq_mul_integral_finsum_tracePushforward_sub.R1FibreUnfold"

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar IsDedekindDomain AutomorphicForm AutomorphicForm.AdelicTracePushforward AutomorphicForm.TwistedBruhat in

open scoped TensorProduct Pointwise ENNReal NNReal in
theorem solution
    (K L : Type)
    [Field K]
    [NumberField K]
    [Field L]
    [NumberField L]
    [Algebra K L]
    [IsGalois K L]
    [MeasurableSpace (AdeleRing (𝓞 L) L)ˣ]
    [BorelSpace (AdeleRing (𝓞 L) L)ˣ]
    (νZL : Measure (AdeleRing (𝓞 L) L)ˣ)
    [νZL.IsHaarMeasure]
    (ΩL : Set (AdeleRing (𝓞 L) L)ˣ)
    (hΩL : IsFundamentalDomain
      (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)).range ΩL νZL)
    (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L)
    (σ : L ≃ₐ[K] L)
    (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (ξL : (⊤ : Subgroup (AdeleRing (𝓞 L) L)ˣ) →* ℂˣ)
    (hξc : Continuous fun z : (AdeleRing (𝓞 L) L)ˣ => ((ξL ⟨z, Subgroup.mem_top z⟩ : ℂˣ) : ℂ))
    (hξt : ∀ z : (AdeleRing (𝓞 L) L)ˣ,
      z ∈ (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)).range →
        ξL ⟨z, Subgroup.mem_top z⟩ = 1)
    (φ : AdelicGL2 (𝓞 L) L → ℂ)
    (hφc : Continuous φ)
    (hφs : HasCompactSupport φ)
    (R : ℝ)
    (X : Set (AdeleRing (𝓞 L) L))
    (Ω₂K : Set (AdeleRing (𝓞 L) L)ˣ)
    (hX : @IsAddFundamentalDomain (AdeleRing.principalSubgroup (𝓞 L) L) _ _ _
      (NumberField.AdelicHaar.adeleBorel (𝓞 L) L) X (adelicAddHaar (𝓞 L) L))
    (hΩ₂Km : @MeasurableSet _ (NumberField.Idele.ideleBorel L) Ω₂K)
    (hΩ₂K : @IsFundamentalDomain
      ((AutomorphicForm.TransversalMeasure.idelesBaseChange K L).comp
        (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K))).range _ _ _
      (NumberField.Idele.ideleBorel L) Ω₂K (NumberField.Idele.idelicHaar L))
    [MeasurableSpace (AdeleRing (𝓞 K) K)]
    [BorelSpace (AdeleRing (𝓞 K) K)]
    (μK : Measure (AdeleRing (𝓞 K) K))
    [μK.IsAddHaarMeasure]
    (hμK1 : μK (NumberField.AdelicBox.adelicBox K) = 1)
    (c : ℝ≥0∞)
    (hc0 : c ≠ 0)
    (hcT : c ≠ ⊤)
    (hc : ∀ G : AdeleRing (𝓞 L) L → ℝ≥0∞, @Measurable _ _ (NumberField.AdelicHaar.adeleBorel (𝓞 L) L) _ G →
      ∫⁻ x, G x ∂(adelicAddHaar (𝓞 L) L) =
        c * ∫⁻ r, ∫⁻ w, G (traceFibre K L r w)
          ∂(@Measure.pi (Fin (Module.finrank K (LinearMap.ker (Algebra.trace K L)))) (fun _ => AdeleRing (𝓞 K) K) _
            (fun _ => NumberField.AdelicHaar.adeleBorel (𝓞 K) K) (fun _ => adelicAddHaar (𝓞 K) K)) ∂μK)
    (hfin : ∫⁻ x in X, ∫⁻ t in Ω₂K, ∫⁻ k,
            (∫⁻ ζ, ‖((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ)‖ₑ *
              ‖(∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                  φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) -
                Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L)))‖ₑ ∂νZL) *
              ENNReal.ofReal (NumberField.TateGlobal.ideleNorm L t)⁻¹
          ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L)
        ∂(adelicAddHaar (𝓞 L) L) ≠ ⊤)  :
   (∫⁻ t in Ω₂K, ∫⁻ k, ∫⁻ ζ, ‖((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ)‖ₑ * ‖((∑ᶠ η : Kˣ, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) (algebraMap K (AdeleRing (𝓞 K) K) (η : K))) -
                (if Real.exp R < NumberField.AdelicHeight.adelicHeight L (diagOne t : AdelicGL2 (𝓞 L) L) then
                  ∫ r, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) r ∂μK else 0))‖ₑ *
          ENNReal.ofReal (NumberField.TateGlobal.ideleNorm L t)⁻¹
        ∂νZL ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L) ≠ ⊤) ∧
    (∫ x in X, ∫ t in Ω₂K, ∫ k,
            (∫ ζ, ((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ) *
              ((∑ᶠ δ ∈ {δ : GL (Fin 2) L | δ ∈ TwistedBruhat.normUnipotentSet K L σ hgen ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                  (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                  φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                    AutomorphicForm.sigmaAdelicAct K L D σ
                      (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))))) -
                Set.indicator (AutomorphicForm.highSet (NumberField.AdelicHeight.adelicHeight L) (Real.exp R))
                (@AutomorphicForm.constantTerm _
                  (adeleBorel (𝓞 L) L) _ _
                  (@ProbabilityTheory.cond _ (adeleBorel (𝓞 L) L) (adelicAddHaar (𝓞 L) L) (adelicBox L))
                  (fun t => AutomorphicForm.unipotentGL2 t)
                  (fun y => ∑ᶠ δ ∈ {δ : GL (Fin 2) L |
                      (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 = 1 ∧
                      (δ : Matrix (Fin 2) (Fin 2) L) 0 0 = 1},
                    φ ((unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ *
                      AutomorphicForm.sigmaAdelicAct K L D σ y)))
                  (AutomorphicForm.centralScalar (𝓞 L) L ζ * (unipotentGL2 x * diagOne t * (k : AdelicGL2 (𝓞 L) L)))) ∂νZL) *
              (((NumberField.TateGlobal.ideleNorm L t)⁻¹ : ℝ) : ℂ)
          ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L)
        ∂(adelicAddHaar (𝓞 L) L) =
      (c.toReal : ℂ) * ∫ t in Ω₂K, ∫ k, (∫ ζ, ((ξL ⟨ζ, Subgroup.mem_top ζ⟩ : ℂˣ) : ℂ) * ((∑ᶠ η : Kˣ, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) (algebraMap K (AdeleRing (𝓞 K) K) (η : K))) -
                (if Real.exp R < NumberField.AdelicHeight.adelicHeight L (diagOne t : AdelicGL2 (𝓞 L) L) then
                  ∫ r, tracePushforward K L (fun w : AdeleRing (𝓞 L) L =>
                  φ ((k : AdelicGL2 (𝓞 L) L)⁻¹ *
                    unipotentGL2 (w * ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)) *
                    diagOne (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ t * t⁻¹) *
                    centralScalar (𝓞 L) L (M4aHerbrand.IdeleGaloisDescent.unitsAct D σ ζ) *
                    AutomorphicForm.sigmaAdelicAct K L D σ (k : AdelicGL2 (𝓞 L) L))) r ∂μK else 0)) ∂νZL) *
          (((NumberField.TateGlobal.ideleNorm L t)⁻¹ : ℝ) : ℂ)
        ∂(maximalCompactHaar L) ∂(NumberField.Idele.idelicHaar L)) :=
  XMergeAssembly.xmerge_main K L νZL ΩL hΩL D σ hgen ξL hξc hξt φ hφc hφs R X Ω₂K hX hΩ₂Km hΩ₂K μK hμK1 c hc0 hcT hc hfin
