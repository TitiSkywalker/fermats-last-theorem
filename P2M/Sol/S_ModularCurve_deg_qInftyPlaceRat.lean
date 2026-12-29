module
public import Definitions.Def_ModularCurve_QAdicPlace
public import Theorems.Thm_ModularCurve_deg_of_toValuationSubring_eq_qIntegersBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_deg_qInftyPlaceRat

open ModularCurve AlgebraicCurve

theorem solution {F : IntermediateField ℚ (LaurentSeries ℚ)} (h : ∃ j : F, (qSeriesBar ℚ F j).order = -1) : (qInftyPlaceRat F h).deg = 1 :=
  ModularCurve.deg_of_toValuationSubring_eq_qIntegersBar h _ rfl
