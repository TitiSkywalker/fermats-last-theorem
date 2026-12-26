module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_mem_range_idelicNorm_of_isNormOf_centralScalar_of_odd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] LT.TwistedNorm.sigmaPartialNorm_zero LT.TwistedNorm.GL2.traceDetCompanion_apply_10 LT.TwistedNorm.GL2.traceDetCompanion_apply_00 LT.TwistedNorm.GL2.traceDetCompanion_apply_01 LT.TwistedNorm.GL2.traceDetCompanion_apply_11

set_option autoImplicit false

open NumberField
open scoped TensorProduct

theorem AutomorphicForm.mem_range_idelicNorm_of_isNormOf_centralScalar_of_odd
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L]
    (hodd : Odd (Module.finrank K L))
    (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (u : (AdeleRing (𝓞 K) K)ˣ)
    (h : ∃ δ : GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K),
      AutomorphicForm.IsNormOf K L (AdeleRing (𝓞 K) K) σ (AutomorphicForm.centralScalar (𝓞 K) K u) δ) :
    u ∈ (M4aHerbrand.GenuineDescent.genuineBaseChange K L).idelicNorm.range := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_mem_range_idelicNorm_of_isNormOf_centralScalar_of_odd.solution
