import Mathlib.Algebra.Order.Field.Basic
import Mathlib.RingTheory.Norm.Defs
import Mathlib.Tactic.Positivity.Finset
import Mathlib.Algebra.Order.GroupWithZero.OrderIso
import Mathlib.Data.Finset.Density
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Order.Bounds.OrderIso
import P2M.Util

namespace P2MW.S_Algebra_norm_prod

theorem solution {R A B : Type*} [CommRing R] [Ring A] [Ring B] [Algebra R A] [Algebra R B] [Module.Free R A] [Module.Finite R A] [Module.Free R B] [Module.Finite R B] (x : A × B) : Algebra.norm R x = Algebra.norm R x.1 * Algebra.norm R x.2 := by
  have lmul_prod : Algebra.lmul R (A × B) x
      = ((Algebra.lmul R A x.1).prodMap (Algebra.lmul R B x.2) : A × B →ₗ[R] A × B) := by
    ext y <;> rfl
  rw [Algebra.norm_apply, Algebra.norm_apply, Algebra.norm_apply, lmul_prod,
    LinearMap.det_prodMap]

end S_Algebra_norm_prod
end P2MW

-- merged from Theorems/Thm_Algebra_norm_prod.lean
section
theorem Algebra.norm_prod {R A B : Type*} [CommRing R] [Ring A] [Ring B] [Algebra R A] [Algebra R B] [Module.Free R A] [Module.Finite R A] [Module.Free R B] [Module.Finite R B] (x : A × B) : Algebra.norm R x = Algebra.norm R x.1 * Algebra.norm R x.2 := by p2m_exact_reverting @_root_.P2MW.S_Algebra_norm_prod.solution

end
