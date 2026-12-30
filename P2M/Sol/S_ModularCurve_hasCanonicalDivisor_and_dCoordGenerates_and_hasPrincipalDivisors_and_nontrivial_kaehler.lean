module
public import Mathlib
public import Definitions.Def_ModularCurve_SSCarrier
public import Definitions.Def_ModularCurve_SSHeckeV2
public import Definitions.Def_ModularCurve_CharLSpecialFibrePic0CommutingFamilyBridge
public import Definitions.Def_AlgebraicCurve_WeilOfKaehler
public import Definitions.Def_AlgebraicCurve_CanonicalLocalResidueInstanceV2
public import Definitions.Def_ModularCurve_ModPFormFn
public import Definitions.Def_ModularCurve_X0ModL
public import Theorems.Thm_ModularCurve_essFiniteType_modularFunctionFieldFullC
public import Theorems.Thm_ModularCurve_modularFunctionFieldC_eq_modularFunctionFieldFullC
public import Theorems.Thm_AlgebraicCurve_hasCanonicalDivisor_of_isCurveOver
public import Theorems.Thm_AlgebraicCurve_dCoordGenerates_of_isCurveOver
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_hasCanonicalDivisor_and_dCoordGenerates_and_hasPrincipalDivisors_and_nontrivial_kaehler
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt
attribute [-simp] ModularCurve.coe_frobeniusModL ModularCurve.coe_frobeniusDegZeroPullbackModL ModularCurve.coe_frobeniusDegZeroPushforwardModL ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000
open AlgebraicCurve ModularCurve

theorem solution
    (p : ℕ) [Fact p.Prime] (K : Type) [Field K] [CharP K p] [IsAlgClosed K] (N : ℕ) [NeZero N] (hN : (N : K) ≠ 0)
    [AlgebraicCurve.IsCurveOver K ↥(modularFunctionFieldC K N)] :
    AlgebraicCurve.HasCanonicalDivisor (K := K) (F := ↥(modularFunctionFieldC K N)) ∧
    (∀ w : AlgebraicCurve.Place K ↥(modularFunctionFieldC K N), w.DCoordGenerates) ∧
    AlgebraicCurve.HasPrincipalDivisors K ↥(modularFunctionFieldC K N) ∧
    Nontrivial (Ω[↥(modularFunctionFieldC K N)⁄K]) := by
  have hpN : ¬ p ∣ N := fun h => hN ((CharP.cast_eq_zero_iff K p N).mpr h)
  haveI : Algebra.EssFiniteType K ↥(modularFunctionFieldC K N) := by
    rw [ModularCurve.modularFunctionFieldC_eq_modularFunctionFieldFullC K p N hpN]
    exact ModularCurve.essFiniteType_modularFunctionFieldFullC K N
  exact ⟨AlgebraicCurve.hasCanonicalDivisor_of_isCurveOver, AlgebraicCurve.dCoordGenerates_of_isCurveOver,
    IsCurveOver.hasPrincipalDivisors, inferInstance⟩
