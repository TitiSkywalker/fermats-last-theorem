import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.Algebra.Algebra.Operations
import Mathlib.Data.Rat.Cast.Order
import Mathlib.RingTheory.Ideal.Defs
import Mathlib.Tactic.NormNum.Abs
import Mathlib.Tactic.NormNum.DivMod
import Mathlib.Tactic.NormNum.OfScientific
import Mathlib.Tactic.Ring.RingNF
import Lean.Elab.Tactic.Omega
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Algebra.Algebra.Opposite
import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Algebra.Group.Pointwise.Set.BigOperators
import Mathlib.Algebra.Module.Submodule.Finsupp
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Ring.NonZeroDivisors
import Mathlib.Algebra.Ring.Submonoid.Pointwise
import Mathlib.Data.Rat.Cast.Lemmas
import Mathlib.Data.Set.Semiring
import Mathlib.GroupTheory.GroupAction.SubMulAction.Pointwise
import Mathlib.Tactic.NormNum.Ineq
import Mathlib.Tactic.Ring.Basic
import P2M.Util
import Mathlib.Algebra.Order.AbsoluteValue.Basic

namespace P2MW.S_Module_Basis_repr_apply_mem_of_mem_ideal_smul_top

theorem solution {R : Type*} [CommRing R] {N : Type*} [AddCommGroup N] [Module R N] {κ : Type*} (b : Module.Basis κ R N) (I : Ideal R) {x : N} (hx : x ∈ (I • ⊤ : Submodule R N)) (k : κ) :
    b.repr x k ∈ I := by
  refine Submodule.smul_induction_on hx (fun a ha n _ => ?_) (fun x y hx hy => ?_)
  · rw [map_smul, Finsupp.smul_apply, smul_eq_mul]
    exact I.mul_mem_right _ ha
  · rw [map_add, Finsupp.add_apply]
    exact I.add_mem hx hy

end S_Module_Basis_repr_apply_mem_of_mem_ideal_smul_top
end P2MW

-- merged from Theorems/Thm_Module_Basis_repr_apply_mem_of_mem_ideal_smul_top.lean
section
theorem Module.Basis.repr_apply_mem_of_mem_ideal_smul_top {R : Type*} [CommRing R] {N : Type*} [AddCommGroup N] [Module R N] {κ : Type*} (b : Module.Basis κ R N) (I : Ideal R) {x : N} (hx : x ∈ (I • ⊤ : Submodule R N)) (k : κ) :
    b.repr x k ∈ I := by p2m_exact_reverting @_root_.P2MW.S_Module_Basis_repr_apply_mem_of_mem_ideal_smul_top.solution

end
