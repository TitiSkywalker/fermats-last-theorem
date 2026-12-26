module
public import Definitions.Def_AutomorphicForm_FactorizableTestFn
public import Definitions.Def_AutomorphicForm_ConstantTerm
public import Definitions.Def_NumberField_AdelicFourier
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_IsFactorizableTestFn_comp_mul_unipotentGL2_mul_mem_pureTensorSet
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AutomorphicForm.IsFactorizableTestFn.comp_mul_unipotentGL2_mul_mem_pureTensorSet
    (F : Type) [Field F] [NumberField F]
    {f : Matrix.GeneralLinearGroup (Fin 2) (NumberField.AdeleRing (NumberField.RingOfIntegers F) F) → ℂ}
    (hf : AutomorphicForm.IsFactorizableTestFn F f)
    (g₁ g₂ : Matrix.GeneralLinearGroup (Fin 2) (NumberField.AdeleRing (NumberField.RingOfIntegers F) F)) :
    (fun s => f (g₁ * AutomorphicForm.unipotentGL2 s * g₂)) ∈ NumberField.AdelicFourier.pureTensorSet F := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_IsFactorizableTestFn_comp_mul_unipotentGL2_mul_mem_pureTensorSet.solution
