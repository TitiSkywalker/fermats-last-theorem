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
public import Definitions.Def_AutomorphicForm_WeightedOrbitalRelation
public import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_idelicNorm_det_centralScalar_mul_baseChangeGL_inv_mul_mul_sigmaGL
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

open scoped TensorProduct.RightActions
open LanglandsTunnell.CubicInduction (diagUnits2)

theorem AutomorphicForm.idelicNorm_det_centralScalar_mul_baseChangeGL_inv_mul_mul_sigmaGL
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [FiniteDimensional K L] (σ : L ≃ₐ[K] L)
    (w : (AdeleRing (𝓞 L) L)ˣ) (δ x : GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K)) :
    (M4aHerbrand.GenuineDescent.genuineBaseChange K L).idelicNorm
        (Matrix.GeneralLinearGroup.det
          (AutomorphicForm.centralScalar (𝓞 L) L w *
            AutomorphicForm.baseChangeGL K L (x⁻¹ * δ * AutomorphicForm.sigmaGL K L (AdeleRing (𝓞 K) K) σ x))) =
      (M4aHerbrand.GenuineDescent.genuineBaseChange K L).idelicNorm w ^ 2 *
        (M4aHerbrand.GenuineDescent.genuineBaseChange K L).idelicNorm
          (Matrix.GeneralLinearGroup.det (AutomorphicForm.baseChangeGL K L δ)) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_idelicNorm_det_centralScalar_mul_baseChangeGL_inv_mul_mul_sigmaGL.solution
