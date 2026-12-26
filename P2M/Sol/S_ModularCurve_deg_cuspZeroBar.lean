module
public import Definitions.Def_ModularCurve_CuspidalClass
public import Theorems.Thm_ModularCurve_deg_cuspInftyBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_deg_cuspZeroBar

open ModularCurve AlgebraicCurve
open scoped Pointwise

theorem solution (N : ℕ) [NeZero N] :
    (cuspZeroBar N).deg = 1 := by
  rw [cuspZeroBar_def, Place.deg_smul]
  exact ModularCurve.deg_cuspInftyBar N
