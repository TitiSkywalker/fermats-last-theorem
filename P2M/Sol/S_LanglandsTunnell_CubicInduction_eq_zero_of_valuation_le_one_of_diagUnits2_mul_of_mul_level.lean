module
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "TateLocal.higherUnitsAt CubicInduction.diagUnitGL2 CubicInduction.diagUnits2"
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "diagUnitGL2 coe_diagUnitGL2 diagUnits2 coe_diagUnits2"
namespace LevelVanishing
p2m_open "LanglandsTunnell.CubicInduction LanglandsTunnell"

p2m_open "Matrix LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level.LanglandsTunnell.CubicInduction"

section GL2

variable {F : Type*} [Field F]

def lowerU (s : F) : GL (Fin 2) F :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![(1 : F), 0; s, 1] (by simp [Matrix.det_fin_two_of])

@[scoped simp] theorem coe_lowerU (s : F) : ((lowerU s : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) = !![1, 0; s, 1] := rfl

def weyl : GL (Fin 2) F :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![(0 : F), 1; 1, 0] (by simp [Matrix.det_fin_two_of])

@[scoped simp] theorem coe_weyl : ((weyl : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) = !![0, 1; 1, 0] := rfl

end GL2

section Valued

variable {v : HeightOneSpectrum (𝓞 ℚ)}

end Valued

end LanglandsTunnell.CubicInduction.LevelVanishing
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level.LanglandsTunnell.CubicInduction.LevelVanishing"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level.LanglandsTunnell.CubicInduction"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level.LanglandsTunnell"

