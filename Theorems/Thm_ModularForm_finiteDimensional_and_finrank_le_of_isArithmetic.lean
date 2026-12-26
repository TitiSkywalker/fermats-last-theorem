module
public import Mathlib.NumberTheory.ModularForms.QExpansion
public import P2M.Util
public import P2M.Sol.S_ModularForm_finiteDimensional_and_finrank_le_of_isArithmetic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open UpperHalfPlane
open scoped MatrixGroups
theorem ModularForm.finiteDimensional_and_finrank_le_of_isArithmetic (𝒢 : Subgroup (GL (Fin 2) ℝ)) [𝒢.IsArithmetic] [𝒢.HasDetOne] (k : ℤ) (h1 : (1 : ℝ) ∈ 𝒢.strictPeriods) :
    FiniteDimensional ℂ (ModularForm 𝒢 k) ∧
      Module.finrank ℂ (ModularForm 𝒢 k) ≤ (k * 𝒢.relIndex 𝒮ℒ).toNat / 12 + 1 := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_finiteDimensional_and_finrank_le_of_isArithmetic.solution
