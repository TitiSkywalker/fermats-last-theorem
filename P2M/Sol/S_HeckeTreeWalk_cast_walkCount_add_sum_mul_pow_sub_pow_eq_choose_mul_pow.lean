import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HeckeTreeWalk_cast_walkCount_add_sum_mul_pow_sub_pow_eq_choose_mul_pow

set_option autoImplicit false

namespace HeckeTreeWalkAux

theorem walk_eq_zero_of_lt (q : ℕ) (W : ℕ → ℕ → ℕ) (h0s : ∀ d : ℕ, W 0 (d + 1) = 0)
    (hstep : ∀ k d : ℕ, W (k + 1) (d + 1) = W k d + q * W k (d + 2)) :
    ∀ k d : ℕ, k < d → W k d = 0 := by
  intro k
  induction k with
  | zero =>
    intro d hd
    obtain ⟨d', rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : d ≠ 0)
    exact h0s d'
  | succ k ih =>
    intro d hd
    obtain ⟨d', rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : d ≠ 0)
    rw [hstep, ih d' (by omega), ih (d' + 2) (by omega), mul_zero, add_zero]

theorem telescope (q : ℤ) (A : ℕ → ℤ) : ∀ n : ℕ,
    (q + 1) * A 0 + ∑ r ∈ Finset.range (n + 1), (A r + q * A (r + 1)) * (q ^ (r + 1) - q ^ r) =
      2 * q * (A 0 + ∑ r ∈ Finset.range n, A (r + 1) * (q ^ (r + 1) - q ^ r)) +
        q * A (n + 1) * (q ^ (n + 1) - q ^ n) := by
  intro n
  induction n with
  | zero => simp; ring
  | succ n ih =>
    rw [Finset.sum_range_succ, ← add_assoc, ih, Finset.sum_range_succ]
    ring

theorem sum_shift_split (q : ℤ) (B C : ℕ → ℤ) (μ : ℕ) :
    ∑ r ∈ Finset.range μ, (B r + q * C r) * (q ^ (r + 1) - q ^ r) =
      ∑ r ∈ Finset.range μ, B r * (q ^ (r + 1) - q ^ r) + q * ∑ r ∈ Finset.range μ, C r * (q ^ (r + 1) - q ^ r) := by
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun r _ => ?_
  ring

