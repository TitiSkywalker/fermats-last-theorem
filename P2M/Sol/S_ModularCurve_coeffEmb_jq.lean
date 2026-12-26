module
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_LaurentCoeff
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_coeffEmb_jq

noncomputable section
open HahnSeries

namespace ModularCurve p2m_export "ModularCurve" "jqModC jqNModC jqModC_rat map_jqModC qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd jq jqN coeffMap coeffEmb" namespace CharLRows end ModularCurve.CharLRows
p2m_open_scoped "ModularCurve" in
theorem ModularCurve.CharLRows.coeffEmb_jq (L : Type*) [Field L] [Algebra ℚ L] : coeffEmb L jq = jqModC L := by
  rw [← jqModC_rat]
  exact map_jqModC (algebraMap ℚ L)

end

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_coeffEmb_jq.ModularCurve in
theorem solution (L : Type*) [Field L] [Algebra ℚ L] :
    coeffEmb L jq = jqModC L :=
  CharLRows.coeffEmb_jq L
