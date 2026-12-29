module
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_AutomorphicForm_HeckeEigenfunction
public import P2M.Util
public import P2M.Sol.S_NumberField_TateGlobal_ideleNorm_uniformizerIdele
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instCountableOfNumberField_definitions
attribute [-simp] AutomorphicForm.SiegelCoordinates.upperUnit_apply_zero_zero AutomorphicForm.SiegelCoordinates.upperUnit_apply_one_zero AutomorphicForm.SiegelCoordinates.upperUnit_apply_one_one AutomorphicForm.SiegelCoordinates.upperUnit_apply_zero_one

set_option autoImplicit false

open NumberField IsDedekindDomain AutomorphicForm

theorem NumberField.TateGlobal.ideleNorm_uniformizerIdele (F : Type) [Field F] [NumberField F]
    (v : HeightOneSpectrum (𝓞 F)) :
    ideleNorm F (uniformizerIdele F v) = ((Ideal.absNorm v.asIdeal : ℕ) : ℝ)⁻¹ := by p2m_exact_reverting @_root_.P2MW.S_NumberField_TateGlobal_ideleNorm_uniformizerIdele.solution
