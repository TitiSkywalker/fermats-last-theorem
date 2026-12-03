import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IntermediateField_apply_mem_adjoin_simple_of_leibniz_of_isSeparable
set_option autoImplicit false
set_option maxHeartbeats 3200000

namespace DerivStable

open Polynomial

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

section Calculus
variable (D : L → L) (hadd : ∀ a b : L, D (a + b) = D a + D b) (hmul : ∀ a b : L, D (a * b) = a * D b + b * D a)
include hadd hmul

def addHom : L →+ L := AddMonoidHom.mk' D hadd

omit hmul in
theorem addHom_apply (x : L) : addHom D hadd x = D x := rfl

omit hmul in
theorem map_zero' : D 0 = 0 := (addHom D hadd).map_zero

omit hadd in
theorem map_one' : D 1 = 0 := by
  have h := hmul 1 1
  rw [one_mul, one_mul] at h
  linear_combination -h

omit hadd in
theorem map_pow' (a : L) (n : ℕ) : D (a ^ (n + 1)) = ((n + 1 : ℕ) : L) * a ^ n * D a := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, hmul, ih]
    push_cast
    ring

theorem map_pow'' (a : L) (n : ℕ) : D (a ^ n) = (n : L) * a ^ (n - 1) * D a := by
  cases n with
  | zero => rw [pow_zero, map_one' D hmul]; simp
  | succ k => rw [map_pow' D hmul, Nat.add_sub_cancel]

theorem map_inv' (a : L) (ha : a ≠ 0) : D a⁻¹ = -(a⁻¹ ^ 2) * D a := by
  have h := hmul a a⁻¹
  rw [mul_inv_cancel₀ ha, map_one' D hmul] at h
  have h' : a * D a⁻¹ = -(a⁻¹ * D a) := eq_neg_of_add_eq_zero_left h.symm
  calc D a⁻¹ = a⁻¹ * (a * D a⁻¹) := by rw [← mul_assoc, inv_mul_cancel₀ ha, one_mul]
    _ = a⁻¹ * -(a⁻¹ * D a) := by rw [h']
    _ = -(a⁻¹ ^ 2) * D a := by ring

theorem apply_sum_mul_pow (c : ℕ → L) (x : L) (n : ℕ) :
    D (∑ i ∈ Finset.range n, c i * x ^ i) =
      ∑ i ∈ Finset.range n, x ^ i * D (c i) + (∑ i ∈ Finset.range n, c i * i * x ^ (i - 1)) * D x := by
  rw [← addHom_apply D hadd, map_sum, Finset.sum_mul, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [addHom_apply, hmul, map_pow'' D hadd hmul]
  ring

theorem apply_gen_mem (F : IntermediateField K L) (hF : ∀ x : L, x ∈ F → D x ∈ F)
    (α : L) (hα : IsSeparable F α) : D α ∈ IntermediateField.adjoin F ({α} : Set L) := by
  set E := IntermediateField.adjoin F ({α} : Set L) with hE
  have hαE : α ∈ E := IntermediateField.subset_adjoin F _ (Set.mem_singleton α)
  set m : Polynomial F := minpoly F α with hm
  set d : ℕ := m.natDegree with hd
  set c : ℕ → L := fun i => algebraMap F L (m.coeff i) with hc
  have hcF : ∀ i, c i ∈ F := fun i => (m.coeff i).2
  have heval : ∑ i ∈ Finset.range (d + 1), c i * α ^ i = 0 := by
    have h0 : aeval α m = 0 := minpoly.aeval F α
    rw [aeval_def, eval₂_eq_eval_map, eval_eq_sum_range' (p := m.map (algebraMap F L))
      (lt_of_le_of_lt natDegree_map_le (Nat.lt_succ_self d))] at h0
    simpa only [coeff_map] using h0
  have hsep : aeval α (derivative m) ≠ 0 :=
    Polynomial.Separable.aeval_derivative_ne_zero hα (minpoly.aeval F α)
  have hder : aeval α (derivative m) = ∑ i ∈ Finset.range (d + 1), c i * i * α ^ (i - 1) := by
    rw [aeval_def, eval₂_eq_eval_map, eval_eq_sum_range' (n := d + 1) (p := (derivative m).map (algebraMap F L))
      (lt_of_le_of_lt natDegree_map_le (lt_of_le_of_lt (natDegree_derivative_le m) (by omega)))]
    rw [Finset.sum_range_succ' (fun i => c i * i * α ^ (i - 1))]
    simp only [coeff_map, coeff_derivative, Nat.cast_zero, mul_zero, zero_mul, add_zero, hc, map_mul,
      Nat.add_sub_cancel]
    have hlast : m.coeff (d + 1) = 0 := coeff_eq_zero_of_natDegree_lt (by omega)
    rw [Finset.sum_range_succ]
    simp [hlast]
  have hD := congrArg D heval
  rw [apply_sum_mul_pow D hadd hmul, map_zero' D hadd, ← hder] at hD
  have hDα : D α = -(∑ i ∈ Finset.range (d + 1), α ^ i * D (c i)) / aeval α (derivative m) := by
    rw [eq_div_iff hsep]
    linear_combination hD
  rw [hDα]
  refine div_mem (neg_mem (sum_mem fun i _ => mul_mem (pow_mem hαE i) ?_)) ?_
  · exact IntermediateField.algebraMap_mem E ⟨D (c i), hF _ (hcF i)⟩
  · rw [hder]
    exact sum_mem fun i _ => mul_mem (mul_mem (IntermediateField.algebraMap_mem E ⟨c i, hcF i⟩)
      (by exact_mod_cast natCast_mem E i)) (pow_mem hαE _)

theorem main (F : IntermediateField K L) (hF : ∀ x : L, x ∈ F → D x ∈ F)
    (α : L) (hα : IsSeparable F α) (x : L) (hx : x ∈ IntermediateField.adjoin F ({α} : Set L)) :
    D x ∈ IntermediateField.adjoin F ({α} : Set L) := by
  set E := IntermediateField.adjoin F ({α} : Set L) with hE
  induction hx using IntermediateField.adjoin_induction with
  | mem x hx =>
    rw [Set.mem_singleton_iff] at hx
    subst hx
    exact apply_gen_mem D hadd hmul F hF _ hα
  | algebraMap x =>
    exact IntermediateField.algebraMap_mem E ⟨D (algebraMap F L x), hF _ x.2⟩
  | add x y hx hy ihx ihy =>
    rw [hadd]; exact add_mem ihx ihy
  | inv x hx ihx =>
    rcases eq_or_ne x 0 with rfl | hx0
    · rw [inv_zero, map_zero' D hadd]; exact zero_mem E
    · rw [map_inv' D hadd hmul x hx0]
      exact mul_mem (neg_mem (pow_mem (inv_mem hx) 2)) ihx
  | mul x y hx hy ihx ihy =>
    rw [hmul]
    exact add_mem (mul_mem hx ihy) (mul_mem hy ihx)

end Calculus

end DerivStable

theorem solution {K L : Type*} [Field K] [Field L] [Algebra K L]
    (D : L → L) (hadd : ∀ a b : L, D (a + b) = D a + D b) (hmul : ∀ a b : L, D (a * b) = a * D b + b * D a)
    (F : IntermediateField K L) (hF : ∀ x : L, x ∈ F → D x ∈ F)
    (α : L) (hα : IsSeparable F α) (x : L) (hx : x ∈ IntermediateField.adjoin F ({α} : Set L)) :
    D x ∈ IntermediateField.adjoin F ({α} : Set L) :=
  DerivStable.main D hadd hmul F hF α hα x hx

end S_IntermediateField_apply_mem_adjoin_simple_of_leibniz_of_isSeparable
end P2MW

-- merged from Theorems/Thm_IntermediateField_apply_mem_adjoin_simple_of_leibniz_of_isSeparable.lean
section
set_option autoImplicit false
theorem IntermediateField.apply_mem_adjoin_simple_of_leibniz_of_isSeparable
    {K L : Type*} [Field K] [Field L] [Algebra K L]
    (D : L → L) (hadd : ∀ a b : L, D (a + b) = D a + D b) (hmul : ∀ a b : L, D (a * b) = a * D b + b * D a)
    (F : IntermediateField K L) (hF : ∀ x : L, x ∈ F → D x ∈ F)
    (α : L) (hα : IsSeparable F α) (x : L) (hx : x ∈ IntermediateField.adjoin F ({α} : Set L)) :
    D x ∈ IntermediateField.adjoin F ({α} : Set L) := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_apply_mem_adjoin_simple_of_leibniz_of_isSeparable.solution

end
