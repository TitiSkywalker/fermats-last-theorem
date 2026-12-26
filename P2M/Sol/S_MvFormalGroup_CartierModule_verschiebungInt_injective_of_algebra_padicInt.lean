module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
public import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
public import Theorems.Thm_MvFormalGroup_CartierModule_curve_injective_of_algebra_padicInt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_MvFormalGroup_CartierModule_verschiebungInt_injective_of_algebra_padicInt
attribute [-instance] MvFormalGroup.instIsCommMapRingHom
attribute [-simp] MvFormalGroup.CartierModule.toPowerSeries_baseChangeEqFun MvFormalGroup.toPowerSeries_map_ringHom MvFormalGroup.CartierModule.toPowerSeries_baseChangeEq

set_option autoImplicit false

universe u

open MvPowerSeries in
theorem solution
    (p : ℕ) [Fact p.Prime] {R : Type u} [CommRing R] [Algebra ℤ_[p] R] {d : ℕ}
    (Φ : MvFormalGroup d R) [Φ.IsComm] :
    Function.Injective (MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ)) := by
  have hp : p ≠ 0 := (Fact.out : p.Prime).ne_zero
  intro f g hfg
  apply MvFormalGroup.CartierModule.curve_injective_of_algebra_padicInt p Φ
  funext j
  have h := congrArg (fun x => MvFormalGroup.CartierModule.curve x j) hfg
  simp only [MvFormalGroup.CartierModule.curve_verschiebungInt] at h

  ext n
  have hn := congrArg (PowerSeries.coeff (p * n)) h
  rwa [PowerSeries.coeff_expand_mul, PowerSeries.coeff_expand_mul] at hn

