module
public import Mathlib
public import Definitions.Def_CohCarrier_Level
public import Definitions.Def_ModularCurve_PeriodMap
public import P2M.Util
public import P2M.Sol.S_CohCarrier_heckeT_mem_parabolicHoms
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] CohCarrier.HeckeData.V_isScalarTower CohCarrier.HeckeData.opSubalgebra_isMulCommutative CohCarrier.HeckeData.mTheta_isPrime
attribute [-simp] CohCarrier.Gen.dia.sizeOf_spec CohCarrier.Gen.U.injEq CohCarrier.Gen.T.sizeOf_spec CohCarrier.Gen.U.sizeOf_spec CohCarrier.Gen.T.injEq CohCarrier.Gen.dia.injEq CohCarrier.HeckeData.mk.sizeOf_spec CohCarrier.HeckeData.opAlgHom_X CohCarrier.HeckeData.toMLₒ_apply CohCarrier.HeckeData.mk.injEq

set_option autoImplicit false

theorem CohCarrier.heckeT_mem_parabolicHoms (M : ℕ) (H : Subgroup (ZMod M)ˣ) (A : Type*) [AddCommGroup A]
    (ℓ : ℕ) [NeZero ℓ] (φ : CohCarrier.H1 M H A)
    (hφ : φ ∈ ModularCurve.Period.parabolicHoms ℤ (CohCarrier.GammaH M H) A) :
    CohCarrier.heckeT M H ℓ A φ ∈ ModularCurve.Period.parabolicHoms ℤ (CohCarrier.GammaH M H) A := by p2m_exact_reverting @_root_.P2MW.S_CohCarrier_heckeT_mem_parabolicHoms.solution
