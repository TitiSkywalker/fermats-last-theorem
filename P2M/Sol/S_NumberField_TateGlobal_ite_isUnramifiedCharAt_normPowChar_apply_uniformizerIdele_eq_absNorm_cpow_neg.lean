module
public import Mathlib
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_NumberField_NormPowChar
public import Definitions.Def_AutomorphicForm_HeckeEigenfunction
public import Definitions.Def_NumberField_IdeleBox
public import Theorems.Thm_NumberField_TateGlobal_ideleNorm_uniformizerIdele
public import Theorems.Thm_NumberField_TateGlobal_ideleNorm_eq_one_of_fst_eq_one_of_finitePartUnits_mem_unitIdeles
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NumberField_TateGlobal_ite_isUnramifiedCharAt_normPowChar_apply_uniformizerIdele_eq_absNorm_cpow_neg
attribute [-instance] instCountableOfNumberField_definitions
attribute [-simp] AutomorphicForm.SiegelCoordinates.upperUnit_apply_zero_zero AutomorphicForm.SiegelCoordinates.upperUnit_apply_one_zero AutomorphicForm.SiegelCoordinates.upperUnit_apply_one_one AutomorphicForm.SiegelCoordinates.upperUnit_apply_zero_one

set_option autoImplicit false

open NumberField IsDedekindDomain NumberField.TateGlobal AutomorphicForm
open NumberField.AdelicLevel NumberField.AdeleRing

theorem isUnramifiedCharAt_normPowChar (K : Type) [Field K] [NumberField K] (t : ℝ)
    (v : HeightOneSpectrum (𝓞 K)) : IsUnramifiedCharAt (normPowChar K t) v := by
  intro u hu hu'
  show normPowChar K t (Units.map (finIncl (𝓞 K) K) (localUnit (𝓞 K) K v u)) = 1
  apply normPowChar_eq_one_of_ideleNorm_eq_one
  apply ideleNorm_eq_one_of_fst_eq_one_of_finitePartUnits_mem_unitIdeles
  · rfl
  · rw [FiniteAdeleRing.mem_unitIdeles_iff]
    have hfp : finitePartUnits (𝓞 K) K (Units.map (finIncl (𝓞 K) K) (localUnit (𝓞 K) K v u))
        = localUnit (𝓞 K) K v u := Units.ext rfl
    rw [hfp]
    refine ⟨fun w => ?_, fun w => ?_⟩
    · by_cases hw : w = v
      · subst hw; rw [localUnit_apply_self]; exact hu
      · rw [localUnit_apply_of_ne _ _ _ _ hw]; exact one_mem _
    · rw [← map_inv]
      by_cases hw : w = v
      · subst hw; rw [localUnit_apply_self]; exact hu'
      · rw [localUnit_apply_of_ne _ _ _ _ hw]; exact one_mem _

open scoped Classical in
theorem solution (K : Type) [Field K] [NumberField K] (t : ℝ) (v : HeightOneSpectrum (𝓞 K)) :
    (if IsUnramifiedCharAt (normPowChar K t) v then ((normPowChar K t (uniformizerIdele K v) : ℂˣ) : ℂ) else 0)
      = ((Ideal.absNorm v.asIdeal : ℕ) : ℂ) ^ (-(Complex.I * t)) := by
  rw [if_pos (isUnramifiedCharAt_normPowChar K t v), coe_normPowChar_apply, ideleNorm_uniformizerIdele,
    Complex.ofReal_inv, Complex.ofReal_natCast, Complex.inv_cpow _ _ ?_, ← Complex.cpow_neg]
  rw [Complex.natCast_arg]
  exact Real.pi_ne_zero.symm
