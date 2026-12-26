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

public import Definitions.Def_TwistedUnipotentTerm_SemiLocalOrbitalVocab
public import Definitions.Def_AutomorphicForm_TwistedCuspKernel
public import Definitions.Def_AutomorphicForm_AdelicMaximalCompact
public import Definitions.Def_NumberField_IdeleProductMeasure
public import Definitions.Def_AutomorphicForm_TransversalMeasure
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_TwistedBruhat_exists_isCompact_forall_mem_of_mem_smul_normOneUnits_of_congr_mul_inv_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open IsDedekindDomain
open AutomorphicForm
open scoped TensorProduct Pointwise ComplexConjugate

attribute [local instance] NumberField.AdelicHaar.glBorel

open AutomorphicForm.AdelicTracePushforward
open scoped ENNReal
open scoped TensorProduct.RightActions in
attribute [local instance] AutomorphicForm.TransversalMeasure.semiLocalUnitsBorel
  AutomorphicForm.TransversalMeasure.archUnitsBorel in

theorem AutomorphicForm.TwistedBruhat.exists_isCompact_forall_mem_of_mem_smul_normOneUnits_of_congr_mul_inv_mem
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]
    (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (v : HeightOneSpectrum (𝓞 K)) (π : (L ⊗[K] v.adicCompletion K)ˣ)
    (C : Set (L ⊗[K] v.adicCompletion K)ˣ) (hC : IsCompact C) :
    ∃ B : Set (L ⊗[K] v.adicCompletion K)ˣ, IsCompact B ∧
      ∀ x : (L ⊗[K] v.adicCompletion K)ˣ,
        π⁻¹ * x ∈ AutomorphicForm.TransversalMeasure.normOneUnits K L v →
        Units.mapEquiv (Algebra.TensorProduct.congr σ
            (AlgEquiv.refl : v.adicCompletion K ≃ₐ[K] v.adicCompletion K)).toMulEquiv x * x⁻¹ ∈ C →
        x ∈ B := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_TwistedBruhat_exists_isCompact_forall_mem_of_mem_smul_normOneUnits_of_congr_mul_inv_mem.solution
