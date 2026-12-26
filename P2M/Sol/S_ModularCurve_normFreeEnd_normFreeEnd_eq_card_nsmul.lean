module
public import Mathlib
public import Definitions.Def_ModularCurve_X1HeckeModule
public import Definitions.Def_ModularCurve_X1PrimitiveSpecializationAtP

public import Theorems.Thm_ModularCurve_sum_diamondOneBar_normFreeEnd_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_normFreeEnd_normFreeEnd_eq_card_nsmul

set_option autoImplicit false

open AlgebraicCurve ModularCurve

theorem solution
    (M p : ℕ) [NeZero M] [Fact p.Prime] (hpM : p ∣ M)
    (hIn : ModularCurve.HeckeDiamondInputsAll M) (x : JOne M) :
    normFreeEnd M (normFreeRepsAt M p) (normFreeEnd M (normFreeRepsAt M p) x) =
      (normFreeRepsAt M p).card • normFreeEnd M (normFreeRepsAt M p) x := by

  rw [normFreeEnd_apply M (normFreeRepsAt M p) (normFreeEnd M (normFreeRepsAt M p) x),
    (ModularCurve.sum_diamondOneBar_normFreeEnd_eq_zero M p hpM hIn x).1, sub_zero]
