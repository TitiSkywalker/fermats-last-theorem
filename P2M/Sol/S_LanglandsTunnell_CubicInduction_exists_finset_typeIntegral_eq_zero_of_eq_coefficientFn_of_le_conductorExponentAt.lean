module
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_AutomorphicForm_SmoothingKernel
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_isOpen_forall_apply_mul_iotaGL_mul_eq
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_forall_apply_iotaGL_mul_eq_zero_of_lt_neg
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_fst
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_snd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_finset_typeIntegral_eq_zero_of_eq_coefficientFn_of_le_conductorExponentAt
attribute [-instance] instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instCountableOfNumberField_definitions
attribute [-simp] LanglandsTunnell.CubicInduction.translateRepStep_apply_coe LanglandsTunnell.CubicInduction.translateFn_apply

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory LanglandsTunnell.TateLocal NumberField.TateGlobal UnramifiedWhittaker LanglandsTunnell.Converse

open scoped nonZeroDivisors

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "TateLocal.HasConductorExponentAt"
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "principalSeries3 coefficientFn IsWhittakerFunctional3 isGL3PsiWhittakerFn_coefficientFn IsGL3PsiWhittakerFn transposeInv3 embedMat2 iotaGL coe_iotaGL LocalGL3 diagUnitGL2 longWeyl3 dualWhittakerFn3 dualWhittakerFn3_apply exists_isOpen_forall_apply_mul_iotaGL_mul_eq exists_forall_apply_iotaGL_mul_eq_zero_of_lt_neg exists_forall_typeIntegral_eq_zero_of_le_fst exists_forall_typeIntegral_eq_zero_of_le_snd"
namespace BetaFinPSAsm
p2m_open "LanglandsTunnell.CubicInduction LanglandsTunnell"

section TransposeInv

open scoped Matrix

variable {F : Type*} [Field F]

private theorem coe_transposeInv3 (g : GL (Fin 3) F) :
    ((transposeInv3 g : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) =
      ((g⁻¹ : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F)ᵀ :=
  rfl

private theorem transposeInv3_mul (g h : GL (Fin 3) F) :
    transposeInv3 (g * h) = transposeInv3 g * transposeInv3 h :=
  Units.ext (by simp only [Units.val_mul, coe_transposeInv3, mul_inv_rev, Matrix.transpose_mul])

private theorem embedMat2_transpose (M : Matrix (Fin 2) (Fin 2) F) : (embedMat2 M)ᵀ = embedMat2 Mᵀ := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [embedMat2]

private theorem transposeInv3_iotaGL (m : GL (Fin 2) F) :
    transposeInv3 (iotaGL m) = iotaGL (transposeInvN (Fin 2) m) :=
  Units.ext (by rw [coe_transposeInv3, ← map_inv, coe_iotaGL, coe_iotaGL, coe_transposeInvN, embedMat2_transpose])

end TransposeInv

end LanglandsTunnell.CubicInduction.BetaFinPSAsm

