module
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_NumberField_IdeleProductMeasure
public import Definitions.Def_AutomorphicForm_TransversalMeasure
public import Definitions.Def_AutomorphicForm_UnitFactorizableOfType
public import Definitions.Def_AutomorphicForm_FormalBaseChange
public import Definitions.Def_NumberField_PrincipalLevel
public import Definitions.Def_LanglandsTunnell_ConverseData
public import Definitions.Def_LocalLanglands_HeckeCosetLocal
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_M4aHerbrand_AdeleTopologyFacts
public import Definitions.Def_TwistedNormClasses
public import Definitions.Def_AutomorphicForm_GL2ConjugacyCells
public import Definitions.Def_AutomorphicForm_TruncationOperator
public import Definitions.Def_AutomorphicForm_TwistedAdelicKernel
public import Definitions.Def_NumberField_AdelicHeight
public import Theorems.Thm_AutomorphicForm_adelicKernelLocalFiniteness
public import Theorems.Thm_AutomorphicForm_continuous_and_hasCompactSupport_of_isFactorizableTestFn
public import Theorems.Thm_AutomorphicForm_ideleNorm_det_globalPoints
public import Theorems.Thm_AutomorphicForm_ideleNorm_det_sigmaAdelicAct
public import P2M.Sol.S_NumberField_AdeleRing_secondCountableTopology
public import Theorems.Thm_NumberField_AdelicHeight_adelicHeight_unipotentGL2_mul_and_centralScalar_mul
public import Theorems.Thm_NumberField_TateGlobal_continuous_ideleNorm
public import Theorems.Thm_NumberField_TateGlobal_exists_continuous_monoidHom_ideleNorm_apply_eq
public import Theorems.Thm_NumberField_TateGlobal_exists_isCompact_subset_normOneIdeles_forall_mem_exists_eq_map_algebraMap_mul
public import Theorems.Thm_NumberField_TateGlobal_exists_isFundamentalDomain_principalIdeles_forall_exists_integrableOn_min_ideleNorm_pow
public import Theorems.Thm_M4aHerbrand_valuation_norm_adicCompletion_eq_pow_inertiaDeg
public import Theorems.Thm_NumberField_TateGlobal_ideleNorm_uniformizerIdele
public import Theorems.Thm_NumberField_TateGlobal_ideleNorm_eq_one_of_fst_eq_one_of_finitePartUnits_mem_unitIdeles
public import Theorems.Thm_NumberField_TateGlobal_ideleNorm_eq_prod_norm_infinitePlace_pow_mult_of_snd_eq_one
public import Theorems.Thm_NumberField_InfiniteAdeleRing_exists_continuousMulEquiv_units_pi_forall_apply_eq_archFibre
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele
attribute [-instance] instCountableOfNumberField_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions
attribute [-simp] ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply

set_option autoImplicit false
set_option Elab.async false
set_option Elab.async true

open MeasureTheory NumberField IsDedekindDomain
open AutomorphicForm.TransversalMeasure
open scoped TensorProduct
open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open IsDedekindDomain
open scoped TensorProduct Pointwise ComplexConjugate
open scoped ENNReal
open AutomorphicForm AutomorphicForm.TransversalMeasure

attribute [local instance] NumberField.AdelicHaar.glBorel
attribute [local instance] NumberField.Idele.ideleBorel NumberField.Idele.borelSpace_ideleBorel
attribute [local instance] TransversalMeasure.semiLocalUnitsBorel TransversalMeasure.archUnitsBorel
attribute [local instance] semiLocalUnitsBorel archUnitsBorel

namespace TransversalMeasure

@[reducible] private noncomputable def unitsBorelK (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K)) :
    MeasurableSpace (v.adicCompletion K)ˣ :=
  borel _

@[reducible] private noncomputable def archUnitsBorelK (K : Type) [Field K] [NumberField K] (v : InfinitePlace K) :
    MeasurableSpace (v.Completion)ˣ :=
  borel _

end TransversalMeasure

attribute [local instance] TransversalMeasure.unitsBorelK TransversalMeasure.archUnitsBorelK

namespace TransversalMeasure

open scoped TensorProduct.RightActions in

theorem continuousMul_semiLocal (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) : ContinuousMul (L ⊗[K] v.adicCompletion K) :=
  Topology.IsInducing.continuousMul (HeightOneSpectrum.adicCompletion.baseChangeContinuousAlgEquiv K L (𝓞 L) v)
    (AutomorphicForm.semiLocalHomeomorph K L v).isInducing

open scoped TensorProduct.RightActions in

theorem t2Space_semiLocal (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) : T2Space (L ⊗[K] v.adicCompletion K) :=
  (AutomorphicForm.semiLocalHomeomorph K L v).isEmbedding.t2Space

open scoped TensorProduct.RightActions in

theorem isCompact_semiLocalIntegers (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) :
    IsCompact (AutomorphicForm.semiLocalIntegers K L v) := by
  rw [AutomorphicForm.semiLocalIntegers_eq_preimage]
  exact (AutomorphicForm.semiLocalHomeomorph K L v).isCompact_preimage.2 (AutomorphicForm.isCompact_piIntegers K L v)

open scoped TensorProduct.RightActions in

theorem isOpen_semiLocalIntegers (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) :
    IsOpen (AutomorphicForm.semiLocalIntegers K L v) := by
  rw [AutomorphicForm.semiLocalIntegers_eq_preimage]
  exact (AutomorphicForm.isOpen_piIntegers K L v).preimage (AutomorphicForm.semiLocalHomeomorph K L v).continuous

open WithZeroTopology in

theorem continuous_valued (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K)) :
    Continuous (Valued.v : v.adicCompletion K → WithZero (Multiplicative ℤ)) :=
  Valued.continuous_valuation_of_surjective (v.valuedAdicCompletion_surjective K)

open WithZeroTopology in

theorem isClosed_valued_eq_one (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K)) : IsClosed
    {x : v.adicCompletion K | Valued.v x = 1} := by
  have h1 : IsClosed ({1} : Set (WithZero (Multiplicative ℤ))) := by
    rw [← isOpen_compl_iff, WithZeroTopology.isOpen_iff]
    exact Or.inr ⟨1, one_ne_zero, fun x hx => ne_of_lt hx⟩
  exact h1.preimage (continuous_valued K v)

open scoped TensorProduct.RightActions in

theorem continuous_norm_semiLocal (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) :
    Continuous (Algebra.norm (v.adicCompletion K) : L ⊗[K] v.adicCompletion K → v.adicCompletion K) := by
  classical
  let b := Module.Free.chooseBasis (v.adicCompletion K) (L ⊗[K] v.adicCompletion K)
  have h : (Algebra.norm (v.adicCompletion K) : L ⊗[K] v.adicCompletion K → v.adicCompletion K) =
      fun t => (Algebra.leftMulMatrix b t).det := by
    funext t
    exact Algebra.norm_eq_matrix_det b t
  rw [h]
  exact (IsModuleTopology.continuous_of_linearMap (Algebra.leftMulMatrix b).toLinearMap).matrix_det

open scoped TensorProduct.RightActions in

theorem coe_normOneUnits (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) :
    (normOneUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ) =
      (fun t : (L ⊗[K] v.adicCompletion K)ˣ => Algebra.norm (v.adicCompletion K) (t : L ⊗[K] v.adicCompletion K)) ⁻¹'
        {x : v.adicCompletion K | Valued.v x = 1} := by
  ext t
  simp only [normOneUnits, SetLike.mem_coe, MonoidHom.mem_ker, MonoidHom.coe_comp, Function.comp_apply,
    Set.mem_preimage, Set.mem_setOf_eq]
  exact Iff.rfl

open scoped TensorProduct.RightActions in

theorem continuous_norm_val (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) :
    Continuous
      (fun t : (L ⊗[K] v.adicCompletion K)ˣ => Algebra.norm (v.adicCompletion K) (t : L ⊗[K] v.adicCompletion K)) :=
  (continuous_norm_semiLocal K L v).comp Units.continuous_val

open scoped NumberField.LiesOver in
attribute [local instance] M4aHerbrand.ArchSemilocal.extLiesOver in

