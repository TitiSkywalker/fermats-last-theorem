module
public import Mathlib.NumberTheory.ModularForms.QExpansion
public import P2M.Util
public import P2M.Sol.S_ModularForm_finiteDimensional_of_isArithmetic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open UpperHalfPlane
open scoped MatrixGroups
theorem ModularForm.finiteDimensional_of_isArithmetic (𝒢 : Subgroup (GL (Fin 2) ℝ)) [𝒢.IsArithmetic] [𝒢.HasDetOne] (k : ℤ) : FiniteDimensional ℂ (ModularForm 𝒢 k) := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_finiteDimensional_of_isArithmetic.solution
