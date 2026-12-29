module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_exists_normString_scalar_eq_toTensorGL_centralScalar_of_mem_range_idelicNorm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] LT.TwistedNorm.sigmaPartialNorm_zero LT.TwistedNorm.GL2.traceDetCompanion_apply_10 LT.TwistedNorm.GL2.traceDetCompanion_apply_00 LT.TwistedNorm.GL2.traceDetCompanion_apply_01 LT.TwistedNorm.GL2.traceDetCompanion_apply_11

set_option autoImplicit false

open NumberField
open scoped TensorProduct

theorem AutomorphicForm.exists_normString_scalar_eq_toTensorGL_centralScalar_of_mem_range_idelicNorm
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L]
    (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (u : (AdeleRing (𝓞 K) K)ˣ)
    (hu : u ∈ Set.range (M4aHerbrand.GenuineDescent.genuineBaseChange K L).idelicNorm) :
    ∃ c : (L ⊗[K] AdeleRing (𝓞 K) K)ˣ,
      AutomorphicForm.normString K L (AdeleRing (𝓞 K) K) σ
          (Matrix.GeneralLinearGroup.scalar (Fin 2) c) =
        AutomorphicForm.toTensorGL K L (AdeleRing (𝓞 K) K)
          (AutomorphicForm.centralScalar (𝓞 K) K u) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_exists_normString_scalar_eq_toTensorGL_centralScalar_of_mem_range_idelicNorm.solution
