import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Bundled
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_exists_units_forall_div_sub_one_mem

set_option autoImplicit false

set_option maxHeartbeats 1600000 in
theorem solution
    {L : Type*} [NormedField L] [CompleteSpace L]
    (M : ℕ → AddSubgroup L) (hMclosed : ∀ n, IsClosed (M n : Set L)) (hManti : Antitone M)
    (hMmul : ∀ (n : ℕ) (x y : L), x ∈ M n → y ∈ M 0 → x * y ∈ M n)
    (hMnorm : ∀ x ∈ M 0, ‖x‖ < 1)
    (hMsmall : ∀ ε : ℝ, 0 < ε → ∃ n, ∀ x ∈ M n, ‖x‖ < ε)
    (s : ℕ → Lˣ)
    (hs : ∀ n, ((s (n + 1) / s n : Lˣ) : L) - 1 ∈ M n ∧ ((s n / s (n + 1) : Lˣ) : L) - 1 ∈ M n) :
    ∃ x : Lˣ, ∀ n, ((x / s n : Lˣ) : L) - 1 ∈ M n ∧ ((s n / x : Lˣ) : L) - 1 ∈ M n := by

  have key : ∀ (n : ℕ) (p q : L), p - 1 ∈ M n → q - 1 ∈ M n → p * q - 1 ∈ M n := by
    intro n p q hp hq
    have e : p * q - 1 = (p - 1) + (q - 1) + (p - 1) * (q - 1) := by ring
    rw [e]
    exact (M n).add_mem ((M n).add_mem hp hq) (hMmul n _ _ hp (hManti (Nat.zero_le n) hq))

  have htel : ∀ n k, ((s (n + k) / s n : Lˣ) : L) - 1 ∈ M n ∧ ((s n / s (n + k) : Lˣ) : L) - 1 ∈ M n := by
    intro n k
    induction k with
    | zero =>
      rw [add_zero, div_self', Units.val_one, sub_self]
      exact ⟨(M n).zero_mem, (M n).zero_mem⟩
    | succ k ih =>
      rw [← add_assoc]
      have e1 : (s (n + k + 1) / s n : Lˣ) = s (n + k + 1) / s (n + k) * (s (n + k) / s n) :=
        (div_mul_div_cancel _ _ _).symm
      have e2 : (s n / s (n + k + 1) : Lˣ) = s n / s (n + k) * (s (n + k) / s (n + k + 1)) :=
        (div_mul_div_cancel _ _ _).symm
      rw [e1, e2, Units.val_mul, Units.val_mul]
      exact ⟨key n _ _ (hManti (Nat.le_add_right n k) (hs (n + k)).1) ih.1,
        key n _ _ ih.2 (hManti (Nat.le_add_right n k) (hs (n + k)).2)⟩
  have htel' : ∀ n m, n ≤ m → (s m : L) / s n - 1 ∈ M n ∧ (s n : L) / s m - 1 ∈ M n := by
    intro n m hm
    have h := htel n (m - n)
    rwa [Nat.add_sub_cancel' hm, Units.val_div_eq_div_val, Units.val_div_eq_div_val] at h

  have hC : 0 < ‖(s 0 : L)‖ := norm_pos_iff.2 (s 0).ne_zero
  have hbound : ∀ m, ‖(s m : L)‖ ≤ 2 * ‖(s 0 : L)‖ := by
    intro m
    have amem : (s m : L) / s 0 - 1 ∈ M 0 := (htel' 0 m (Nat.zero_le m)).1
    have h1 : ‖(s m : L) / s 0 - 1 + 1‖ ≤ 2 := by
      refine (norm_add_le _ _).trans ?_
      rw [norm_one]
      linarith [(hMnorm _ amem).le]
    calc ‖(s m : L)‖ = ‖((s m : L) / s 0 - 1 + 1) * s 0‖ := by
          rw [sub_add_cancel, div_mul_cancel₀ _ (s 0).ne_zero]
      _ = ‖(s m : L) / s 0 - 1 + 1‖ * ‖(s 0 : L)‖ := norm_mul _ _
      _ ≤ 2 * ‖(s 0 : L)‖ := mul_le_mul_of_nonneg_right h1 (norm_nonneg _)

  have hCauchy : CauchySeq (fun m => (s m : L)) := by
    refine Metric.cauchySeq_iff'.2 fun ε hε => ?_
    have h2C : 0 < 2 * ‖(s 0 : L)‖ := mul_pos two_pos hC
    obtain ⟨N, hN⟩ := hMsmall (ε / (2 * ‖(s 0 : L)‖)) (div_pos hε h2C)
    refine ⟨N, fun m hm => ?_⟩
    have hlt := hN _ (htel' N m hm).1
    rw [dist_eq_norm]
    calc ‖(s m : L) - s N‖ = ‖((s m : L) / s N - 1) * s N‖ := by
          rw [sub_mul, div_mul_cancel₀ _ (s N).ne_zero, one_mul]
      _ = ‖(s m : L) / s N - 1‖ * ‖(s N : L)‖ := norm_mul _ _
      _ ≤ ‖(s m : L) / s N - 1‖ * (2 * ‖(s 0 : L)‖) :=
          mul_le_mul_of_nonneg_left (hbound N) (norm_nonneg _)
      _ < ε / (2 * ‖(s 0 : L)‖) * (2 * ‖(s 0 : L)‖) := mul_lt_mul_of_pos_right hlt h2C
      _ = ε := div_mul_cancel₀ _ h2C.ne'
  obtain ⟨ℓ, hlim⟩ := cauchySeq_tendsto_of_complete hCauchy

  have H1 : ∀ n, ℓ / s n - 1 ∈ M n := fun n =>
    (hMclosed n).mem_of_tendsto ((hlim.div_const (s n : L)).sub_const 1)
      (Filter.eventually_atTop.2 ⟨n, fun m hm => (htel' n m hm).1⟩)
  have hℓ : ℓ ≠ 0 := by
    intro h0
    have h := hMnorm _ (H1 0)
    rw [h0, zero_div, zero_sub, norm_neg, norm_one] at h
    exact lt_irrefl _ h
  have H2 : ∀ n, (s n : L) / ℓ - 1 ∈ M n := fun n =>
    (hMclosed n).mem_of_tendsto ((tendsto_const_nhds.div hlim hℓ).sub_const 1)
      (Filter.eventually_atTop.2 ⟨n, fun m hm => (htel' n m hm).2⟩)
  refine ⟨Units.mk0 ℓ hℓ, fun n => ⟨?_, ?_⟩⟩
  · rw [Units.val_div_eq_div_val, Units.val_mk0]; exact H1 n
  · rw [Units.val_div_eq_div_val, Units.val_mk0]; exact H2 n

end S_exists_units_forall_div_sub_one_mem
end P2MW

-- merged from Theorems/Thm_exists_units_forall_div_sub_one_mem.lean
section
set_option autoImplicit false
theorem exists_units_forall_div_sub_one_mem
    {L : Type*} [NormedField L] [CompleteSpace L]
    (M : ℕ → AddSubgroup L) (hMclosed : ∀ n, IsClosed (M n : Set L)) (hManti : Antitone M)
    (hMmul : ∀ (n : ℕ) (x y : L), x ∈ M n → y ∈ M 0 → x * y ∈ M n)
    (hMnorm : ∀ x ∈ M 0, ‖x‖ < 1)
    (hMsmall : ∀ ε : ℝ, 0 < ε → ∃ n, ∀ x ∈ M n, ‖x‖ < ε)
    (s : ℕ → Lˣ)
    (hs : ∀ n, ((s (n + 1) / s n : Lˣ) : L) - 1 ∈ M n ∧ ((s n / s (n + 1) : Lˣ) : L) - 1 ∈ M n) :
    ∃ x : Lˣ, ∀ n, ((x / s n : Lˣ) : L) - 1 ∈ M n ∧ ((s n / x : Lˣ) : L) - 1 ∈ M n := by p2m_exact_reverting @_root_.P2MW.S_exists_units_forall_div_sub_one_mem.solution

end
