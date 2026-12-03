import Mathlib.Algebra.Order.Field.Basic
import Mathlib.RingTheory.Norm.Defs
import Mathlib.Tactic.Positivity.Finset
import Mathlib.Algebra.Order.GroupWithZero.OrderIso
import Mathlib.Data.Finset.Density
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Order.Bounds.OrderIso
import P2M.Util

namespace P2MW.S_Algebra_norm_of_subsingleton

theorem solution {R A : Type*} [CommRing R] [Ring A] [Algebra R A] [Subsingleton A] (a : A) : Algebra.norm R a = 1 :=
  LinearMap.det_eq_one_of_subsingleton _

end S_Algebra_norm_of_subsingleton
end P2MW

-- merged from Theorems/Thm_Algebra_norm_of_subsingleton.lean
section
theorem Algebra.norm_of_subsingleton {R A : Type*} [CommRing R] [Ring A] [Algebra R A] [Subsingleton A] (a : A) : Algebra.norm R a = 1 := by p2m_exact_reverting @_root_.P2MW.S_Algebra_norm_of_subsingleton.solution

end
