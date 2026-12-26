module
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import Definitions.Def_LanglandsTunnell_CubicInduction_GlobalZeta31
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_forall_gl3AmbientRightTranslate_eq_of_mem_principalSeries3
public import Theorems.Thm_LanglandsTunnell_CubicInduction_apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level
public import Theorems.Thm_LanglandsTunnell_CubicInduction_sum_apply_weylPrime3_mul_radicalP21_mul_iotaGL_eq_zero_of_level
public import Theorems.Thm_LanglandsTunnell_CubicInduction_sum_sum_apply_longWeyl3_mul_iotaGL_mul_radicalP21_eq_zero_of_level
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3
attribute [-simp] LanglandsTunnell.CubicInduction.translateRepStep_apply_coe LanglandsTunnell.CubicInduction.translateFn_apply

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "CubicInduction.principalSeries3 CubicInduction.rightTranslate_mem_principalSeries3 CubicInduction.gl3AmbientRightTranslate CubicInduction.upperUnipotent3 CubicInduction.radicalP21 CubicInduction.iotaGL CubicInduction.LocalGL3 TateLocal.higherUnitsAt CubicInduction.diagUnitGL2 CubicInduction.lowerUnipotent21 CubicInduction.exists_forall_gl3AmbientRightTranslate_eq_of_mem_principalSeries3 CubicInduction.apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level CubicInduction.sum_apply_weylPrime3_mul_radicalP21_mul_iotaGL_eq_zero_of_level CubicInduction.sum_sum_apply_longWeyl3_mul_iotaGL_mul_radicalP21_eq_zero_of_level"
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "diagonal3 diagonal3_coe halfModulus3 torusChar3 principalSeries3 apply_upperUnipotent3_mul_of_mem_principalSeries3 apply_diagonal3_mul_of_mem_principalSeries3 rightTranslate_mem_principalSeries3 gl3AmbientRightTranslate upperUnipotent3 upperUnipotent3_coe radicalP21 radicalP21_coe radicalP21_add embedMat2 iotaGL coe_iotaGL LocalGL3 diagUnitGL2 coe_diagUnitGL2 lowerUnipotent21 lowerUnipotent21_coe longWeyl3 longWeyl3_coe weylPrime3 weylPrime3_coe weylPrime3_inv exists_forall_gl3AmbientRightTranslate_eq_of_mem_principalSeries3 apply_eq_zero_of_apply_two_eq_zero_of_mem_principalSeries3_of_level sum_apply_weylPrime3_mul_radicalP21_mul_iotaGL_eq_zero_of_level sum_sum_apply_longWeyl3_mul_iotaGL_mul_radicalP21_eq_zero_of_level"
namespace JacquetVanishing
p2m_open "LanglandsTunnell.CubicInduction~exists_valued_eq_exp LanglandsTunnell"

p2m_open "Matrix LanglandsTunnell.CubicInduction~exists_valued_eq_exp P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3.LanglandsTunnell.CubicInduction"

section GL2

variable {A : Type*} [CommRing A]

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

@[scoped simp] theorem coe_weyl_inv : (((weyl : GL (Fin 2) A)⁻¹ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) = !![0, 1; 1, 0] := rfl

def repMid (e : A) : GL (Fin 2) A where
  val := !![0, 1; 1, e]
  inv := !![-e, 1; 1, 0]
  val_inv := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  inv_val := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

@[scoped simp] theorem coe_repMid (e : A) : ((repMid e : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) = !![0, 1; 1, e] := rfl

@[scoped simp] theorem coe_repMid_inv (e : A) :
    (((repMid e)⁻¹ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) = !![-e, 1; 1, 0] := rfl

end GL2

section Local

variable {v : HeightOneSpectrum (𝓞 ℚ)}

end Local

section MoreIdentities

variable {A : Type*} [CommRing A]

end MoreIdentities

section LocalIdentities

variable {v : HeightOneSpectrum (𝓞 ℚ)} {χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)}

end LocalIdentities

section Residue

variable {v : HeightOneSpectrum (𝓞 ℚ)}

end Residue

section Average

variable {v : HeightOneSpectrum (𝓞 ℚ)} {χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)}

noncomputable def Rsub (g : LocalGL3 v) : ↥(principalSeries3 v χ) →ₗ[ℂ] ↥(principalSeries3 v χ) :=
  (gl3AmbientRightTranslate (R := ℂ) g).restrict fun _ hF => rightTranslate_mem_principalSeries3 hF g

@[scoped simp] theorem coe_Rsub_apply (g : LocalGL3 v) (F : ↥(principalSeries3 v χ)) (x : LocalGL3 v) :
    (Rsub g F : LocalGL3 v → ℂ) x = (F : LocalGL3 v → ℂ) (x * g) := rfl

end Average

end LanglandsTunnell.CubicInduction.JacquetVanishing
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3.LanglandsTunnell.CubicInduction.JacquetVanishing"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3.LanglandsTunnell.CubicInduction"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3.LanglandsTunnell"

