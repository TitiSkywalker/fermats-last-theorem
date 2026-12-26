module
public import Mathlib
public import Definitions.Def_ModularCurve_QExpFrobeniusModL
public import Definitions.Def_ModularCurve_QExpCoeffSemilinearAut
public import Definitions.Def_ModularCurve_CoeffSemilinearAut
public import Theorems.Thm_AlgebraicCurve_Place_restrictAlong_eq_smul_of_forall_eq_inv_smul_pow
public import Theorems.Thm_ModularCurve_qExpFrobeniusModL_eq_inv_qExpArithFrobC_smul_pow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_qExpFrobeniusPlaceModL_eq_qExpArithFrobC_smul

set_option autoImplicit false

open AlgebraicCurve
open scoped MatrixGroups

theorem solution
    (p : ℕ) [Fact p.Prime] (K : Type*) [Field K] [CharP K p] [PerfectField K] (Γ : Subgroup SL(2, ℤ))
    (w : AlgebraicCurve.Place K (ModularCurve.qExpFunctionFieldC K Γ)) :
    ModularCurve.qExpFrobeniusPlaceModL K Γ p w = ModularCurve.qExpArithFrobC p K Γ • w :=
  AlgebraicCurve.Place.restrictAlong_eq_smul_of_forall_eq_inv_smul_pow p (Fact.out : p.Prime).ne_zero
    (ModularCurve.qExpArithFrobC p K Γ) (ModularCurve.qExpFrobeniusModL K Γ p)
    (ModularCurve.qExpFrobeniusModL_isIntegral K Γ p)
    (ModularCurve.qExpFrobeniusModL_eq_inv_qExpArithFrobC_smul_pow p K Γ) w

