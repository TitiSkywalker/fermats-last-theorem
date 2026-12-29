module
public import Definitions.Def_ModularCurve_QAdicPlace
public import Theorems.Thm_ModularCurve_deg_qInftyPlaceRat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_deg_cuspInftyFull

open ModularCurve AlgebraicCurve

theorem solution (N : ℕ) [NeZero N] : (cuspInftyFull N).deg = 1 :=
  ModularCurve.deg_qInftyPlaceRat _
