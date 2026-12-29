module
public import Definitions.Def_ModularCurve_ArithmeticGalois
public import Theorems.Thm_ModularCurve_laurentBaseChange_mono
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_modularFunctionFieldBar_le

open ModularCurve AlgebraicCurve IntermediateField HahnSeries

theorem solution (N : ℕ) [NeZero N] {M : ℕ} [NeZero M] (h : N ∣ M) : ModularCurve.modularFunctionFieldBar N ≤ ModularCurve.modularFunctionFieldBar M :=
  laurentBaseChange_mono _ (full_degeneracy_le h)
