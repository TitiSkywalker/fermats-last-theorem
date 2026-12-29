module
public import Mathlib
public import Definitions.Def_ModularCurve_QExpFrobeniusModL
public import Definitions.Def_ModularCurve_QExpCoeffSemilinearAut
public import Definitions.Def_ModularCurve_CoeffSemilinearAut
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_qExpFrobeniusModL_eq_inv_qExpArithFrobC_smul_pow

set_option autoImplicit false

open AlgebraicCurve
open scoped MatrixGroups

theorem solution
    (p : ℕ) [Fact p.Prime] (K : Type*) [Field K] [CharP K p] [PerfectField K] (Γ : Subgroup SL(2, ℤ))
    (f : ModularCurve.qExpFunctionFieldC K Γ) :
    ModularCurve.qExpFrobeniusModL K Γ p f = ((ModularCurve.qExpArithFrobC p K Γ)⁻¹ • f) ^ p := by
  apply Subtype.ext
  rw [ModularCurve.coe_qExpFrobeniusModL]
  change ModularCurve.qExpand K p (f : LaurentSeries K) =
    (((ModularCurve.qExpArithFrobC p K Γ)⁻¹ • f : ModularCurve.qExpFunctionFieldC K Γ) : LaurentSeries K) ^ p
  rw [ModularCurve.pow_char_eq_coeffMap_frobenius_qExpand p
      (((ModularCurve.qExpArithFrobC p K Γ)⁻¹ • f : ModularCurve.qExpFunctionFieldC K Γ) : LaurentSeries K),
    ModularCurve.coeffSemilinearAut.coeffMap_qExpand, ← ModularCurve.coe_qExpArithFrobC_smul, smul_inv_smul]