theorem continuousSMul_completion_extension (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L] (v : InfinitePlace K) (w : v.Extension L) :
    ContinuousSMul v.Completion w.1.Completion := by
  refine ⟨?_⟩
  have h : (fun p : v.Completion × w.1.Completion => p.1 • p.2) =
      fun p => algebraMap v.Completion w.1.Completion p.1 * p.2 := by
    funext p
    exact Algebra.smul_def p.1 p.2
  rw [h]
  exact ((M4aHerbrand.ArchSemilocal.continuous_algebraMap_completion v w.1).comp continuous_fst).mul continuous_snd

theorem finite_archExtension (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : InfinitePlace K) : Finite (v.Extension L) :=
  Finite.of_equiv _ (M4aHerbrand.ArchSemilocal.extensionEquivPlacesOver (K := K) (L := L) v).symm

open scoped NumberField.LiesOver in
attribute [local instance] M4aHerbrand.ArchSemilocal.extLiesOver in

theorem continuous_archNorm (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : InfinitePlace K) :
    Continuous (Algebra.norm v.Completion : (∀ w : v.Extension L, w.1.Completion) → v.Completion) := by
  classical
  letI := M4aHerbrand.ArchSemilocal.nontriviallyNormedCompletion v
  haveI : ∀ w : v.Extension L, FiniteDimensional v.Completion w.1.Completion :=
    fun w => M4aHerbrand.ArchSemilocal.finiteDimensional_completion v w.1
  haveI : ∀ w : v.Extension L, ContinuousSMul v.Completion w.1.Completion :=
    fun w => continuousSMul_completion_extension K L v w
  haveI : ∀ w : v.Extension L, Module.Free v.Completion w.1.Completion :=
    fun w => Module.Free.of_divisionRing _ _
  haveI : Finite (v.Extension L) := finite_archExtension K L v
  haveI : Module.Free v.Completion (∀ w : v.Extension L, w.1.Completion) := Module.Free.pi _ _
  haveI : Module.Finite v.Completion (∀ w : v.Extension L, w.1.Completion) := Module.Finite.pi
  let b := Module.Free.chooseBasis v.Completion (∀ w : v.Extension L, w.1.Completion)
  have h : (Algebra.norm v.Completion : (∀ w : v.Extension L, w.1.Completion) → v.Completion) =
      fun t => (Algebra.leftMulMatrix b t).det := by
    funext t
    exact Algebra.norm_eq_matrix_det b t
  rw [h]
  exact (LinearMap.continuous_of_finiteDimensional (Algebra.leftMulMatrix b).toLinearMap).matrix_det

open scoped NumberField.LiesOver in
attribute [local instance] M4aHerbrand.ArchSemilocal.extLiesOver in

theorem coe_archNormOneUnits (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : InfinitePlace K) :
    (archNormOneUnits K L v : Set (∀ w : v.Extension L, w.1.Completion)ˣ) =
      (fun t : (∀ w : v.Extension L, w.1.Completion)ˣ =>
        normHom (Algebra.norm v.Completion (t : ∀ w : v.Extension L, w.1.Completion))) ⁻¹' {1} := by
  ext t
  simp only [SetLike.mem_coe, MonoidHom.mem_ker, MonoidHom.coe_comp, Function.comp_apply,
    Units.coeHom_apply, Set.mem_preimage, Set.mem_singleton_iff]
  exact Iff.rfl

open scoped NumberField.LiesOver in
attribute [local instance] M4aHerbrand.ArchSemilocal.extLiesOver in

theorem continuous_abs_archNorm (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : InfinitePlace K) :
    Continuous (fun t : (∀ w : v.Extension L, w.1.Completion)ˣ =>
      normHom (Algebra.norm v.Completion (t : ∀ w : v.Extension L, w.1.Completion))) := by
  have h : (fun t : (∀ w : v.Extension L, w.1.Completion)ˣ =>
      normHom (Algebra.norm v.Completion (t : ∀ w : v.Extension L, w.1.Completion))) =
        fun t : (∀ w : v.Extension L, w.1.Completion)ˣ =>
          ‖Algebra.norm v.Completion (t : ∀ w : v.Extension L, w.1.Completion)‖ := rfl
  rw [h]
  exact ((continuous_archNorm K L v).comp Units.continuous_val).norm

open scoped NumberField.LiesOver in
attribute [local instance] M4aHerbrand.ArchSemilocal.extLiesOver in

theorem isClosed_archNormOneUnits_aux (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L] (v : InfinitePlace K) :
    IsClosed (archNormOneUnits K L v : Set (∀ w : v.Extension L, w.1.Completion)ˣ) := by
  rw [coe_archNormOneUnits]
  exact isClosed_singleton.preimage (continuous_abs_archNorm K L v)

theorem mem_integralUnits_iff_aux (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) (t : (L ⊗[K] v.adicCompletion K)ˣ) :
    t ∈ integralUnits K L v ↔
      (t : L ⊗[K] v.adicCompletion K) ∈ AutomorphicForm.semiLocalIntegers K L v ∧
        ((t⁻¹ : (L ⊗[K] v.adicCompletion K)ˣ) : L ⊗[K] v.adicCompletion K) ∈ AutomorphicForm.semiLocalIntegers K L v :=
          Iff.rfl

private theorem secondCountableTopology_completion (F : Type) [Field F] [NumberField F] (u : InfinitePlace F) :
    SecondCountableTopology u.Completion := by
  letI := M4aHerbrand.ArchSemilocal.nontriviallyNormedCompletion u
  haveI : ProperSpace u.Completion :=
    ProperSpace.of_nontriviallyNormedField_of_weaklyLocallyCompactSpace u.Completion
  infer_instance

open scoped TensorProduct.RightActions in

