module
public import Definitions.Def_ModularCurve_AtkinLehner
public import Theorems.Thm_ModularCurve_deg_qInftyPlaceBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_deg_cuspInftyBar

open ModularCurve AlgebraicCurve
open scoped Pointwise

theorem solution (N : ℕ) [NeZero N] :
    (cuspInftyBar N).deg = 1 :=
  ModularCurve.deg_qInftyPlaceBar (AlgebraicClosure ℚ) _