theorem main (q : ℕ) (W : ℕ → ℕ → ℕ) (h00 : W 0 0 = 1) (h0s : ∀ d : ℕ, W 0 (d + 1) = 0)
    (hroot : ∀ k : ℕ, W (k + 1) 0 = (q + 1) * W k 1)
    (hstep : ∀ k d : ℕ, W (k + 1) (d + 1) = W k d + q * W k (d + 2)) :
    ∀ k : ℕ, ∀ d μ : ℕ, d + 2 * μ = k →
      (W k d : ℤ) + ∑ r ∈ Finset.range μ, (W k (d + 2 * (r + 1)) : ℤ) * ((q : ℤ) ^ (r + 1) - (q : ℤ) ^ r) =
        ((k.choose μ : ℕ) : ℤ) * (q : ℤ) ^ μ := by
  have hvan := walk_eq_zero_of_lt q W h0s hstep
  intro k
  induction k with
  | zero =>
    intro d μ h
    have hμ : μ = 0 := by omega
    have hd : d = 0 := by omega
    subst hμ hd
    simp [h00]
  | succ k ih =>
    intro d μ h
    rcases d with _ | d'
    ·
      obtain ⟨μ', rfl⟩ : ∃ μ' : ℕ, μ = μ' + 1 := ⟨μ - 1, by omega⟩
      have hk : k = 2 * μ' + 1 := by omega
      have e0 : (W (k + 1) 0 : ℤ) = ((q : ℤ) + 1) * W k 1 := by rw [hroot]; push_cast; ring
      have e2 : ∀ r : ℕ, (W (k + 1) (0 + 2 * (r + 1)) : ℤ) =
          (W k (2 * r + 1) : ℤ) + (q : ℤ) * W k (2 * (r + 1) + 1) := by
        intro r
        rw [show 0 + 2 * (r + 1) = (2 * r + 1) + 1 by ring, hstep, show 2 * r + 1 + 2 = 2 * (r + 1) + 1 by ring]
        push_cast
        ring
      rw [e0, Finset.sum_congr rfl (fun r _ => by rw [e2 r])]
      have hT := telescope (q : ℤ) (fun r => (W k (2 * r + 1) : ℤ)) μ'
      simp only [Nat.mul_zero, zero_add] at hT
      rw [hT, hvan k (2 * (μ' + 1) + 1) (by omega)]
      have hih := ih 1 μ' (by omega)
      have hre : ∀ r : ℕ, (1 + 2 * (r + 1)) = 2 * (r + 1) + 1 := fun r => by ring
      simp only [hre] at hih
      rw [hih, hk]
      rw [show 2 * μ' + 1 + 1 = (2 * μ' + 1) + 1 by rfl, Nat.choose_succ_succ', Nat.choose_symm_half]
      push_cast
      simp only [Nat.succ_eq_add_one, pow_succ]
      ring
    ·
      have hk : d' + 2 * μ = k := by omega
      have e1 : (W (k + 1) (d' + 1) : ℤ) = (W k d' : ℤ) + (q : ℤ) * W k (d' + 2) := by
        rw [hstep]; push_cast; ring
      have e2 : ∀ r : ℕ, (W (k + 1) (d' + 1 + 2 * (r + 1)) : ℤ) =
          (W k (d' + 2 * (r + 1)) : ℤ) + (q : ℤ) * W k (d' + 2 + 2 * (r + 1)) := by
        intro r
        rw [show d' + 1 + 2 * (r + 1) = (d' + 2 * (r + 1)) + 1 by ring, hstep,
          show d' + 2 * (r + 1) + 2 = d' + 2 + 2 * (r + 1) by ring]
        push_cast; ring
      rw [e1, Finset.sum_congr rfl (fun r _ => by rw [e2 r]), sum_shift_split]
      have hA := ih d' μ hk
      rcases μ with _ | μ'
      · have hA' : (W k d' : ℤ) = 1 := by simpa using hA
        simp [hvan k (d' + 2) (by omega), hA']
      · have hB := ih (d' + 2) μ' (by omega)
        rw [Finset.sum_range_succ (fun r => (W k (d' + 2 + 2 * (r + 1)) : ℤ) * ((q : ℤ) ^ (r + 1) - (q : ℤ) ^ r)),
          hvan k (d' + 2 + 2 * (μ' + 1)) (by omega)]
        have hre : ∀ r : ℕ, d' + 2 + 2 * (r + 1) = d' + 2 * (r + 1) + 2 := fun r => by ring

        have : (W k d' : ℤ) + (q : ℤ) * W k (d' + 2) +
            (∑ r ∈ Finset.range (μ' + 1), (W k (d' + 2 * (r + 1)) : ℤ) * ((q : ℤ) ^ (r + 1) - (q : ℤ) ^ r) +
              (q : ℤ) * (∑ r ∈ Finset.range μ', (W k (d' + 2 + 2 * (r + 1)) : ℤ) * ((q : ℤ) ^ (r + 1) - (q : ℤ) ^ r) +
                ((0 : ℕ) : ℤ) * ((q : ℤ) ^ (μ' + 1) - (q : ℤ) ^ μ'))) =
            ((W k d' : ℤ) + ∑ r ∈ Finset.range (μ' + 1), (W k (d' + 2 * (r + 1)) : ℤ) * ((q : ℤ) ^ (r + 1) - (q : ℤ) ^ r)) +
              (q : ℤ) * ((W k (d' + 2) : ℤ) +
                ∑ r ∈ Finset.range μ', (W k (d' + 2 + 2 * (r + 1)) : ℤ) * ((q : ℤ) ^ (r + 1) - (q : ℤ) ^ r)) := by
          push_cast; ring
        rw [this, hA, hB, Nat.choose_succ_succ']
        push_cast
        ring

end HeckeTreeWalkAux

theorem solution
    (q : ℕ) (W : ℕ → ℕ → ℕ) (h00 : W 0 0 = 1) (h0s : ∀ d : ℕ, W 0 (d + 1) = 0)
    (hroot : ∀ k : ℕ, W (k + 1) 0 = (q + 1) * W k 1)
    (hstep : ∀ k d : ℕ, W (k + 1) (d + 1) = W k d + q * W k (d + 2))
    (d μ : ℕ) :
    (W (d + 2 * μ) d : ℤ) +
        ∑ r ∈ Finset.range μ, (W (d + 2 * μ) (d + 2 * (r + 1)) : ℤ) * ((q : ℤ) ^ (r + 1) - (q : ℤ) ^ r) =
      (((d + 2 * μ).choose μ : ℕ) : ℤ) * (q : ℤ) ^ μ :=
  HeckeTreeWalkAux.main q W h00 h0s hroot hstep (d + 2 * μ) d μ rfl

end S_HeckeTreeWalk_cast_walkCount_add_sum_mul_pow_sub_pow_eq_choose_mul_pow
end P2MW

-- merged from Theorems/Thm_HeckeTreeWalk_cast_walkCount_add_sum_mul_pow_sub_pow_eq_choose_mul_pow.lean
section
set_option autoImplicit false

theorem HeckeTreeWalk.cast_walkCount_add_sum_mul_pow_sub_pow_eq_choose_mul_pow
    (q : ℕ) (W : ℕ → ℕ → ℕ) (h00 : W 0 0 = 1) (h0s : ∀ d : ℕ, W 0 (d + 1) = 0)
    (hroot : ∀ k : ℕ, W (k + 1) 0 = (q + 1) * W k 1)
    (hstep : ∀ k d : ℕ, W (k + 1) (d + 1) = W k d + q * W k (d + 2))
    (d μ : ℕ) :
    (W (d + 2 * μ) d : ℤ) +
        ∑ r ∈ Finset.range μ, (W (d + 2 * μ) (d + 2 * (r + 1)) : ℤ) * ((q : ℤ) ^ (r + 1) - (q : ℤ) ^ r) =
      (((d + 2 * μ).choose μ : ℕ) : ℤ) * (q : ℤ) ^ μ := by p2m_exact_reverting @_root_.P2MW.S_HeckeTreeWalk_cast_walkCount_add_sum_mul_pow_sub_pow_eq_choose_mul_pow.solution

end
