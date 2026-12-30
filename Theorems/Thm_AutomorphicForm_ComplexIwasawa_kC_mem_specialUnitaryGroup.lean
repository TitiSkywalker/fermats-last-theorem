module
public import Definitions.Def_AutomorphicForm_ComplexIwasawa
public import Mathlib.Data.Real.Sqrt
public import Mathlib.LinearAlgebra.UnitaryGroup
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_ComplexIwasawa_kC_mem_specialUnitaryGroup
public import Mathlib.Tactic.LinearCombination
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AutomorphicForm.ComplexIwasawa

theorem AutomorphicForm.ComplexIwasawa.kC_mem_specialUnitaryGroup
    {g : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det ≠ 0) (z : ℂ) :
    kC g z ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_ComplexIwasawa_kC_mem_specialUnitaryGroup.solution
