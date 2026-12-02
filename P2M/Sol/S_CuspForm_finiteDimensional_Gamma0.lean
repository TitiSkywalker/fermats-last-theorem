import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import P2M.Sol.S_CuspForm_finiteDimensional_of_isArithmetic
import P2M.Util

namespace P2MW.S_CuspForm_finiteDimensional_Gamma0

open UpperHalfPlane ModularForm SlashInvariantForm Matrix.SpecialLinearGroup ConjAct
open scoped MatrixGroups ModularForm Topology Manifold Pointwise

noncomputable section

theorem solution (N : ℕ) [NeZero N] (k : ℤ) : FiniteDimensional ℂ (CuspForm (CongruenceSubgroup.Gamma0 N) k) := by
  exact CuspForm.finiteDimensional_of_isArithmetic _ k
end

end S_CuspForm_finiteDimensional_Gamma0
end P2MW

-- merged from Theorems/Thm_CuspForm_finiteDimensional_Gamma0.lean
section
open UpperHalfPlane
open scoped MatrixGroups
theorem CuspForm.finiteDimensional_Gamma0 (N : ℕ) [NeZero N] (k : ℤ) : FiniteDimensional ℂ (CuspForm (CongruenceSubgroup.Gamma0 N) k) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_finiteDimensional_Gamma0.solution

end
