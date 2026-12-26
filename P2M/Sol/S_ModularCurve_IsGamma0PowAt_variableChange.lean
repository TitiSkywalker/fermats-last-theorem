module
public import Mathlib
public import Definitions.Def_ModularCurve_WeierstrassLevelCarrier
public import Definitions.Def_ModularCurve_WeierstrassLevelComponents
public import Definitions.Def_ModularCurve_WeierstrassGamma0Sqf
public import Definitions.Def_ModularCurve_WeierstrassGamma0Pow
public import Theorems.Thm_WeierstrassCurve_IsCyclicGenKernel_variableChange
public import Theorems.Thm_WeierstrassCurve_IsTwoKernel_variableChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_IsGamma0PowAt_variableChange

set_option autoImplicit false

universe u

open ModularCurve

theorem solution
    {T : Type u} [CommRing T] (W : WeierstrassCurve T) (C : WeierstrassCurve.VariableChange T) (p k : ℕ)
    (h : Polynomial T) (hh : ModularCurve.IsGamma0PowAt W p k h) :
    ModularCurve.IsGamma0PowAt (C • W) p k (ModularCurve.kernelVariableChangeDeg C (ModularCurve.gamma0PowDeg p k) h)  := by
  by_cases hpk : p ^ k = 2
  · rw [ModularCurve.isGamma0PowAt_of_pow_eq_two _ hpk] at hh
    rw [ModularCurve.isGamma0PowAt_of_pow_eq_two _ hpk, ModularCurve.gamma0PowDeg, if_pos hpk]
    exact WeierstrassCurve.IsTwoKernel.variableChange W C h hh
  · rw [ModularCurve.isGamma0PowAt_of_pow_ne_two _ hpk] at hh
    rw [ModularCurve.isGamma0PowAt_of_pow_ne_two _ hpk, ModularCurve.gamma0PowDeg, if_neg hpk]
    exact WeierstrassCurve.IsCyclicGenKernel.variableChange W C p k h hh
