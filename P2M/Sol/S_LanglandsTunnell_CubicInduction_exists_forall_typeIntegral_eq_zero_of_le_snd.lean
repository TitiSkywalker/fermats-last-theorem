module
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_AutomorphicForm_SmoothingKernel
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_forall_gl3AmbientRightTranslate_eq_of_mem_principalSeries3
public import Theorems.Thm_LanglandsTunnell_TateLocal_psiLocal_eq_one_of_mem_integers
public import Theorems.Thm_AdelicDock_isCompact_and_isOpen_localLevelOne
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_snd
attribute [-simp] LanglandsTunnell.CubicInduction.translateRepStep_apply_coe LanglandsTunnell.CubicInduction.translateFn_apply

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "TateLocal.HasConductorExponentAt CubicInduction.exists_forall_gl3AmbientRightTranslate_eq_of_mem_principalSeries3 TateLocal.psiLocal_eq_one_of_mem_integers CubicInduction.exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3 CubicInduction.exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3"
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "principalSeries3 rightTranslate_mem_principalSeries3 coefficientFn IsWhittakerFunctional3 gl3Entry continuous_gl3Entry gl3AmbientRightTranslate transposeInv3 upperUnipotent3 upperUnipotent3_coe radicalP21 radicalP21_coe embedMat2 iotaGL coe_iotaGL iotaGL_unipotentGL2 LocalGL3 diagUnitGL2 coe_diagUnitGL2 lowerUnipotent21 longWeyl3 longWeyl3_coe dualWhittakerFn3 dualWhittakerFn3_apply exists_forall_gl3AmbientRightTranslate_eq_of_mem_principalSeries3 exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3 exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3"
namespace TypeIntegralSnd
p2m_open "LanglandsTunnell.CubicInduction~exists_valued_le_exp LanglandsTunnell"

open Matrix

section MatrixIdentities

variable {A : Type*} [CommRing A]

end MatrixIdentities

section Torus

variable {K : Type*} [Field K]

end Torus

end LanglandsTunnell.CubicInduction.TypeIntegralSnd

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "TateLocal.HasConductorExponentAt CubicInduction.exists_forall_gl3AmbientRightTranslate_eq_of_mem_principalSeries3 TateLocal.psiLocal_eq_one_of_mem_integers CubicInduction.exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3 CubicInduction.exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3"
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "principalSeries3 rightTranslate_mem_principalSeries3 coefficientFn IsWhittakerFunctional3 gl3Entry continuous_gl3Entry gl3AmbientRightTranslate transposeInv3 upperUnipotent3 upperUnipotent3_coe radicalP21 radicalP21_coe embedMat2 iotaGL coe_iotaGL iotaGL_unipotentGL2 LocalGL3 diagUnitGL2 coe_diagUnitGL2 lowerUnipotent21 longWeyl3 longWeyl3_coe dualWhittakerFn3 dualWhittakerFn3_apply exists_forall_gl3AmbientRightTranslate_eq_of_mem_principalSeries3 exists_forall_linearMap_apply_eq_zero_of_radicalP21_of_mem_principalSeries3 exists_forall_linearMap_apply_eq_zero_of_transposeInv3_radicalP21_of_mem_principalSeries3"
namespace TypeIntegralSnd
p2m_open "LanglandsTunnell.CubicInduction~exists_valued_le_exp LanglandsTunnell"

open Matrix

section PS

variable {v : HeightOneSpectrum (𝓞 ℚ)} {χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)}

noncomputable def Rsub (g : LocalGL3 v) : ↥(principalSeries3 v χ) →ₗ[ℂ] ↥(principalSeries3 v χ) :=
  (gl3AmbientRightTranslate (R := ℂ) g).restrict fun _ hF => rightTranslate_mem_principalSeries3 hF g

@[scoped simp] theorem coe_Rsub_apply (g : LocalGL3 v) (F : ↥(principalSeries3 v χ)) (x : LocalGL3 v) :
    (Rsub g F : LocalGL3 v → ℂ) x = (F : LocalGL3 v → ℂ) (x * g) := rfl

end PS

section Stab

variable {v : HeightOneSpectrum (𝓞 ℚ)} {χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)}

end Stab

section Level

variable (v : HeightOneSpectrum (𝓞 ℚ)) (b : ℕ)

private theorem idealBound_pow :
    NumberField.AdelicLevel.idealBound (𝓞 ℚ) (v.asIdeal ^ b) v = WithZero.exp (-(b : ℤ)) := by
  rw [NumberField.AdelicLevel.idealBound_of_ne_bot (pow_ne_zero _ v.ne_bot), Associates.mk_pow,
    Associates.count_pow (Associates.mk_ne_zero.mpr v.ne_bot) (Associates.irreducible_mk.mpr v.irreducible),
    Associates.count_self (Associates.irreducible_mk.mpr v.irreducible), mul_one]

variable {v b}

private theorem isLocalLevelOne_of (m : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))
    (hint : ∀ i j, Valued.v (m i j) ≤ 1) (h10 : Valued.v (m 1 0) ≤ WithZero.exp (-(b : ℤ)))
    (h11 : Valued.v (m 1 1 - 1) ≤ WithZero.exp (-(b : ℤ))) :
    AdelicDock.IsLocalLevelOne (𝓞 ℚ) ℚ v (v.asIdeal ^ b) m := by
  refine ⟨fun i j => (HeightOneSpectrum.mem_adicCompletionIntegers (𝓞 ℚ) ℚ v).mpr (hint i j), ?_, ?_⟩
  · rw [idealBound_pow]; exact h10
  · rw [idealBound_pow]; exact h11

end Level

section Average

open MeasureTheory

variable {v : HeightOneSpectrum (𝓞 ℚ)} {χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)}

variable [MeasurableSpace (GL (Fin 2) (v.adicCompletion ℚ))] [BorelSpace (GL (Fin 2) (v.adicCompletion ℚ))]

end Average

section Bounds

variable {v : HeightOneSpectrum (𝓞 ℚ)}

end Bounds

end LanglandsTunnell.CubicInduction.TypeIntegralSnd
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_snd.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_snd.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_snd.LanglandsTunnell.CubicInduction.TypeIntegralSnd"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_snd.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_snd.LanglandsTunnell.CubicInduction"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_typeIntegral_eq_zero_of_le_snd.LanglandsTunnell"

open AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory LanglandsTunnell.TateLocal NumberField.TateGlobal UnramifiedWhittaker LanglandsTunnell.Converse

open scoped nonZeroDivisors

