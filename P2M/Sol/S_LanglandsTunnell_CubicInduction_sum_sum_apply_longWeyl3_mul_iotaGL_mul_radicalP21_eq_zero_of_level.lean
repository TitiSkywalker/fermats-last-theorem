module
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import Definitions.Def_LanglandsTunnell_CubicInduction_GlobalZeta31
public import Theorems.Thm_LanglandsTunnell_CubicInduction_eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level
public import Theorems.Thm_LanglandsTunnell_CubicInduction_apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
namespace P2MW.S_LanglandsTunnell_CubicInduction_sum_sum_apply_longWeyl3_mul_iotaGL_mul_radicalP21_eq_zero_of_level

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "CubicInduction.principalSeries3 CubicInduction.upperUnipotent3 CubicInduction.radicalP21 CubicInduction.iotaGL CubicInduction.LocalGL3 TateLocal.higherUnitsAt CubicInduction.diagUnitGL2 CubicInduction.lowerUnipotent21 CubicInduction.longWeyl3 CubicInduction.weylPrime3 CubicInduction.eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level CubicInduction.apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level"
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "diagonal3 diagonal3_coe halfModulus3 torusChar3 principalSeries3 apply_upperUnipotent3_mul_of_mem_principalSeries3 apply_diagonal3_mul_of_mem_principalSeries3 upperUnipotent3 upperUnipotent3_coe radicalP21 radicalP21_coe radicalP21_add embedMat2 iotaGL coe_iotaGL iotaGL_unipotentGL2 LocalGL3 diagUnitGL2 coe_diagUnitGL2 diagUnits2 coe_diagUnits2 lowerUnipotent21 longWeyl3 longWeyl3_coe weylPrime3 weylPrime3_coe eq_zero_of_valuation_le_one_of_diagUnits2_mul_of_mul_level apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level"
namespace OpenCell
p2m_open "LanglandsTunnell.CubicInduction LanglandsTunnell"

p2m_open "Matrix LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_sum_sum_apply_longWeyl3_mul_iotaGL_mul_radicalP21_eq_zero_of_level.LanglandsTunnell.CubicInduction"

section MatrixIdentities

variable {A : Type*} [CommRing A]

def lowerU (s : A) : GL (Fin 2) A where
  val := !![1, 0; s, 1]
  inv := !![1, 0; -s, 1]
  val_inv := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  inv_val := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

@[scoped simp] theorem coe_lowerU (s : A) : ((lowerU s : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) = !![1, 0; s, 1] := rfl

def weyl : GL (Fin 2) A where
  val := !![0, 1; 1, 0]
  inv := !![0, 1; 1, 0]
  val_inv := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  inv_val := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

@[scoped simp] theorem coe_weyl : ((weyl : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) = !![0, 1; 1, 0] := rfl

end MatrixIdentities

section Local

variable {v : HeightOneSpectrum (𝓞 ℚ)}

end Local

section Integral

variable {v : HeightOneSpectrum (𝓞 ℚ)}

end Integral

section Residue

variable {v : HeightOneSpectrum (𝓞 ℚ)}

end Residue

section Terms

variable {v : HeightOneSpectrum (𝓞 ℚ)} {Ψ : LocalGL3 v → ℂ}

end Terms

end LanglandsTunnell.CubicInduction.OpenCell
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_sum_sum_apply_longWeyl3_mul_iotaGL_mul_radicalP21_eq_zero_of_level.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_sum_sum_apply_longWeyl3_mul_iotaGL_mul_radicalP21_eq_zero_of_level.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_sum_sum_apply_longWeyl3_mul_iotaGL_mul_radicalP21_eq_zero_of_level.LanglandsTunnell.CubicInduction.OpenCell"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_sum_sum_apply_longWeyl3_mul_iotaGL_mul_radicalP21_eq_zero_of_level.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_sum_sum_apply_longWeyl3_mul_iotaGL_mul_radicalP21_eq_zero_of_level.LanglandsTunnell.CubicInduction"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_sum_sum_apply_longWeyl3_mul_iotaGL_mul_radicalP21_eq_zero_of_level.LanglandsTunnell"

