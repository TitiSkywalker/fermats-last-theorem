module
public import Mathlib
public import Definitions.Def_NumberField_AdelicHeight
public import Definitions.Def_AutomorphicForm_BorelSubgroup
public import P2M.Util
public import P2M.Sol.S_NumberField_AdelicHeight_adelicHeight_globalPoints_mul_of_mem_borelSubgroup
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped NumberField

theorem NumberField.AdelicHeight.adelicHeight_globalPoints_mul_of_mem_borelSubgroup
    (F : Type) [Field F] [NumberField F]
    {γ : Matrix.GeneralLinearGroup (Fin 2) F} (hγ : γ ∈ AutomorphicForm.borelSubgroup F)
    (g : AutomorphicForm.AdelicGL2 (𝓞 F) F) :
    NumberField.AdelicHeight.adelicHeight F (AutomorphicForm.globalPoints (𝓞 F) F γ * g)
      = NumberField.AdelicHeight.adelicHeight F g := by p2m_exact_reverting @_root_.P2MW.S_NumberField_AdelicHeight_adelicHeight_globalPoints_mul_of_mem_borelSubgroup.solution
