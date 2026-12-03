import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddSubgroup_exists_forall_mem_iff_single_sub_mul_mem_of_sum_mul_eq_one

set_option autoImplicit false

namespace P2mSplit

variable {D : Type*} [Ring D]

end P2mSplit

open P2mSplit in
theorem solution
    {D : Type*} [Ring D] (O : Set D) (M : AddSubgroup (Fin 2 → D))
    (hM : ∀ m ∈ M, ∀ o ∈ O, (fun i => m i * o) ∈ M)
    {ι : Type*} (t : Finset ι) (x y : ι → D)
    (hx : ∀ k ∈ t, ∃ m ∈ M, m 1 = x k)
    (hy : ∀ k ∈ t, ∀ m ∈ M, y k * m 1 ∈ O)
    (hsum : ∑ k ∈ t, x k * y k = 1) :
    ∃ u : D, ∀ v : Fin 2 → D,
      v ∈ M ↔ (Pi.single (0 : Fin 2) (v 0 - u * v 1) ∈ M ∧ ∃ m ∈ M, m 1 = v 1) := by
  classical

  let m : ι → (Fin 2 → D) := fun k => if hk : k ∈ t then (hx k hk).choose else 0
  have hm : ∀ k ∈ t, m k ∈ M ∧ m k 1 = x k := by
    intro k hk
    simp only [m, dif_pos hk]
    exact (hx k hk).choose_spec
  let u : D := ∑ k ∈ t, m k 0 * y k

  have hsec : ∀ v : Fin 2 → D, (∃ m' ∈ M, m' 1 = v 1) →
      (![u * v 1, v 1] : Fin 2 → D) ∈ M := by
    rintro v ⟨m', hm', hv⟩
    have hmem : (∑ k ∈ t, fun i => m k i * (y k * v 1)) ∈ M := by
      refine AddSubgroup.sum_mem _ fun k hk => ?_
      refine hM _ (hm k hk).1 _ ?_
      rw [← hv]
      exact hy k hk m' hm'
    have heq : (∑ k ∈ t, fun i => m k i * (y k * v 1)) = ![u * v 1, v 1] := by
      funext i
      rw [Finset.sum_apply]
      fin_cases i
      · simp only [u, Fin.zero_eta, Matrix.cons_val_zero, Finset.sum_mul]
        exact Finset.sum_congr rfl fun k _ => by rw [mul_assoc]
      · simp only [Fin.mk_one, Matrix.cons_val_one, Matrix.cons_val_zero]
        calc ∑ k ∈ t, m k 1 * (y k * v 1) = ∑ k ∈ t, x k * y k * v 1 :=
              Finset.sum_congr rfl fun k hk => by rw [(hm k hk).2, mul_assoc]
          _ = v 1 := by rw [← Finset.sum_mul, hsum, one_mul]
    rwa [heq] at hmem
  refine ⟨u, fun v => ⟨fun hv => ?_, fun ⟨h0, h1⟩ => ?_⟩⟩
  · have hs := hsec v ⟨v, hv, rfl⟩
    refine ⟨?_, v, hv, rfl⟩
    have : (Pi.single (0 : Fin 2) (v 0 - u * v 1) : Fin 2 → D) = v - ![u * v 1, v 1] := by
      funext i; fin_cases i <;> simp
    rw [this]
    exact M.sub_mem hv hs
  · have hs := hsec v h1
    have : v = Pi.single (0 : Fin 2) (v 0 - u * v 1) + ![u * v 1, v 1] := by
      funext i; fin_cases i <;> simp
    rw [this]
    exact M.add_mem h0 hs

end S_AddSubgroup_exists_forall_mem_iff_single_sub_mul_mem_of_sum_mul_eq_one
end P2MW

-- merged from Theorems/Thm_AddSubgroup_exists_forall_mem_iff_single_sub_mul_mem_of_sum_mul_eq_one.lean
section
set_option autoImplicit false

theorem AddSubgroup.exists_forall_mem_iff_single_sub_mul_mem_of_sum_mul_eq_one
    {D : Type*} [Ring D] (O : Set D) (M : AddSubgroup (Fin 2 → D))
    (hM : ∀ m ∈ M, ∀ o ∈ O, (fun i => m i * o) ∈ M)
    {ι : Type*} (t : Finset ι) (x y : ι → D)
    (hx : ∀ k ∈ t, ∃ m ∈ M, m 1 = x k)
    (hy : ∀ k ∈ t, ∀ m ∈ M, y k * m 1 ∈ O)
    (hsum : ∑ k ∈ t, x k * y k = 1) :
    ∃ u : D, ∀ v : Fin 2 → D,
      v ∈ M ↔ (Pi.single (0 : Fin 2) (v 0 - u * v 1) ∈ M ∧ ∃ m ∈ M, m 1 = v 1) := by p2m_exact_reverting @_root_.P2MW.S_AddSubgroup_exists_forall_mem_iff_single_sub_mul_mem_of_sum_mul_eq_one.solution

end