theorem isCompact_integralUnits (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) : IsCompact (integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ) := by
  haveI := t2Space_semiLocal K L v
  haveI := continuousMul_semiLocal K L v
  have hI := isCompact_semiLocalIntegers K L v
  rw [Units.isInducing_embedProduct.isCompact_iff]
  have hset : Units.embedProduct (L ⊗[K] v.adicCompletion K) ''
        (integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ) =
      (AutomorphicForm.semiLocalIntegers K L v ×ˢ
          (MulOpposite.op '' AutomorphicForm.semiLocalIntegers K L v)) ∩
        Set.range (Units.embedProduct (L ⊗[K] v.adicCompletion K)) := by
    ext p
    simp only [SetLike.mem_coe, Set.mem_inter_iff, Set.mem_prod, Set.mem_range]
    constructor
    · rintro ⟨t, ht, rfl⟩
      obtain ⟨h1, h2⟩ := (mem_integralUnits_iff_aux K L v t).1 ht
      exact ⟨⟨h1, ⟨_, h2, rfl⟩⟩, t, rfl⟩
    · rintro ⟨⟨h1, y, hy, hop⟩, t, rfl⟩
      refine ⟨t, (mem_integralUnits_iff_aux K L v t).2 ⟨h1, ?_⟩, rfl⟩
      have hy' : y = ((t⁻¹ : (L ⊗[K] v.adicCompletion K)ˣ) : L ⊗[K] v.adicCompletion K) :=
        MulOpposite.op_injective hop
      rwa [← hy']
  rw [hset]
  exact (hI.prod (hI.image MulOpposite.continuous_op)).inter_right
    Units.isClosedEmbedding_embedProduct.isClosed_range

open scoped TensorProduct.RightActions in

theorem isOpen_integralUnits (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) : IsOpen (integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ) := by
  have hI := isOpen_semiLocalIntegers K L v
  have hset : (integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ) =
      Units.val ⁻¹' AutomorphicForm.semiLocalIntegers K L v ∩
        (fun t : (L ⊗[K] v.adicCompletion K)ˣ =>
            ((t⁻¹ : (L ⊗[K] v.adicCompletion K)ˣ) : L ⊗[K] v.adicCompletion K)) ⁻¹'
          AutomorphicForm.semiLocalIntegers K L v := by
    ext t
    simp only [Set.mem_inter_iff, Set.mem_preimage]
    exact mem_integralUnits_iff_aux K L v t
  rw [hset]
  exact (hI.preimage Units.continuous_val).inter (hI.preimage Units.continuous_coe_inv)

open scoped TensorProduct.RightActions in

theorem secondCountableTopology_units (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) : SecondCountableTopology (L ⊗[K] v.adicCompletion K)ˣ := by
  haveI : Countable K := (Module.finBasis ℚ K).equivFun.injective.countable
  haveI : Countable (WithVal (v.valuation K)) := (WithVal.equiv (v.valuation K)).injective.countable
  haveI : Countable (Multiplicative ℤ) := Multiplicative.toAdd.injective.countable
  haveI : ∀ (G : Type) [Countable G], Countable (WithZero G) := fun G _ => inferInstanceAs (Countable (Option G))
  haveI : ∀ (G : Type) [Monoid G] [Countable G], Countable Gˣ := fun G _ _ => Units.val_injective.countable
  haveI : (uniformity (v.adicCompletion K)).IsCountablyGenerated :=
    (Valued.hasBasis_uniformity (v.adicCompletion K) _).isCountablyGenerated
  haveI : TopologicalSpace.SeparableSpace (v.adicCompletion K) :=
    (IsDedekindDomain.HeightOneSpectrum.adicCompletion.ofCompletion_surjective K v).denseRange.separableSpace
      (IsDedekindDomain.HeightOneSpectrum.adicCompletion.continuous_ofCompletion K v)
  haveI : SecondCountableTopology (v.adicCompletion K) := UniformSpace.secondCountable_of_separable _
  haveI : FiniteDimensional K L := Module.Finite.of_restrictScalars_finite ℚ K L
  haveI : Finite (v.Extension (𝓞 L)) := HeightOneSpectrum.Extension.finite (𝓞 K) K L (𝓞 L) v
  haveI : ∀ w : v.Extension (𝓞 L), SecondCountableTopology (w.1.adicCompletion L) := fun w =>
    Module.Finite.secondCountabletopology (v.adicCompletion K) (w.1.adicCompletion L)
  haveI : SecondCountableTopology (L ⊗[K] v.adicCompletion K) :=
    (AutomorphicForm.semiLocalHomeomorph K L v).isEmbedding.secondCountableTopology
  haveI : SecondCountableTopology (L ⊗[K] v.adicCompletion K)ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.isEmbedding.secondCountableTopology
  exact Units.isEmbedding_embedProduct.secondCountableTopology

theorem mem_integralUnits_iff (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) (t : (L ⊗[K] v.adicCompletion K)ˣ) :
    t ∈ integralUnits K L v ↔
      (t : L ⊗[K] v.adicCompletion K) ∈ AutomorphicForm.semiLocalIntegers K L v ∧
        ((t⁻¹ : (L ⊗[K] v.adicCompletion K)ˣ) : L ⊗[K] v.adicCompletion K) ∈ AutomorphicForm.semiLocalIntegers K L v :=
          mem_integralUnits_iff_aux K L v t

open scoped TensorProduct.RightActions in

theorem isTopologicalGroup_units_aux (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) : IsTopologicalGroup (L ⊗[K] v.adicCompletion K)ˣ := by
  haveI := continuousMul_semiLocal K L v
  infer_instance

open scoped TensorProduct.RightActions in

theorem locallyCompactSpace_units_aux (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) : LocallyCompactSpace (L ⊗[K] v.adicCompletion K)ˣ := by
  haveI := isTopologicalGroup_units_aux K L v
  exact (isCompact_integralUnits K L v).locallyCompactSpace_of_mem_nhds_of_group
    ((isOpen_integralUnits K L v).mem_nhds (integralUnits K L v).one_mem)

open scoped TensorProduct.RightActions in

theorem isClosed_normOneUnits (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) :
    IsClosed (normOneUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ) := by
  rw [coe_normOneUnits]
  exact (isClosed_valued_eq_one K v).preimage (continuous_norm_val K L v)

theorem isClosed_archNormOneUnits (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L]
    (v : InfinitePlace K) :
    IsClosed (archNormOneUnits K L v : Set (∀ w : v.Extension L, w.1.Completion)ˣ) := by
  exact isClosed_archNormOneUnits_aux K L v

open scoped TensorProduct.RightActions in

theorem isTopologicalGroup_units (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) :
    IsTopologicalGroup (L ⊗[K] v.adicCompletion K)ˣ := isTopologicalGroup_units_aux K L v

open scoped TensorProduct.RightActions in

theorem locallyCompactSpace_units (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) :
    LocallyCompactSpace (L ⊗[K] v.adicCompletion K)ˣ := locallyCompactSpace_units_aux K L v

theorem isTopologicalGroup_archUnits (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L]
    (v : InfinitePlace K) :
    IsTopologicalGroup (∀ w : v.Extension L, w.1.Completion)ˣ := by
  infer_instance

theorem locallyCompactSpace_archUnits (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L]
    (v : InfinitePlace K) :
    LocallyCompactSpace (∀ w : v.Extension L, w.1.Completion)ˣ := by
  infer_instance

theorem semiLocalHomeomorph_semiLocalEval_apply (K L : Type) [Field K] [NumberField K] [Field L]
    [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) (x : FiniteAdeleRing (𝓞 L) L) (w : v.Extension (𝓞 L)) :
    AutomorphicForm.semiLocalHomeomorph K L v (AutomorphicForm.semiLocalEval K L v x) w =
      AdelicLevel.finAdeleEval (𝓞 L) L w.1 x := by
  show (HeightOneSpectrum.adicCompletion.baseChangeContinuousAlgEquiv K L (𝓞 L) v)
      ((HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv K L (𝓞 L) v).symm
        (RingHom.pi (fun u : v.Extension (𝓞 L) => AdelicLevel.finAdeleEval (𝓞 L) L u.1) x)) w = _
  erw [AlgEquiv.apply_symm_apply]
  rfl

end TransversalMeasure

namespace Transversal
namespace Product

open scoped TensorProduct.RightActions in
scoped instance borelSpace_semiLocalUnits (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L] (v : HeightOneSpectrum (𝓞 K)) : BorelSpace (L ⊗[K] v.adicCompletion K)ˣ :=
  ⟨rfl⟩

private scoped instance _root_.Transversal.Product.borelSpace_archUnits (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L] (v : InfinitePlace K) : BorelSpace (∀ w : v.Extension L, w.1.Completion)ˣ :=
  ⟨rfl⟩

p2m_export "Transversal.Product" "borelSpace_archUnits"
private theorem secondCountableTopology_ideles (F : Type) [Field F] [NumberField F] :
    SecondCountableTopology (AdeleRing (𝓞 F) F)ˣ := by
  haveI : SecondCountableTopology (AdeleRing (𝓞 F) F) := NumberField.AdeleRing.secondCountableTopology F
  haveI : SecondCountableTopology (AdeleRing (𝓞 F) F)ᵐᵒᵖ := MulOpposite.opHomeomorph.symm.secondCountableTopology
  exact Units.isEmbedding_embedProduct.secondCountableTopology

open scoped TensorProduct.RightActions in

theorem semiLocalIdele_mem_integralUnits_iff (K L : Type) [Field K] [NumberField K] [Field L]
    [NumberField L] [Algebra K L] (v : HeightOneSpectrum (𝓞 K)) (t : (AdeleRing (𝓞 L) L)ˣ) :
    TransversalMeasure.semiLocalIdele K L v t ∈ TransversalMeasure.integralUnits K L v ↔
      ∀ w : v.Extension (𝓞 L), (t : AdeleRing (𝓞 L) L).2 w.1 ∈ w.1.adicCompletionIntegers L ∧
        ((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).2 w.1 ∈ w.1.adicCompletionIntegers L := by
  rw [TransversalMeasure.mem_integralUnits_iff, AutomorphicForm.semiLocalIntegers_eq_preimage]
  have h1 : ((TransversalMeasure.semiLocalIdele K L v t : (L ⊗[K] v.adicCompletion K)ˣ) :
      L ⊗[K] v.adicCompletion K) = AutomorphicForm.semiLocalEval K L v ((t : AdeleRing (𝓞 L) L).2) := rfl
  have h2 : (((TransversalMeasure.semiLocalIdele K L v t)⁻¹ : (L ⊗[K] v.adicCompletion K)ˣ) :
      L ⊗[K] v.adicCompletion K) =
        AutomorphicForm.semiLocalEval K L v (((t⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).2) := by
    rw [← map_inv]; rfl
  rw [h1, h2]
  simp only [Set.mem_preimage, AutomorphicForm.piIntegers, Set.mem_univ_pi,
    TransversalMeasure.semiLocalHomeomorph_semiLocalEval_apply, SetLike.mem_coe, ← forall_and]
  exact Iff.rfl

scoped instance countable_heightOneSpectrum (K : Type) [Field K] [NumberField K] :
    Countable (HeightOneSpectrum (𝓞 K)) :=
  haveI : Countable (HeightOneSpectrum (𝓞 ℚ)) := Countable.of_equiv _ Rat.HeightOneSpectrum.primesEquiv.symm
  Set.Countable.of_preimage_singleton fun y =>
    ((HeightOneSpectrum.preimage_comap_finite (𝓞 ℚ) ℚ K (𝓞 K)) {y} (Set.finite_singleton y)).countable

end Transversal.Product
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal"

namespace TransversalMeasure

theorem continuous_archSemiLocalIdele (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L] (v : InfinitePlace K) : Continuous (archSemiLocalIdele K L v) := by
  exact (Continuous.units_map
      (RingHom.pi fun w : v.Extension L => Pi.evalRingHom (fun u : InfinitePlace L => u.Completion) w.1 :
        InfiniteAdeleRing L →+* (∀ w : v.Extension L, w.1.Completion)).toMonoidHom
      (continuous_pi fun w => continuous_apply w.1)).comp
    (Continuous.units_map (RingHom.fst (InfiniteAdeleRing L) (FiniteAdeleRing (𝓞 L) L)).toMonoidHom continuous_fst)

open scoped TensorProduct.RightActions in

theorem continuous_semiLocalIdele (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L] (v : HeightOneSpectrum (𝓞 K)) : Continuous (semiLocalIdele K L v) := by
  have h1 : Continuous (AutomorphicForm.semiLocalEval K L v) := by
    have h2 : Continuous fun x : FiniteAdeleRing (𝓞 L) L => fun w : v.Extension (𝓞 L) =>
        AdelicLevel.finAdeleEval (𝓞 L) L w.1 x :=
      continuous_pi fun w => AdelicLevel.continuous_finAdeleEval (𝓞 L) L w.1
    exact (HeightOneSpectrum.adicCompletion.baseChangeContinuousAlgEquiv K L (𝓞 L) v).symm.continuous.comp h2
  exact (Continuous.units_map (AutomorphicForm.semiLocalEval K L v).toMonoidHom h1).comp
    (Continuous.units_map (RingHom.snd (InfiniteAdeleRing L) (FiniteAdeleRing (𝓞 L) L)).toMonoidHom continuous_snd)

end TransversalMeasure
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"

namespace Transversal
namespace Product

theorem forall_semiLocalIdele_mem_integralUnits_iff
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (Sf : Finset (HeightOneSpectrum (𝓞 K))) (t : (AdeleRing (𝓞 L) L)ˣ) :
    (∀ v, v ∉ Sf → TransversalMeasure.semiLocalIdele K L v t ∈ TransversalMeasure.integralUnits K L v) ↔
      t ∈ NumberField.AdeleRing.unitIdelesOutside (𝓞 L) L
        {w : HeightOneSpectrum (𝓞 L) | HeightOneSpectrum.under (𝓞 K) w ∈ Sf} := by
  open scoped TensorProduct.RightActions in
  rw [NumberField.AdeleRing.mem_unitIdelesOutside_iff, IsDedekindDomain.FiniteAdeleRing.mem_unitIdelesOutside_iff]
  simp only [semiLocalIdele_mem_integralUnits_iff]
  constructor
  · intro h w hw
    exact h (HeightOneSpectrum.under (𝓞 K) w) hw ⟨w, rfl⟩
  · intro h v hv w
    exact h w.1 fun hw => hv (w.2 ▸ hw)

theorem isOpen_setOf_forall_semiLocalIdele_mem_integralUnits
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (Sf : Finset (HeightOneSpectrum (𝓞 K))) :
    IsOpen {t : (AdeleRing (𝓞 L) L)ˣ |
      ∀ v, v ∉ Sf → TransversalMeasure.semiLocalIdele K L v t ∈ TransversalMeasure.integralUnits K L v} := by
  open scoped TensorProduct.RightActions in
  have hset : {t : (AdeleRing (𝓞 L) L)ˣ |
      ∀ v, v ∉ Sf → TransversalMeasure.semiLocalIdele K L v t ∈ TransversalMeasure.integralUnits K L v} =
        (NumberField.AdeleRing.unitIdelesOutside (𝓞 L) L
          {w : HeightOneSpectrum (𝓞 L) | HeightOneSpectrum.under (𝓞 K) w ∈ Sf} : Set (AdeleRing (𝓞 L) L)ˣ) :=
    Set.ext fun t => forall_semiLocalIdele_mem_integralUnits_iff K L Sf t
  rw [hset]
  exact NumberField.Idele.isOpen_unitIdelesOutside L _

end Transversal.Product
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"

namespace TransversalMeasure

theorem secondCountableTopology_archUnits (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L] (v : InfinitePlace K) : SecondCountableTopology (∀ w : v.Extension L, w.1.Completion)ˣ := by
  haveI : ∀ w : v.Extension L, SecondCountableTopology w.1.Completion := fun w =>
    (InfinitePlace.Completion.isometry_extensionEmbedding w.1).isEmbedding.secondCountableTopology
  haveI : SecondCountableTopology (∀ w : v.Extension L, w.1.Completion)ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.secondCountableTopology
  exact Units.isEmbedding_embedProduct.secondCountableTopology

end TransversalMeasure
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"

namespace Transversal
namespace Product

end Transversal.Product
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"

namespace TransversalMeasure

end TransversalMeasure
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"

namespace Transversal
namespace Product

end Transversal.Product
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"

namespace TransversalMeasure

theorem borelSpace_archUnits (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : InfinitePlace K) : BorelSpace (∀ w : v.Extension L, w.1.Completion)ˣ :=
  ⟨rfl⟩

open scoped TensorProduct.RightActions in
theorem borelSpace_units (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) : BorelSpace (L ⊗[K] v.adicCompletion K)ˣ :=
  ⟨rfl⟩

private theorem secondCountableTopology_ideles (F : Type) [Field F] [NumberField F] :
    SecondCountableTopology (AdeleRing (𝓞 F) F)ˣ := by
  haveI := NumberField.AdeleRing.secondCountableTopology F
  haveI : SecondCountableTopology (AdeleRing (𝓞 F) F)ᵐᵒᵖ := MulOpposite.opHomeomorph.symm.secondCountableTopology
  exact Units.isEmbedding_embedProduct.secondCountableTopology

open scoped TensorProduct.RightActions in

noncomputable abbrev level
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (Sτ : Finset (HeightOneSpectrum (𝓞 K))) : Subgroup (AdeleRing (𝓞 L) L)ˣ :=
  AutomorphicForm.TransversalMeasure.levelSubgroup (archSemiLocalIdele K L) (archNormOneUnits K L) (semiLocalIdele K L)
    (normOneUnits K L) (integralUnits K L) Sτ

end TransversalMeasure
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"

set_option autoImplicit false

open MeasureTheory NumberField IsDedekindDomain
open AutomorphicForm AutomorphicForm.TransversalMeasure
open scoped TensorProduct TensorProduct.RightActions ENNReal

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

attribute [local instance] NumberField.Idele.ideleBorel NumberField.Idele.borelSpace_ideleBorel
attribute [local instance] AutomorphicForm.TransversalMeasure.semiLocalUnitsBorel
  AutomorphicForm.TransversalMeasure.archUnitsBorel

noncomputable section

namespace TJ

theorem sigmaFinite_map_subtype_val {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X] [T2Space X]
    {S : Set X} (hS : IsClosed S) [SigmaCompactSpace ↥S] (μ : Measure ↥S) [IsFiniteMeasureOnCompacts μ] :
    SigmaFinite (μ.map (Subtype.val : ↥S → X)) := by
  have hval : Measurable (Subtype.val : ↥S → X) := measurable_subtype_coe
  refine ⟨⟨{ set := fun n => (Subtype.val '' compactCovering (↥S) n) ∪ Sᶜ
             set_mem := fun _ => trivial
             finite := fun n => ?_
             spanning := ?_ }⟩⟩
  · have hc : IsCompact (Subtype.val '' compactCovering (↥S) n) :=
      (isCompact_compactCovering (↥S) n).image continuous_subtype_val
    have hm : MeasurableSet ((Subtype.val '' compactCovering (↥S) n) ∪ Sᶜ) :=
      hc.isClosed.measurableSet.union hS.measurableSet.compl
    rw [Measure.map_apply hval hm]
    have : (Subtype.val : ↥S → X) ⁻¹' ((Subtype.val '' compactCovering (↥S) n) ∪ Sᶜ) = compactCovering (↥S) n := by
      ext x
      simp only [Set.mem_preimage, Set.mem_union, Set.mem_image, Set.mem_compl_iff, Subtype.coe_prop,
        not_true_eq_false, or_false]
      constructor
      · rintro ⟨y, hy, hyx⟩; exact (Subtype.ext hyx) ▸ hy
      · intro hx; exact ⟨x, hx, rfl⟩
    rw [this]
    exact (isCompact_compactCovering (↥S) n).measure_lt_top
  · apply Set.eq_univ_of_forall
    intro x
    by_cases hx : x ∈ S
    · obtain ⟨n, hn⟩ := Set.mem_iUnion.1 ((iUnion_compactCovering (↥S)).symm ▸ Set.mem_univ (⟨x, hx⟩ : ↥S))
      exact Set.mem_iUnion.2 ⟨n, Or.inl ⟨⟨x, hx⟩, hn, rfl⟩⟩
    · exact Set.mem_iUnion.2 ⟨0, Or.inr hx⟩

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

theorem sigmaFinite_arch (v : InfinitePlace K) (τv : Measure (∀ w : v.Extension L, w.1.Completion)ˣ)
    (h : ∃ μN : Measure (archNormOneUnits K L v), μN.IsHaarMeasure ∧ τv = Measure.map Subtype.val μN) :
    SigmaFinite τv := by
  obtain ⟨μN, hμN, rfl⟩ := h
  haveI := TransversalMeasure.isTopologicalGroup_archUnits K L v
  haveI := TransversalMeasure.locallyCompactSpace_archUnits K L v
  haveI := TransversalMeasure.secondCountableTopology_archUnits K L v
  haveI := TransversalMeasure.borelSpace_archUnits K L v
  haveI : LocallyCompactSpace (archNormOneUnits K L v) :=
    (TransversalMeasure.isClosed_archNormOneUnits K L v).locallyCompactSpace
  haveI : SecondCountableTopology (archNormOneUnits K L v) :=
    inferInstanceAs (SecondCountableTopology (archNormOneUnits K L v : Set (∀ w : v.Extension L, w.1.Completion)ˣ))
  haveI : SigmaCompactSpace (archNormOneUnits K L v) := inferInstance
  exact sigmaFinite_map_subtype_val (TransversalMeasure.isClosed_archNormOneUnits K L v) μN

theorem sigmaFinite_bad (v : HeightOneSpectrum (𝓞 K)) (τv : Measure (L ⊗[K] v.adicCompletion K)ˣ)
    (π : (L ⊗[K] v.adicCompletion K)ˣ)
    (h : ∃ μN : Measure (normOneUnits K L v), μN.IsHaarMeasure ∧
      τv = Measure.map (fun x => π * x) (Measure.map Subtype.val μN)) :
    SigmaFinite τv := by
  obtain ⟨μN, hμN, rfl⟩ := h
  haveI := TransversalMeasure.isTopologicalGroup_units K L v
  haveI := TransversalMeasure.locallyCompactSpace_units K L v
  haveI := TransversalMeasure.secondCountableTopology_units K L v
  haveI := TransversalMeasure.borelSpace_units K L v
  haveI := TransversalMeasure.t2Space_semiLocal K L v
  haveI : LocallyCompactSpace (normOneUnits K L v) :=
    (TransversalMeasure.isClosed_normOneUnits K L v).locallyCompactSpace
  haveI : SecondCountableTopology (normOneUnits K L v) :=
    inferInstanceAs (SecondCountableTopology (normOneUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ))
  haveI : SigmaCompactSpace (normOneUnits K L v) := inferInstance
  haveI : SigmaFinite (Measure.map Subtype.val μN) :=
    sigmaFinite_map_subtype_val (TransversalMeasure.isClosed_normOneUnits K L v) μN
  have : (fun x : (L ⊗[K] v.adicCompletion K)ˣ => π * x) = (Homeomorph.mulLeft π).toMeasurableEquiv := rfl
  rw [this]
  exact MeasurableEquiv.sigmaFinite_map _

theorem sigmaFinite_good (v : HeightOneSpectrum (𝓞 K)) (τv : Measure (L ⊗[K] v.adicCompletion K)ˣ)
    (h : ∃ μ : Measure (L ⊗[K] v.adicCompletion K)ˣ, μ.IsHaarMeasure ∧
      τv = (μ (integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ))⁻¹ •
        μ.restrict (integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ)) :
    SigmaFinite τv := by
  obtain ⟨μ, hμ, rfl⟩ := h
  haveI := TransversalMeasure.isTopologicalGroup_units K L v
  haveI := TransversalMeasure.locallyCompactSpace_units K L v
  haveI := TransversalMeasure.borelSpace_units K L v
  have hfin : μ (integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ) < ⊤ :=
    (TransversalMeasure.isCompact_integralUnits K L v).measure_lt_top
  have hpos : μ (integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ) ≠ 0 :=
    (TransversalMeasure.isOpen_integralUnits K L v).measure_ne_zero μ ⟨1, one_mem _⟩
  haveI : IsFiniteMeasure (μ.restrict (integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact hfin⟩
  haveI : IsFiniteMeasure ((μ (integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ))⁻¹ •
      μ.restrict (integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ)) := by
    refine ⟨?_⟩
    rw [Measure.smul_apply, Measure.restrict_apply_univ, smul_eq_mul]
    exact ENNReal.mul_lt_top (ENNReal.inv_lt_top.2 (pos_iff_ne_zero.2 hpos)) hfin
  infer_instance

end TJ
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"

namespace TJ

theorem lintegral_fin_prod_eq_prod {n : ℕ} {X : Fin n → Type*} [∀ i, MeasurableSpace (X i)]
    (μ : ∀ i, Measure (X i)) [∀ i, SigmaFinite (μ i)] (h : ∀ i, X i → ENNReal) (hh : ∀ i, Measurable (h i)) :
    ∫⁻ x, ∏ i, h i (x i) ∂Measure.pi μ = ∏ i, ∫⁻ y, h i y ∂μ i := by
  induction n with
  | zero => simp
  | succ n ih =>
      calc
        _ = ∫⁻ x : X 0 × (∀ i : Fin n, X (Fin.succ i)), h 0 x.1 * ∏ i : Fin n, h (Fin.succ i) (x.2 i)
              ∂((μ 0).prod (Measure.pi fun i => μ i.succ)) := by
          rw [← ((measurePreserving_piFinSuccAbove μ 0).symm).lintegral_comp_emb
            (MeasurableEquiv.measurableEmbedding _)]
          simp_rw [MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv, Fin.prod_univ_succ,
            Fin.insertNth_zero, Equiv.coe_fn_mk, Fin.cons_succ, Fin.zero_succAbove, cast_eq, Fin.cons_zero]
          rfl
        _ = (∫⁻ y, h 0 y ∂μ 0) * ∏ i : Fin n, ∫⁻ y, h (Fin.succ i) y ∂μ i.succ := by
          rw [← ih (fun i => μ i.succ) (fun i => h i.succ) (fun i => hh i.succ)]
          exact lintegral_prod_mul (hh 0).aemeasurable
            (Finset.measurable_prod _ fun (i : Fin n) _ => (hh i.succ).comp (measurable_pi_apply i)).aemeasurable
        _ = ∏ i, ∫⁻ y, h i y ∂μ i := by rw [Fin.prod_univ_succ]

theorem lintegral_fintype_prod_eq_prod {ι : Type*} [Fintype ι] {X : ι → Type*}
    [∀ i, MeasurableSpace (X i)] (μ : ∀ i, Measure (X i)) [∀ i, SigmaFinite (μ i)] (h : ∀ i, X i → ENNReal)
    (hh : ∀ i, Measurable (h i)) : ∫⁻ x, ∏ i, h i (x i) ∂Measure.pi μ = ∏ i, ∫⁻ y, h i y ∂μ i := by
  let e := (Fintype.equivFin ι).symm
  rw [← (measurePreserving_piCongrLeft μ e).lintegral_comp_emb (MeasurableEquiv.measurableEmbedding _)]
  simp_rw [← e.prod_comp, MeasurableEquiv.coe_piCongrLeft, Equiv.piCongrLeft_apply_apply]
  exact lintegral_fin_prod_eq_prod (fun i => μ (e i)) (fun i => h (e i)) fun i => hh (e i)

theorem lintegral_indicator_const_one {X : Type*} [MeasurableSpace X] (μ : Measure X) {s : Set X}
    (hs : MeasurableSet s) : ∫⁻ x, s.indicator (fun _ => (1 : ℝ≥0∞)) x ∂μ = μ s :=
  lintegral_indicator_one hs

theorem main
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (Sτ : Finset (HeightOneSpectrum (𝓞 K)))
    (τ : @Measure (AdeleRing (𝓞 L) L)ˣ (NumberField.Idele.ideleBorel L))
    (τfin : ∀ v : HeightOneSpectrum (𝓞 K), Measure (L ⊗[K] v.adicCompletion K)ˣ)
    (τarch : ∀ v : InfinitePlace K, Measure (∀ w : v.Extension L, w.1.Completion)ˣ)
    (πs : ∀ v : HeightOneSpectrum (𝓞 K), (L ⊗[K] v.adicCompletion K)ˣ)
    (hgood : ∀ v : HeightOneSpectrum (𝓞 K), v ∉ Sτ →
      ∃ μ : Measure (L ⊗[K] v.adicCompletion K)ˣ, μ.IsHaarMeasure ∧
        τfin v = (μ (AutomorphicForm.TransversalMeasure.integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ))⁻¹ •
          μ.restrict (AutomorphicForm.TransversalMeasure.integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ))
    (hbad : ∀ v : HeightOneSpectrum (𝓞 K), v ∈ Sτ →
      ∃ μN : Measure (AutomorphicForm.TransversalMeasure.normOneUnits K L v), μN.IsHaarMeasure ∧
        τfin v = Measure.map (fun x => πs v * x) (Measure.map Subtype.val μN))
    (harch : ∀ v : InfinitePlace K,
      ∃ μN : Measure (AutomorphicForm.TransversalMeasure.archNormOneUnits K L v), μN.IsHaarMeasure ∧
        τarch v = Measure.map Subtype.val μN)
    (hfac : ∀ (Sf : Finset (HeightOneSpectrum (𝓞 K))), Sτ ⊆ Sf →
      ∀ (f : ∀ v : HeightOneSpectrum (𝓞 K), (L ⊗[K] v.adicCompletion K)ˣ → ℝ≥0∞)
        (g : ∀ v : InfinitePlace K, (∀ w : v.Extension L, w.1.Completion)ˣ → ℝ≥0∞),
        (∀ v ∈ Sf, Measurable (f v)) → (∀ v, Measurable (g v)) →
        ∫⁻ t, (∏ v : InfinitePlace K, g v (AutomorphicForm.TransversalMeasure.archSemiLocalIdele K L v t)) *
            (∏ v ∈ Sf, f v (AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t)) *
            Set.indicator {t | ∀ v : HeightOneSpectrum (𝓞 K), v ∉ Sf →
                AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t ∈
                  AutomorphicForm.TransversalMeasure.integralUnits K L v}
              (fun _ => (1 : ℝ≥0∞)) t ∂τ =
          (∏ v : InfinitePlace K, ∫⁻ x, g v x ∂(τarch v)) * ∏ v ∈ Sf, ∫⁻ x, f v x ∂(τfin v)) :

    ∃ τA : @Measure (InfiniteAdeleRing L)ˣ (borel (InfiniteAdeleRing L)ˣ),
      @SigmaFinite (InfiniteAdeleRing L)ˣ (borel (InfiniteAdeleRing L)ˣ) τA ∧
      (∀ g : ∀ v : InfinitePlace K, (∀ w : v.Extension L, w.1.Completion)ˣ → ℝ≥0∞, (∀ v, Measurable (g v)) →
        ∫⁻ y, ∏ v : InfinitePlace K, g v (AutomorphicForm.TransversalMeasure.archFibre K L v y) ∂τA =
          ∏ v : InfinitePlace K, ∫⁻ x, g v x ∂(τarch v)) ∧
      ∀ (Sf : Finset (HeightOneSpectrum (𝓞 K))), Sτ ⊆ Sf →
        ∀ (g : (InfiniteAdeleRing L)ˣ → ℝ≥0∞)
          (f : ∀ v : HeightOneSpectrum (𝓞 K), (L ⊗[K] v.adicCompletion K)ˣ → ℝ≥0∞),
          @Measurable _ _ (borel (InfiniteAdeleRing L)ˣ) _ g → (∀ v ∈ Sf, Measurable (f v)) →
          ∫⁻ t, g (Units.map (RingHom.fst (InfiniteAdeleRing L) (FiniteAdeleRing (𝓞 L) L)).toMonoidHom t) *
              (∏ v ∈ Sf, f v (AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t)) *
              Set.indicator {t | ∀ v : HeightOneSpectrum (𝓞 K), v ∉ Sf →
                  AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t ∈
                    AutomorphicForm.TransversalMeasure.integralUnits K L v}
                (fun _ => (1 : ℝ≥0∞)) t ∂τ =
            (∫⁻ y, g y ∂τA) * ∏ v ∈ Sf, ∫⁻ x, f v x ∂(τfin v) := by
  classical

  haveI := fun v : InfinitePlace K => TransversalMeasure.isTopologicalGroup_archUnits K L v
  haveI := fun v : InfinitePlace K => TransversalMeasure.locallyCompactSpace_archUnits K L v
  haveI := fun v : InfinitePlace K => TransversalMeasure.secondCountableTopology_archUnits K L v
  haveI := fun v : InfinitePlace K => TransversalMeasure.borelSpace_archUnits K L v
  haveI := fun v : HeightOneSpectrum (𝓞 K) => TransversalMeasure.borelSpace_units K L v
  haveI := fun v : HeightOneSpectrum (𝓞 K) => TransversalMeasure.secondCountableTopology_units K L v
  haveI := fun v : HeightOneSpectrum (𝓞 K) => TransversalMeasure.isTopologicalGroup_units K L v

  haveI hσA : ∀ v, SigmaFinite (τarch v) := fun v => sigmaFinite_arch K L v (τarch v) (harch v)
  have hσF : ∀ v, SigmaFinite (τfin v) := fun v => by
    by_cases hv : v ∈ Sτ
    · exact sigmaFinite_bad K L v (τfin v) (πs v) (hbad v hv)
    · exact sigmaFinite_good K L v (τfin v) (hgood v hv)

  obtain ⟨E, hE⟩ := NumberField.InfiniteAdeleRing.exists_continuousMulEquiv_units_pi_forall_apply_eq_archFibre K L
  letI mI : MeasurableSpace (InfiniteAdeleRing L)ˣ := borel _
  haveI : BorelSpace (InfiniteAdeleRing L)ˣ := ⟨rfl⟩
  let Em : (InfiniteAdeleRing L)ˣ ≃ᵐ (∀ v : InfinitePlace K, (∀ w : v.Extension L, w.1.Completion)ˣ) :=
    E.toHomeomorph.toMeasurableEquiv
  have hEm : ∀ y, Em y = E y := fun _ => rfl
  have hEfst : ∀ t : (AdeleRing (𝓞 L) L)ˣ,
      (fun v : InfinitePlace K => archSemiLocalIdele K L v t) =
        Em (Units.map (RingHom.fst (InfiniteAdeleRing L) (FiniteAdeleRing (𝓞 L) L)).toMonoidHom t) := by
    intro t; funext v; rw [hEm, hE]; rfl
  let πA : Measure (∀ v : InfinitePlace K, (∀ w : v.Extension L, w.1.Completion)ˣ) := Measure.pi τarch
  refine ⟨πA.map Em.symm, Em.symm.sigmaFinite_map, ?_, ?_⟩
  ·
    intro g hg
    rw [lintegral_map_equiv]
    have : ∀ x, (∏ v : InfinitePlace K, g v (archFibre K L v (Em.symm x))) = ∏ v, g v (x v) := by
      intro x
      refine Finset.prod_congr rfl fun v _ => ?_
      rw [← hE, ← hEm, MeasurableEquiv.apply_symm_apply]
    simp_rw [this]
    exact lintegral_fintype_prod_eq_prod τarch g hg
  ·
    intro Sf hSf g f hg hf
    let τS : ∀ v : ↥Sf, Measure (L ⊗[K] (v : HeightOneSpectrum (𝓞 K)).adicCompletion K)ˣ := fun v => τfin v
    haveI : ∀ v : ↥Sf, SigmaFinite (τS v) := fun v => hσF v
    let πF : Measure (∀ v : ↥Sf, (L ⊗[K] (v : HeightOneSpectrum (𝓞 K)).adicCompletion K)ˣ) := Measure.pi τS

    let ψ : (AdeleRing (𝓞 L) L)ˣ →
        (∀ v : InfinitePlace K, (∀ w : v.Extension L, w.1.Completion)ˣ) ×
          (∀ v : ↥Sf, (L ⊗[K] (v : HeightOneSpectrum (𝓞 K)).adicCompletion K)ˣ) :=
      fun t => (fun v => archSemiLocalIdele K L v t, fun v => semiLocalIdele K L v t)
    have hψm : Measurable ψ :=
      (measurable_pi_lambda _ fun v => (TransversalMeasure.continuous_archSemiLocalIdele K L v).measurable).prodMk
        (measurable_pi_lambda _ fun v : ↥Sf => (TransversalMeasure.continuous_semiLocalIdele K L v).measurable)
    let P : Set (AdeleRing (𝓞 L) L)ˣ := {t | ∀ v : HeightOneSpectrum (𝓞 K), v ∉ Sf →
      semiLocalIdele K L v t ∈ integralUnits K L v}
    have hPm : MeasurableSet P :=
      (Transversal.Product.isOpen_setOf_forall_semiLocalIdele_mem_integralUnits K L Sf).measurableSet
    let ρ : Measure ((∀ v : InfinitePlace K, (∀ w : v.Extension L, w.1.Completion)ˣ) ×
          (∀ v : ↥Sf, (L ⊗[K] (v : HeightOneSpectrum (𝓞 K)).adicCompletion K)ˣ)) := (τ.restrict P).map ψ

    have hbox : ∀ (B : ∀ v : InfinitePlace K, Set (∀ w : v.Extension L, w.1.Completion)ˣ)
        (C : ∀ v : ↥Sf, Set (L ⊗[K] (v : HeightOneSpectrum (𝓞 K)).adicCompletion K)ˣ),
        (∀ v, MeasurableSet (B v)) → (∀ v, MeasurableSet (C v)) →
        ρ (Set.pi Set.univ B ×ˢ Set.pi Set.univ C) = πA (Set.pi Set.univ B) * πF (Set.pi Set.univ C) := by
      intro B C hB hC
      let C' : ∀ v : HeightOneSpectrum (𝓞 K), Set (L ⊗[K] v.adicCompletion K)ˣ :=
        fun v => if h : v ∈ Sf then C ⟨v, h⟩ else Set.univ
      have hC' : ∀ v ∈ Sf, MeasurableSet (C' v) := fun v hv => by
        simp only [C', dif_pos hv]; exact hC _
      have hC'S : ∀ v : ↥Sf, C' v = C v := fun v => by simp only [C', dif_pos v.2]
      have hsm : MeasurableSet (Set.pi Set.univ B ×ˢ Set.pi Set.univ C) :=
        (MeasurableSet.univ_pi hB).prod (MeasurableSet.univ_pi hC)
      rw [Measure.map_apply hψm hsm, Measure.restrict_apply (hsm.preimage hψm),
        ← lintegral_indicator_const_one τ ((hsm.preimage hψm).inter hPm)]
      have key := hfac Sf hSf (fun v => (C' v).indicator fun _ => (1 : ℝ≥0∞)) (fun v => (B v).indicator fun _ => 1)
        (fun v hv => measurable_one.indicator (hC' v hv)) (fun v => measurable_one.indicator (hB v))
      have hpt : ∀ t : (AdeleRing (𝓞 L) L)ˣ,
          (ψ ⁻¹' (Set.pi Set.univ B ×ˢ Set.pi Set.univ C) ∩ P).indicator (fun _ => (1 : ℝ≥0∞)) t =
            (∏ v : InfinitePlace K, (B v).indicator (fun _ => (1 : ℝ≥0∞)) (archSemiLocalIdele K L v t)) *
              (∏ v ∈ Sf, (C' v).indicator (fun _ => (1 : ℝ≥0∞)) (semiLocalIdele K L v t)) *
              Set.indicator {t | ∀ v : HeightOneSpectrum (𝓞 K), v ∉ Sf →
                  semiLocalIdele K L v t ∈ integralUnits K L v} (fun _ => (1 : ℝ≥0∞)) t := by
        intro t
        by_cases ht : t ∈ ψ ⁻¹' (Set.pi Set.univ B ×ˢ Set.pi Set.univ C) ∩ P
        · rw [Set.indicator_of_mem ht]
          obtain ⟨⟨h1, h2⟩, hP⟩ := ht
          rw [Set.indicator_of_mem hP, mul_one]
          rw [Finset.prod_eq_one fun v _ => Set.indicator_of_mem (h1 v (Set.mem_univ v)) _,
            Finset.prod_eq_one fun v hv => ?_, one_mul]
          rw [show C' v = C ⟨v, hv⟩ from hC'S ⟨v, hv⟩]
          exact Set.indicator_of_mem (h2 ⟨v, hv⟩ (Set.mem_univ _)) _
        · rw [Set.indicator_of_notMem ht]
          by_cases hP : t ∈ P
          · have hb : ψ t ∉ Set.pi Set.univ B ×ˢ Set.pi Set.univ C := fun h => ht ⟨h, hP⟩
            rw [Set.mem_prod, not_and_or] at hb
            rcases hb with hb | hb
            · simp only [Set.mem_pi, Set.mem_univ, true_implies, not_forall] at hb
              obtain ⟨v, hv⟩ := hb
              rw [Finset.prod_eq_zero (Finset.mem_univ v) (Set.indicator_of_notMem hv _), zero_mul, zero_mul]
            · simp only [Set.mem_pi, Set.mem_univ, true_implies, not_forall] at hb
              obtain ⟨⟨v, hvS⟩, hv⟩ := hb
              have : (C' v).indicator (fun _ => (1 : ℝ≥0∞)) (semiLocalIdele K L v t) = 0 := by
                rw [show C' v = C ⟨v, hvS⟩ from hC'S ⟨v, hvS⟩]; exact Set.indicator_of_notMem hv _
              rw [Finset.prod_eq_zero hvS this, mul_zero, zero_mul]
          · rw [Set.indicator_of_notMem hP, mul_zero]
      calc ∫⁻ t, (ψ ⁻¹' (Set.pi Set.univ B ×ˢ Set.pi Set.univ C) ∩ P).indicator (fun _ => (1 : ℝ≥0∞)) t ∂τ
          = _ := lintegral_congr hpt
        _ = (∏ v : InfinitePlace K, ∫⁻ x, (B v).indicator (fun _ => (1 : ℝ≥0∞)) x ∂(τarch v)) *
              ∏ v ∈ Sf, ∫⁻ x, (C' v).indicator (fun _ => (1 : ℝ≥0∞)) x ∂(τfin v) := key
        _ = πA (Set.pi Set.univ B) * πF (Set.pi Set.univ C) := by
          simp only [πA, πF, Measure.pi_pi]
          congr 1
          · exact Finset.prod_congr rfl fun v _ => lintegral_indicator_const_one _ (hB v)
          · rw [← Finset.prod_coe_sort Sf]
            refine Finset.prod_congr rfl fun v _ => ?_
            rw [lintegral_indicator_const_one _ (hC' v v.2), hC'S v]

    have hρ : πA.prod πF = ρ := by
      refine Measure.prod_eq_generateFrom generateFrom_pi generateFrom_pi isPiSystem_pi isPiSystem_pi
        (Measure.FiniteSpanningSetsIn.pi fun v => (τarch v).toFiniteSpanningSetsIn)
        (Measure.FiniteSpanningSetsIn.pi fun v => (τS v).toFiniteSpanningSetsIn) ?_
      rintro s ⟨B, hB, rfl⟩ t ⟨C, hC, rfl⟩
      rw [Set.mem_univ_pi] at hB hC
      exact hbox B C hB hC

    let H : (∀ v : InfinitePlace K, (∀ w : v.Extension L, w.1.Completion)ˣ) ×
        (∀ v : ↥Sf, (L ⊗[K] (v : HeightOneSpectrum (𝓞 K)).adicCompletion K)ˣ) → ℝ≥0∞ :=
      fun z => g (Em.symm z.1) * ∏ v : ↥Sf, f v (z.2 v)
    have hHm : Measurable H :=
      (hg.comp (Em.symm.measurable.comp measurable_fst)).mul
        (Finset.measurable_prod _ fun v _ => (hf v v.2).comp ((measurable_pi_apply v).comp measurable_snd))
    have hHψ : ∀ t : (AdeleRing (𝓞 L) L)ˣ,
        g (Units.map (RingHom.fst (InfiniteAdeleRing L) (FiniteAdeleRing (𝓞 L) L)).toMonoidHom t) *
            (∏ v ∈ Sf, f v (AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t)) *
            Set.indicator {t | ∀ v : HeightOneSpectrum (𝓞 K), v ∉ Sf →
                AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t ∈
                  AutomorphicForm.TransversalMeasure.integralUnits K L v}
              (fun _ => (1 : ℝ≥0∞)) t = P.indicator (fun t => H (ψ t)) t := by
      intro t
      have hval : H (ψ t) = g (Units.map (RingHom.fst (InfiniteAdeleRing L) (FiniteAdeleRing (𝓞 L) L)).toMonoidHom t) *
          ∏ v ∈ Sf, f v (AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t) := by
        show g (Em.symm (fun v => archSemiLocalIdele K L v t)) * ∏ v : ↥Sf, f v (semiLocalIdele K L v t) = _
        rw [hEfst t, MeasurableEquiv.symm_apply_apply, Finset.prod_coe_sort Sf (fun v => f v (semiLocalIdele K L v t))]
      by_cases hP : t ∈ P
      · rw [Set.indicator_of_mem hP, Set.indicator_of_mem hP, mul_one, hval]
      · rw [Set.indicator_of_notMem hP, Set.indicator_of_notMem hP, mul_zero]
    calc ∫⁻ t, g (Units.map (RingHom.fst (InfiniteAdeleRing L) (FiniteAdeleRing (𝓞 L) L)).toMonoidHom t) *
            (∏ v ∈ Sf, f v (AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t)) *
            Set.indicator {t | ∀ v : HeightOneSpectrum (𝓞 K), v ∉ Sf →
                AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t ∈
                  AutomorphicForm.TransversalMeasure.integralUnits K L v}
              (fun _ => (1 : ℝ≥0∞)) t ∂τ
        = ∫⁻ t, P.indicator (fun t => H (ψ t)) t ∂τ := lintegral_congr hHψ
      _ = ∫⁻ t in P, H (ψ t) ∂τ := lintegral_indicator hPm _
      _ = ∫⁻ z, H z ∂ρ := (lintegral_map hHm hψm).symm
      _ = ∫⁻ z, H z ∂(πA.prod πF) := by rw [hρ]
      _ = (∫⁻ x, g (Em.symm x) ∂πA) * ∫⁻ y, ∏ v : ↥Sf, f v (y v) ∂πF :=
          lintegral_prod_mul (hg.comp Em.symm.measurable).aemeasurable
            (Finset.measurable_prod _ fun (v : ↥Sf) _ => (hf v v.2).comp (measurable_pi_apply v)).aemeasurable
      _ = (∫⁻ y, g y ∂(πA.map Em.symm)) * ∏ v ∈ Sf, ∫⁻ x, f v x ∂(τfin v) := by
          rw [lintegral_map_equiv, lintegral_fintype_prod_eq_prod τS (fun v : ↥Sf => f v) fun v => hf v v.2,
            Finset.prod_coe_sort Sf (fun v => ∫⁻ x, f v x ∂(τfin v))]

end TJ
p2m_reactivate "P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal P2MW.S_AutomorphicForm_TransversalMeasure_exists_forall_lintegral_eq_lintegral_mul_prod_of_forall_prod_archSemiLocalIdele.Transversal.Product"

open MeasureTheory NumberField IsDedekindDomain AutomorphicForm AutomorphicForm.TransversalMeasure in
open scoped TensorProduct TensorProduct.RightActions ENNReal in
theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (Sτ : Finset (HeightOneSpectrum (𝓞 K)))
    (τ : @Measure (AdeleRing (𝓞 L) L)ˣ (NumberField.Idele.ideleBorel L))
    (τfin : ∀ v : HeightOneSpectrum (𝓞 K), Measure (L ⊗[K] v.adicCompletion K)ˣ)
    (τarch : ∀ v : InfinitePlace K, Measure (∀ w : v.Extension L, w.1.Completion)ˣ)
    (πs : ∀ v : HeightOneSpectrum (𝓞 K), (L ⊗[K] v.adicCompletion K)ˣ)
    (hgood : ∀ v : HeightOneSpectrum (𝓞 K), v ∉ Sτ →
      ∃ μ : Measure (L ⊗[K] v.adicCompletion K)ˣ, μ.IsHaarMeasure ∧
        τfin v = (μ (AutomorphicForm.TransversalMeasure.integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ))⁻¹ •
          μ.restrict (AutomorphicForm.TransversalMeasure.integralUnits K L v : Set (L ⊗[K] v.adicCompletion K)ˣ))
    (hbad : ∀ v : HeightOneSpectrum (𝓞 K), v ∈ Sτ →
      ∃ μN : Measure (AutomorphicForm.TransversalMeasure.normOneUnits K L v), μN.IsHaarMeasure ∧
        τfin v = Measure.map (fun x => πs v * x) (Measure.map Subtype.val μN))
    (harch : ∀ v : InfinitePlace K,
      ∃ μN : Measure (AutomorphicForm.TransversalMeasure.archNormOneUnits K L v), μN.IsHaarMeasure ∧
        τarch v = Measure.map Subtype.val μN)
    (hfac : ∀ (Sf : Finset (HeightOneSpectrum (𝓞 K))), Sτ ⊆ Sf →
      ∀ (f : ∀ v : HeightOneSpectrum (𝓞 K), (L ⊗[K] v.adicCompletion K)ˣ → ℝ≥0∞)
        (g : ∀ v : InfinitePlace K, (∀ w : v.Extension L, w.1.Completion)ˣ → ℝ≥0∞),
        (∀ v ∈ Sf, Measurable (f v)) → (∀ v, Measurable (g v)) →
        ∫⁻ t, (∏ v : InfinitePlace K, g v (AutomorphicForm.TransversalMeasure.archSemiLocalIdele K L v t)) *
            (∏ v ∈ Sf, f v (AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t)) *
            Set.indicator {t | ∀ v : HeightOneSpectrum (𝓞 K), v ∉ Sf →
                AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t ∈
                  AutomorphicForm.TransversalMeasure.integralUnits K L v}
              (fun _ => (1 : ℝ≥0∞)) t ∂τ =
          (∏ v : InfinitePlace K, ∫⁻ x, g v x ∂(τarch v)) * ∏ v ∈ Sf, ∫⁻ x, f v x ∂(τfin v)) :

    ∃ τA : @Measure (InfiniteAdeleRing L)ˣ (borel (InfiniteAdeleRing L)ˣ),
      @SigmaFinite (InfiniteAdeleRing L)ˣ (borel (InfiniteAdeleRing L)ˣ) τA ∧
      (∀ g : ∀ v : InfinitePlace K, (∀ w : v.Extension L, w.1.Completion)ˣ → ℝ≥0∞, (∀ v, Measurable (g v)) →
        ∫⁻ y, ∏ v : InfinitePlace K, g v (AutomorphicForm.TransversalMeasure.archFibre K L v y) ∂τA =
          ∏ v : InfinitePlace K, ∫⁻ x, g v x ∂(τarch v)) ∧
      ∀ (Sf : Finset (HeightOneSpectrum (𝓞 K))), Sτ ⊆ Sf →
        ∀ (g : (InfiniteAdeleRing L)ˣ → ℝ≥0∞)
          (f : ∀ v : HeightOneSpectrum (𝓞 K), (L ⊗[K] v.adicCompletion K)ˣ → ℝ≥0∞),
          @Measurable _ _ (borel (InfiniteAdeleRing L)ˣ) _ g → (∀ v ∈ Sf, Measurable (f v)) →
          ∫⁻ t, g (Units.map (RingHom.fst (InfiniteAdeleRing L) (FiniteAdeleRing (𝓞 L) L)).toMonoidHom t) *
              (∏ v ∈ Sf, f v (AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t)) *
              Set.indicator {t | ∀ v : HeightOneSpectrum (𝓞 K), v ∉ Sf →
                  AutomorphicForm.TransversalMeasure.semiLocalIdele K L v t ∈
                    AutomorphicForm.TransversalMeasure.integralUnits K L v}
                (fun _ => (1 : ℝ≥0∞)) t ∂τ =
            (∫⁻ y, g y ∂τA) * ∏ v ∈ Sf, ∫⁻ x, f v x ∂(τfin v) :=
  TJ.main K L Sτ τ τfin τarch πs hgood hbad harch hfac
