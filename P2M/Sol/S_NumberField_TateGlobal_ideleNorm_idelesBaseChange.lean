module
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_AutomorphicForm_TransversalMeasure
public import Definitions.Def_AutomorphicForm_UnitFactorizableOfType
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Theorems.Thm_NumberField_distribHaarChar_idelicNorm_genuineBaseChange
public import Definitions.Def_Mathlib_MeasureTheory_Group_Action
public import Definitions.Def_Mathlib_MeasureTheory_Group_Measure
public import Definitions.Def_Mathlib_Order_Filter_Cofinite
public import Definitions.Def_Mathlib_Topology_Algebra_ContinuousMonoidHom
public import Definitions.Def_Mathlib_Topology_Algebra_Group_Units
public import Definitions.Def_Mathlib_Topology_Algebra_Module_Quotient
public import Definitions.Def_Mathlib_Topology_Bases
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NumberField_TateGlobal_ideleNorm_idelesBaseChange
attribute [-instance] instMeasurableSpaceRestrictedProduct_definitions instBorelSpaceRestrictedProduct_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions MeasureTheory.instMeasurableNegSubtypeMemAddSubgroup_definitions MeasureTheory.instMeasurableMulSubtypeMemSubgroup_definitions MeasureTheory.instMeasurableMul₂SubtypeMemSubgroup_definitions MeasureTheory.instMeasurableMul₂SubtypeMemAddSubgroup_definitions MeasureTheory.instMeasurableAddSubtypeMemAddSubgroup_definitions MeasureTheory.instMeasurableInvSubtypeMemSubgroup_definitions
attribute [-simp] ContinuousAddEquiv.preimage_mulLeft_smul ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply

set_option autoImplicit false

open NumberField

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L] (y : (AdeleRing (𝓞 K) K)ˣ) :
    NumberField.TateGlobal.ideleNorm L (AutomorphicForm.TransversalMeasure.idelesBaseChange K L y) =
      NumberField.TateGlobal.ideleNorm K y ^ Module.finrank K L := by
  classical
  haveI : Nontrivial (AdeleRing (𝓞 K) K) :=
    nontrivial_of_ne 0 1 (fun h => zero_ne_one (congrArg Prod.fst h))
  letI alg : Algebra (AdeleRing (𝓞 K) K) (AdeleRing (𝓞 L) L) :=
    (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β.toAlgebra
  haveI hfree : Module.Free (AdeleRing (𝓞 K) K) (AdeleRing (𝓞 L) L) :=
    Module.Free.of_equiv (M4aHerbrand.GenuineDescent.genuineBaseChange K L).tensorEquiv.toLinearEquiv
  have hrank : Module.finrank (AdeleRing (𝓞 K) K) (AdeleRing (𝓞 L) L) = Module.finrank K L := by
    rw [← (M4aHerbrand.GenuineDescent.genuineBaseChange K L).tensorEquiv.toLinearEquiv.finrank_eq,
      Module.finrank_baseChange]
  have hN : (M4aHerbrand.GenuineDescent.genuineBaseChange K L).idelicNorm
      (AutomorphicForm.TransversalMeasure.idelesBaseChange K L y) = y ^ Module.finrank K L := by
    apply Units.ext
    simp only [AutomorphicForm.TransversalMeasure.idelesBaseChange,
      Units.coe_map, MonoidHom.coe_coe, Units.val_pow_eq_pow_val, RingHom.toMonoidHom_eq_coe]
    show Algebra.norm (AdeleRing (𝓞 K) K) (algebraMap (AdeleRing (𝓞 K) K) (AdeleRing (𝓞 L) L) (y : AdeleRing (𝓞 K) K)) =
      (y : AdeleRing (𝓞 K) K) ^ Module.finrank K L
    rw [Algebra.norm_algebraMap, hrank]
  unfold NumberField.TateGlobal.ideleNorm
  rw [← NumberField.distribHaarChar_idelicNorm_genuineBaseChange K L, hN, map_pow]
  push_cast
  rfl
