module

public import Definitions.Def_NumberField_AdelicLevel
public import Definitions.Def_AutomorphicForm_ArchType
public import Definitions.Def_AdelicDock_LocalEmbedding
public import P2M.Sol.S_NumberField_AdeleRing_secondCountableTopology_generalLinearGroup_finTwo
public import Definitions.Def_Mathlib_LinearAlgebra_Countable
public import Definitions.Def_Mathlib_Order_Filter_Cofinite
public import Definitions.Def_Mathlib_Topology_Algebra_ContinuousMonoidHom
public import Definitions.Def_Mathlib_Topology_Algebra_Group_Units
public import Definitions.Def_Mathlib_Topology_Algebra_Module_Quotient
public import Definitions.Def_Mathlib_Topology_Algebra_RestrictedProduct_Basic
public import Definitions.Def_Mathlib_Topology_Bases
public import Theorems.Thm_NumberField_AdelicHaar_exists_map_adelicGLHaar_eq_smul_prod
public import Theorems.Thm_NumberField_AdelicHaar_isMulRightInvariant_adelicGLHaar
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NumberField_AdelicHaar_isMulRightInvariant_of_isHaarMeasure_generalLinearGroup_infiniteAdeleRing
attribute [-instance] instCountableOfNumberField_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions
attribute [-simp] ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply RingEquiv.restrictedProductCongr_symm_apply RingEquiv.restrictedProductCongrRight_apply MulEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductProd_symm_apply_coe Equiv.restrictedProductCongrRight_apply AddEquiv.restrictedProductCongr_apply Equiv.restrictedProductCongrLeft'_symm_apply_apply Equiv.restrictedProductCongr_apply_apply Equiv.restrictedProductCongrLeft_apply_apply RestrictedProduct.flatten_equiv'_apply AddEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductCongr_symm_apply Equiv.restrictedProductCongrRight_symm_apply RestrictedProduct.flatten_equiv'_symm_apply AddEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductCongrLeft'_apply RestrictedProduct.flatten_apply RingEquiv.restrictedProductCongr_apply_apply RingEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductProd_apply RestrictedProduct.flatten_equiv_apply RestrictedProduct.flatten_equiv_symm_apply LinearEquiv.restrictedProductCongrLeft'_apply RestrictedProduct.not_mem_support RestrictedProduct.mem_structureSubring_iff RestrictedProduct.not_mem_mulSupport RestrictedProduct.support_neg RestrictedProduct.mem_indexSupport_iff RestrictedProduct.mulSupport_inv RestrictedProduct.mapAlongLinearMap_apply

set_option autoImplicit false

open NumberField IsDedekindDomain MeasureTheory NumberField.AdelicLevel NumberField.AdelicHaar
open scoped NNReal

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel
  NumberField.AdelicHaar.isHaarMeasure_adelicGLHaar

