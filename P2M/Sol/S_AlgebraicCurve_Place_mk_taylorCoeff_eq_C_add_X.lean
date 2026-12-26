module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_PlaceTaylorCoeff
public import Definitions.Def_AlgebraicCurve_PlaceEvaluationAlgebra
public import Definitions.Def_AlgebraicCurve_Repartitions
public import Theorems.Thm_AlgebraicCurve_Place_taylorCoeff_succ_eq_taylorCoeff_taylorRem_one
public import Theorems.Thm_AlgebraicCurve_Place_taylorCoeff_algebraMap
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_Place_mk_taylorCoeff_eq_C_add_X

set_option autoImplicit false

open AlgebraicCurve AlgebraicCurve.Place Polynomial

namespace P2MG2
open AlgebraicCurve AlgebraicCurve.Place Polynomial
variable {K F : Type*} [Field K] [Field F] [Algebra K F]

end P2MG2

open P2MG2 in
theorem solution
    {K F : Type*} [Field K] [Field F] [Algebra K F]
    (v : Place K F) (hv : v.IsRational) {z : F} (hz : z ∈ v.toValuationSubring)
    (ht : v.ord (z - algebraMap K F (v.evalAt z)) = 1) :
    (PowerSeries.mk fun n => taylorCoeff v (z - algebraMap K F (v.evalAt z)) n z)
      = PowerSeries.C (v.evalAt z) + PowerSeries.X := by
  set t : F := z - algebraMap K F (v.evalAt z) with htdef
  have ht0 : t ≠ 0 := by rintro h; rw [h] at ht; simp at ht
  have h1 : taylorRem v t z 1 = 1 := by
    show (taylorRem v t z 0 - _) * t⁻¹ = 1
    rw [taylorRem_zero, ← htdef, mul_inv_cancel₀ ht0]
  ext n
  rw [PowerSeries.coeff_mk, map_add, PowerSeries.coeff_C, PowerSeries.coeff_X]
  rcases n with _ | n
  · simp [taylorCoeff_zero]
  · rw [taylorCoeff_succ_eq_taylorCoeff_taylorRem_one, h1, ← map_one (algebraMap K F),
      taylorCoeff_algebraMap]
    rcases n with _ | n
    · simp
    · rw [if_neg (Nat.succ_ne_zero _), if_neg (Nat.succ_ne_zero _), if_neg (by omega), add_zero]
