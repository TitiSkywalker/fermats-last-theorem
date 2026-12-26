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
public import P2M.Util
public import P2M.Sol.S_NumberField_exists_forall_card_le_mul_prod_of_forall_norm_eq_one_of_abs_log_norm_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open IsDedekindDomain
open scoped TensorProduct Pointwise ComplexConjugate

attribute [local instance] NumberField.AdelicHaar.glBorel

attribute [local instance] NumberField.AdelicHaar.glBorel

open scoped TensorProduct.RightActions in

theorem NumberField.exists_forall_card_le_mul_prod_of_forall_norm_eq_one_of_abs_log_norm_le
    (K : Type) [Field K] [NumberField K] (S : Finset (HeightOneSpectrum (𝓞 K))) (cinf : ℝ) :
    ∃ C : ℝ, 0 ≤ C ∧
      ∀ (c : HeightOneSpectrum (𝓞 K) → ℝ), (∀ v, 0 ≤ c v) →
      ∀ (B : Finset K),
        (∀ x ∈ B, x ≠ 0 ∧
          (∀ v : HeightOneSpectrum (𝓞 K), v ∉ S → ‖(algebraMap K (v.adicCompletion K) x)‖ = 1) ∧
          (∀ v ∈ S, |Real.log ‖(algebraMap K (v.adicCompletion K) x)‖| ≤ c v) ∧
          (∀ w : NumberField.InfinitePlace K, |Real.log (w x)| ≤ cinf)) →
        (B.card : ℝ) ≤ C * ∏ v ∈ S, (1 + c v) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_exists_forall_card_le_mul_prod_of_forall_norm_eq_one_of_abs_log_norm_le.solution
