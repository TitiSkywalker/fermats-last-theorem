module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_EtaQuotient
public import Definitions.Def_ModularCurve_TateFormal
public import Definitions.Def_ModularCurve_JqCoeff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

open scoped MatrixGroups

namespace ModularCurve

def shimuraConstant (p : ℕ) (v : (ZMod p)ˣ) : ℚ :=
  -((sharpIndex p : ℚ) * (p : ℚ) ^ 2) / 12 +
    (∑ h ∈ (Finset.Ico 1 p).filter
        (fun h : ℕ => (h : ZMod p) ^ sharpIndex p = (v : ZMod p) ^ sharpIndex p),
      (h : ℚ) * ((p : ℚ) - (h : ℚ))) / 2

def shimuraPeriodSeries (p : ℕ) (v : (ZMod p)ˣ) : PowerSeries ℚ :=
  PowerSeries.mk fun n =>
    if n = 0 then shimuraConstant p v
    else 2 * (p : ℚ) *
      ∑ d ∈ n.divisors.filter
        (fun d : ℕ => (d : ZMod p) ^ sharpIndex p = (v : ZMod p) ^ sharpIndex p), (d : ℚ)

def shimuraGenNum (p : ℕ) (v : (ZMod p)ˣ) : PowerSeries ℚ :=
  (eisenstein4 * eisenstein6 * dedekindEtaUnitInv).map (Int.castRingHom ℚ) *
    shimuraPeriodSeries p v

def shimuraGenSeries (p : ℕ) (v : (ZMod p)ˣ) : LaurentSeries ℚ :=
  HahnSeries.single (-1 : ℤ) (-(1 / 2592) : ℚ) *
    HahnSeries.ofPowerSeries ℤ ℚ (shimuraGenNum p v)

section FunctionField

variable (p : ℕ)

def shimuraFunctionField : IntermediateField ℚ (LaurentSeries ℚ) :=
  IntermediateField.adjoin ℚ (divisorExpansions p ∪ Set.range (shimuraGenSeries p))

theorem modularFunctionFieldFull_le_shimuraFunctionField :
    modularFunctionFieldFull p ≤ shimuraFunctionField p := by
  rw [modularFunctionFieldFull, shimuraFunctionField]
  exact IntermediateField.adjoin.mono ℚ _ _ Set.subset_union_left

end FunctionField

end ModularCurve

end
