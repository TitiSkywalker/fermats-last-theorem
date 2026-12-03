import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Function_mul_pow_card_sub_one_eq_mul_prod_update_of_forall_exists_linearCombination_update_eq_zero

set_option autoImplicit false

namespace Function
p2m_export "Function" "update update_of_ne update_eq_self"
namespace FactorAux
p2m_open "Function"

theorem det_eq_of_dep {X : Type} (f g : X → ℂ) (h : ∃ c : ℂ × ℂ, c ≠ 0 ∧ ∀ t, c.1 * f t + c.2 * g t = 0)
    (x y : X) : f x * g y = f y * g x := by
  obtain ⟨c, hc, hfg⟩ := h
  by_cases h1 : c.1 = 0
  · have h2 : c.2 ≠ 0 := by
      intro h2; apply hc; exact Prod.ext h1 h2
    have hg : ∀ t, g t = 0 := fun t => by
      have := hfg t; rw [h1, zero_mul, zero_add] at this
      exact (mul_eq_zero.1 this).resolve_left h2
    simp [hg]
  · have hf : ∀ t, f t = -(c.2 / c.1) * g t := fun t => by
      have := hfg t
      field_simp
      linear_combination this
    rw [hf x, hf y]; ring

end Function.FactorAux

open Function.FactorAux in

theorem solution
    {ι : Type} [Fintype ι] [DecidableEq ι] {X : ι → Type}
    (Φ : (∀ i, X i) → ℂ) (i₀ : ι)
    (h : ∀ i, i ≠ i₀ → ∀ b b' : ∀ j, X j,
      ∃ c : ℂ × ℂ, c ≠ 0 ∧ ∀ t : X i, c.1 * Φ (Function.update b i t) + c.2 * Φ (Function.update b' i t) = 0)
    (b₀ t : ∀ j, X j) :
    Φ t * Φ b₀ ^ (Fintype.card ι - 1) =
      Φ (Function.update b₀ i₀ (t i₀)) * ∏ i ∈ Finset.univ.erase i₀, Φ (Function.update b₀ i (t i)) := by
  classical

  have main : ∀ S : Finset ι, i₀ ∉ S → ∀ t : ∀ j, X j, (∀ j, j ∉ S → j ≠ i₀ → t j = b₀ j) →
      Φ t * Φ b₀ ^ S.card = Φ (Function.update b₀ i₀ (t i₀)) * ∏ i ∈ S, Φ (Function.update b₀ i (t i)) := by
    intro S
    induction S using Finset.induction_on with
    | empty =>
      intro _ t ht
      have hteq : t = Function.update b₀ i₀ (t i₀) := by
        funext j
        by_cases hj : j = i₀
        · subst hj; simp
        · rw [Function.update_of_ne hj]; exact ht j (by simp) hj
      simp only [Finset.card_empty, pow_zero, mul_one, Finset.prod_empty]
      rw [← hteq]
    | insert i S hiS ih =>
      intro hi₀ t ht
      have hii₀ : i ≠ i₀ := fun h => hi₀ (h ▸ Finset.mem_insert_self i S)
      have hi₀S : i₀ ∉ S := fun h => hi₀ (Finset.mem_insert_of_mem h)

      set t' : ∀ j, X j := Function.update t i (b₀ i) with ht'
      have ht'agree : ∀ j, j ∉ S → j ≠ i₀ → t' j = b₀ j := by
        intro j hjS hji₀
        by_cases hji : j = i
        · subst hji; simp [ht']
        · rw [ht', Function.update_of_ne hji]
          exact ht j (by simp [hji, hjS]) hji₀
      have hIH := ih hi₀S t' ht'agree

      have hex : Φ t * Φ b₀ = Φ t' * Φ (Function.update b₀ i (t i)) := by
        have hd := det_eq_of_dep (fun s => Φ (Function.update t i s)) (fun s => Φ (Function.update b₀ i s))
          (h i hii₀ t b₀) (t i) (b₀ i)
        simp only [Function.update_eq_self] at hd
        rw [ht']
        exact hd

      have ht'i₀ : t' i₀ = t i₀ := by rw [ht', Function.update_of_ne (Ne.symm hii₀)]
      have ht'S : ∀ j ∈ S, Function.update b₀ j (t' j) = Function.update b₀ j (t j) := by
        intro j hj
        have hji : j ≠ i := fun h => hiS (h ▸ hj)
        rw [ht', Function.update_of_ne hji]
      rw [Finset.card_insert_of_notMem hiS, pow_succ, ← mul_assoc, mul_comm (Φ t), mul_assoc, hex,
        Finset.prod_insert hiS]
      calc Φ b₀ ^ S.card * (Φ t' * Φ (Function.update b₀ i (t i)))
          = (Φ t' * Φ b₀ ^ S.card) * Φ (Function.update b₀ i (t i)) := by ring
        _ = (Φ (Function.update b₀ i₀ (t' i₀)) * ∏ j ∈ S, Φ (Function.update b₀ j (t' j))) *
              Φ (Function.update b₀ i (t i)) := by rw [hIH]
        _ = Φ (Function.update b₀ i₀ (t i₀)) * (Φ (Function.update b₀ i (t i)) *
              ∏ j ∈ S, Φ (Function.update b₀ j (t j))) := by
            rw [ht'i₀, Finset.prod_congr rfl (fun j hj => by rw [ht'S j hj])]; ring
  have h := main (Finset.univ.erase i₀) (Finset.notMem_erase i₀ _) t (fun j hj hji₀ => absurd (Finset.mem_erase.2 ⟨hji₀, Finset.mem_univ j⟩) hj)
  rwa [Finset.card_erase_of_mem (Finset.mem_univ i₀), Finset.card_univ] at h

end S_Function_mul_pow_card_sub_one_eq_mul_prod_update_of_forall_exists_linearCombination_update_eq_zero
end P2MW

-- merged from Theorems/Thm_Function_mul_pow_card_sub_one_eq_mul_prod_update_of_forall_exists_linearCombination_update_eq_zero.lean
section
set_option autoImplicit false

theorem Function.mul_pow_card_sub_one_eq_mul_prod_update_of_forall_exists_linearCombination_update_eq_zero
    {ι : Type} [Fintype ι] [DecidableEq ι] {X : ι → Type}
    (Φ : (∀ i, X i) → ℂ) (i₀ : ι)
    (h : ∀ i, i ≠ i₀ → ∀ b b' : ∀ j, X j,
      ∃ c : ℂ × ℂ, c ≠ 0 ∧ ∀ t : X i, c.1 * Φ (Function.update b i t) + c.2 * Φ (Function.update b' i t) = 0)
    (b₀ t : ∀ j, X j) :
    Φ t * Φ b₀ ^ (Fintype.card ι - 1) =
      Φ (Function.update b₀ i₀ (t i₀)) * ∏ i ∈ Finset.univ.erase i₀, Φ (Function.update b₀ i (t i)) := by p2m_exact_reverting @_root_.P2MW.S_Function_mul_pow_card_sub_one_eq_mul_prod_update_of_forall_exists_linearCombination_update_eq_zero.solution

end
