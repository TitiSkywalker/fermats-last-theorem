module
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import Definitions.Def_LanglandsTunnell_CubicInduction_GlobalZeta31
public import Theorems.Thm_LanglandsTunnell_CubicInduction_eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
namespace P2MW.S_LanglandsTunnell_CubicInduction_apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "CubicInduction.principalSeries3 CubicInduction.upperUnipotent3 CubicInduction.iotaGL CubicInduction.LocalGL3 TateLocal.higherUnitsAt CubicInduction.diagUnitGL2 CubicInduction.lowerUnipotent21 CubicInduction.eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level"
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "diagonal3 diagonal3_coe halfModulus3 torusChar3 principalSeries3 apply_upperUnipotent3_mul_of_mem_principalSeries3 apply_diagonal3_mul_of_mem_principalSeries3 upperUnipotent3 upperUnipotent3_coe embedMat2 iotaGL coe_iotaGL iotaGL_unipotentGL2 LocalGL3 diagUnitGL2 diagUnits2 coe_diagUnits2 lowerUnipotent21 eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level"
namespace ClosedCell
p2m_open "LanglandsTunnell.CubicInduction LanglandsTunnell"

p2m_open "Matrix LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level.LanglandsTunnell.CubicInduction"

section GL2

variable {F : Type*} [Field F]

def lowerU (s : F) : GL (Fin 2) F :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![(1 : F), 0; s, 1] (by simp [Matrix.det_fin_two_of])

@[scoped simp] theorem coe_lowerU (s : F) : ((lowerU s : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) = !![1, 0; s, 1] := rfl

def weyl : GL (Fin 2) F :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![(0 : F), 1; 1, 0] (by simp [Matrix.det_fin_two_of])

@[scoped simp] theorem coe_weyl : ((weyl : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) = !![0, 1; 1, 0] := rfl

end GL2

section Local

variable {v : HeightOneSpectrum (𝓞 ℚ)} {χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)}

end Local

end LanglandsTunnell.CubicInduction.ClosedCell
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level.LanglandsTunnell.CubicInduction.ClosedCell"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level.LanglandsTunnell.CubicInduction"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level.LanglandsTunnell"

