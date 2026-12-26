module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_AutomorphicForm_FormalBaseChange
public import Definitions.Def_NumberField_PrincipalLevel
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_LanglandsTunnell_ConverseData
public import Definitions.Def_LocalLanglands_HeckeCosetLocal
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_TwistedNormClasses
public import Definitions.Def_AdelicDock_LocalEmbedding
public import Definitions.Def_AutomorphicForm_GL2ConjugacyCells
public import Definitions.Def_AutomorphicForm_TruncationOperator
public import Definitions.Def_AutomorphicForm_TwistedAdelicKernel
public import Definitions.Def_NumberField_AdelicHeight
public import Definitions.Def_AutomorphicForm_WeylIntertwining
public import Definitions.Def_HaarQuotient
public import Definitions.Def_AutomorphicForm_BaseChangePlaces
public import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
public import Theorems.Thm_M4aHerbrand_GenuineDescent_isClosedEmbedding_unitsMap_genuineBaseChange
public import Theorems.Thm_NumberField_TateGlobal_ideleNorm_idelesBaseChange
public import Theorems.Thm_M4aHerbrand_GenuineDescent_injective_beta_and_fixed_iff_and_h90_and_prod_unitsAct_eq_idelicNorm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_continuous_injective_norm_pow_principal_range_eq_fixed_unitsMap_genuineBaseChange
attribute [-instance] instMeasurableSpaceRestrictedProduct_definitions instBorelSpaceRestrictedProduct_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions MeasureTheory.instMeasurableNegSubtypeMemAddSubgroup_definitions MeasureTheory.instMeasurableMulSubtypeMemSubgroup_definitions MeasureTheory.instMeasurableMul₂SubtypeMemSubgroup_definitions MeasureTheory.instMeasurableMul₂SubtypeMemAddSubgroup_definitions MeasureTheory.instMeasurableAddSubtypeMemAddSubgroup_definitions MeasureTheory.instMeasurableInvSubtypeMemSubgroup_definitions
attribute [-simp] ContinuousAddEquiv.preimage_mulLeft_smul ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open IsDedekindDomain
open scoped TensorProduct Pointwise ComplexConjugate

attribute [local instance] NumberField.AdelicHaar.glBorel

open scoped TensorProduct.RightActions
open LanglandsTunnell.CubicInduction (diagUnits2)

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L]
    (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ) :
    Continuous (Units.map (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β.toMonoidHom) ∧
    Function.Injective (Units.map (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β.toMonoidHom) ∧
    (∀ a : (AdeleRing (𝓞 K) K)ˣ,
      NumberField.TateGlobal.ideleNorm L ((Units.map (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β.toMonoidHom) a) =
        NumberField.TateGlobal.ideleNorm K a ^ Module.finrank K L) ∧
    (∀ k : Kˣ, (Units.map (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β.toMonoidHom) (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) k) =
      Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) (Units.map (algebraMap K L : K →* L) k)) ∧
    (∀ b : (AdeleRing (𝓞 L) L)ˣ, D.unitsAct σ b = b ↔ b ∈ Set.range (Units.map (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β.toMonoidHom)) := by
  have hce := M4aHerbrand.GenuineDescent.isClosedEmbedding_unitsMap_genuineBaseChange K L
  refine ⟨hce.continuous, hce.injective, ?_, ?_, ?_⟩
  ·
    intro a
    exact NumberField.TateGlobal.ideleNorm_idelesBaseChange K L a
  ·
    intro k
    apply Units.ext
    simp only [Units.coe_map, MonoidHom.coe_coe]
    exact (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β_compat (k : K)
  ·
    intro b
    obtain ⟨-, hfix, -, -⟩ :=
      M4aHerbrand.GenuineDescent.injective_beta_and_fixed_iff_and_h90_and_prod_unitsAct_eq_idelicNorm K L D
    have hrange : b ∈ Set.range (Units.map (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β.toMonoidHom) ↔
        b ∈ (Units.map (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β.toMonoidHom).range :=
      ⟨fun ⟨x, hx⟩ => ⟨x, hx⟩, fun ⟨x, hx⟩ => ⟨x, hx⟩⟩
    rw [hrange, ← hfix b]
    constructor
    · intro hb τ
      have key : Subgroup.zpowers σ ≤
          (MulAction.stabilizer (Equiv.Perm (AdeleRing (𝓞 L) L)ˣ) b).comap (MonoidHom.comp (MulAut.toPerm (AdeleRing (𝓞 L) L)ˣ) D.unitsAct) := by
        rw [Subgroup.zpowers_le, Subgroup.mem_comap, MulAction.mem_stabilizer_iff, Equiv.Perm.smul_def]
        exact hb
      have hτ := key (hgen τ)
      rw [Subgroup.mem_comap, MulAction.mem_stabilizer_iff, Equiv.Perm.smul_def] at hτ
      exact hτ
    · intro h
      exact h σ
