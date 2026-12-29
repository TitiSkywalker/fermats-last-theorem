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
public import P2M.Sol.S_AutomorphicForm_TwistedBruhat_exists_isCompact_forall_mem_of_mem_archNormOneUnits_of_placeEquivAlg_congr_mul_inv_mem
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

open scoped NumberField.LiesOver in
attribute [local instance] M4aHerbrand.ArchSemilocal.extLiesOver in

theorem AutomorphicForm.TwistedBruhat.exists_isCompact_forall_mem_of_mem_archNormOneUnits_of_placeEquivAlg_congr_mul_inv_mem
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]
    (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (v : InfinitePlace K)
    (C : Set ((w : v.Extension L) → w.1.Completion)ˣ) (hC : IsCompact C) :
    ∃ B : Set ((w : v.Extension L) → w.1.Completion)ˣ, IsCompact B ∧
      ∀ x : ((w : v.Extension L) → w.1.Completion)ˣ,
        x ∈ AutomorphicForm.TransversalMeasure.archNormOneUnits K L v →
        M4aHerbrand.ArchSemilocal.placeEquivAlg (K := K) (L := L) v
            ((Algebra.TensorProduct.congr (AlgEquiv.refl : v.Completion ≃ₐ[v.Completion] v.Completion) σ)
              ((M4aHerbrand.ArchSemilocal.placeEquivAlg (K := K) (L := L) v).symm
                ((x : ((w : v.Extension L) → w.1.Completion)ˣ) : (w : v.Extension L) → w.1.Completion))) *
          (((x⁻¹ : ((w : v.Extension L) → w.1.Completion)ˣ)) : (w : v.Extension L) → w.1.Completion) ∈
          (Units.val : ((w : v.Extension L) → w.1.Completion)ˣ → ((w : v.Extension L) → w.1.Completion)) '' C →
        x ∈ B := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_TwistedBruhat_exists_isCompact_forall_mem_of_mem_archNormOneUnits_of_placeEquivAlg_congr_mul_inv_mem.solution