theorem solution
    (K : Type) [Field K] [NumberField K]
    [MeasurableSpace (GL (Fin 2) (InfiniteAdeleRing K))] [BorelSpace (GL (Fin 2) (InfiniteAdeleRing K))]
    (μa : Measure (GL (Fin 2) (InfiniteAdeleRing K))) [μa.IsHaarMeasure] [μa.Regular] :
    μa.IsMulRightInvariant := by
  classical

  haveI : LocallyCompactSpace (Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) :=
    inferInstanceAs (LocallyCompactSpace (Fin 2 → Fin 2 → FiniteAdeleRing (𝓞 K) K))
  haveI : LocallyCompactSpace (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) := inferInstance
  letI mF : MeasurableSpace (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) := borel _
  haveI : BorelSpace (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) := ⟨rfl⟩
  set μf : Measure (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) := Measure.haar with hμf
  haveI : μf.Regular := by rw [hμf]; infer_instance

  obtain ⟨c, hc, hmap⟩ := NumberField.AdelicHaar.exists_map_adelicGLHaar_eq_smul_prod (Fin 2) K μa μf
  haveI hR : (adelicGLHaar (Fin 2) (𝓞 K) K).IsMulRightInvariant := NumberField.AdelicHaar.isMulRightInvariant_adelicGLHaar K

  set B : Set (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) := (finiteLevelZero (𝓞 K) K ⊤ : Set (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K))) with hB
  have hBo : IsOpen B := isOpen_finiteLevelZero (𝓞 K) K (by simp)
  have hBc : IsCompact B := isCompact_finiteLevelZero (𝓞 K) K ⊤
  have hBm : MeasurableSet B := hBo.measurableSet
  have hB0 : μf B ≠ 0 := (hBo.measure_pos μf ⟨1, one_mem _⟩).ne'
  have hBt : μf B ≠ ⊤ := hBc.measure_lt_top.ne

  set π : GL (Fin 2) (AdeleRing (𝓞 K) K) → GL (Fin 2) (InfiniteAdeleRing K) × GL (Fin 2) (FiniteAdeleRing (𝓞 K) K) := fun x =>
    (Matrix.GeneralLinearGroup.map (adeleArch (𝓞 K) K) x, Matrix.GeneralLinearGroup.map (adeleFin (𝓞 K) K) x) with hπ
  have hπm : Measurable π := (continuous_glArch (𝓞 K) K).measurable.prodMk (continuous_glFin (𝓞 K) K).measurable

  haveI : SecondCountableTopology (GL (Fin 2) (AdeleRing (𝓞 K) K)) := NumberField.AdeleRing.secondCountableTopology_generalLinearGroup_finTwo K
  have hcontFE : Continuous (AdelicDock.finEmbed (𝓞 K) K) := by
    refine Units.continuous_iff.mpr ⟨continuous_matrix fun i j => ?_, continuous_matrix fun i j => ?_⟩
    · show Continuous fun g : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K) => AdelicDock.finMat (𝓞 K) K g i j
      exact continuous_const.prodMk (Units.continuous_val.matrix_elem i j)
    · show Continuous fun g : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K) =>
        AdelicDock.finMat (𝓞 K) K ((g⁻¹ : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) : Matrix _ _ _) i j
      exact continuous_const.prodMk (Units.continuous_coe_inv.matrix_elem i j)
  have hind : Topology.IsInducing (AdelicDock.finEmbed (𝓞 K) K) := by
    refine Topology.IsInducing.of_comp hcontFE (continuous_glFin (𝓞 K) K) ?_
    have : (glFin (𝓞 K) K) ∘ (AdelicDock.finEmbed (𝓞 K) K) = id := funext fun g => AdelicDock.glFin_finEmbed (𝓞 K) K g
    rw [this]; exact Topology.IsInducing.id
  haveI : SecondCountableTopology (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) := hind.secondCountableTopology
  haveI : SFinite μf := inferInstance
  have hrect : ∀ A : Set (GL (Fin 2) (InfiniteAdeleRing K)), MeasurableSet A →
      adelicGLHaar (Fin 2) (𝓞 K) K (π ⁻¹' (A ×ˢ B)) = (c : ENNReal) * (μa A * μf B) := by
    intro A hA
    rw [← Measure.map_apply hπm (hA.prod hBm), hmap, Measure.smul_apply, Measure.prod_prod, ENNReal.smul_def,
      smul_eq_mul]
  refine ⟨fun a => Measure.ext fun A hA => ?_⟩
  rw [Measure.map_apply (measurable_mul_const a) hA]

  have hpre : π ⁻¹' (((· * a) ⁻¹' A) ×ˢ B)
      = (· * AutomorphicForm.adelicArchGLIncl K a) ⁻¹' (π ⁻¹' (A ×ˢ B)) := by
    ext y
    simp only [Set.mem_preimage, Set.mem_prod, hπ, map_mul]
    show (glArch (𝓞 K) K y * a ∈ A ∧ glFin (𝓞 K) K y ∈ B) ↔
      (glArch (𝓞 K) K y * glArch (𝓞 K) K (AutomorphicForm.adelicArchGLIncl K a) ∈ A ∧
        glFin (𝓞 K) K y * glFin (𝓞 K) K (AutomorphicForm.adelicArchGLIncl K a) ∈ B)
    rw [AutomorphicForm.glArch_adelicArchGLIncl, AutomorphicForm.glFin_adelicArchGLIncl, mul_one]
  have key : (c : ENNReal) * (μa ((· * a) ⁻¹' A) * μf B) = (c : ENNReal) * (μa A * μf B) := by
    rw [← hrect _ ((measurable_mul_const a) hA), ← hrect A hA, hpre, measure_preimage_mul_right]
  have hc0 : (c : ENNReal) ≠ 0 := by exact_mod_cast hc.ne'
  have h1 := (ENNReal.mul_right_inj hc0 ENNReal.coe_ne_top).mp key
  exact (ENNReal.mul_left_inj hB0 hBt).mp h1

end S_NumberField_AdelicHaar_isMulRightInvariant_of_isHaarMeasure_generalLinearGroup_infiniteAdeleRing
end P2MW
end

-- merged from Theorems/Thm_NumberField_AdelicHaar_isMulRightInvariant_of_isHaarMeasure_generalLinearGroup_infiniteAdeleRing.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instCountableOfNumberField_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions
attribute [-simp] AutomorphicForm.CarrierPins.mk.injEq AutomorphicForm.CarrierPins.mk.sizeOf_spec AdelicDock.coe_finEmbed AdelicDock.splice_apply_self AdelicDock.coe_localEmbed ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply RingEquiv.restrictedProductCongr_symm_apply RingEquiv.restrictedProductCongrRight_apply MulEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductProd_symm_apply_coe Equiv.restrictedProductCongrRight_apply AddEquiv.restrictedProductCongr_apply Equiv.restrictedProductCongrLeft'_symm_apply_apply Equiv.restrictedProductCongr_apply_apply Equiv.restrictedProductCongrLeft_apply_apply RestrictedProduct.flatten_equiv'_apply AddEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductCongr_symm_apply Equiv.restrictedProductCongrRight_symm_apply RestrictedProduct.flatten_equiv'_symm_apply AddEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductCongrLeft'_apply RestrictedProduct.flatten_apply RingEquiv.restrictedProductCongr_apply_apply RingEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductProd_apply RestrictedProduct.flatten_equiv_apply RestrictedProduct.flatten_equiv_symm_apply LinearEquiv.restrictedProductCongrLeft'_apply RestrictedProduct.not_mem_support RestrictedProduct.mem_structureSubring_iff RestrictedProduct.not_mem_mulSupport RestrictedProduct.support_neg
attribute [-simp] RestrictedProduct.mem_indexSupport_iff RestrictedProduct.mulSupport_inv RestrictedProduct.mapAlongLinearMap_apply

set_option autoImplicit false

open NumberField IsDedekindDomain MeasureTheory NumberField.AdelicLevel NumberField.AdelicHaar
open scoped NNReal

theorem NumberField.AdelicHaar.isMulRightInvariant_of_isHaarMeasure_generalLinearGroup_infiniteAdeleRing
    (K : Type) [Field K] [NumberField K]
    [MeasurableSpace (GL (Fin 2) (InfiniteAdeleRing K))] [BorelSpace (GL (Fin 2) (InfiniteAdeleRing K))]
    (μa : Measure (GL (Fin 2) (InfiniteAdeleRing K))) [μa.IsHaarMeasure] [μa.Regular] :
    μa.IsMulRightInvariant := by p2m_exact_reverting @_root_.P2MW.S_NumberField_AdelicHaar_isMulRightInvariant_of_isHaarMeasure_generalLinearGroup_infiniteAdeleRing.solution

end
