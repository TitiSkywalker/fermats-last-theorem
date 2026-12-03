import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Finset_sum_neg_one_pow_mul_sum_strictMono_sum_ite_eq_sum

set_option autoImplicit false

universe u v

open Finset

namespace AltChainCount

variable {ι : Type u} [Fintype ι] [LinearOrder ι]

theorem card_filter_strictMono_eq_choose (P : Finset ι) (p : ℕ)
    [DecidablePred (fun s : {s : Fin (p + 1) → ι // StrictMono s} => ∀ j, s.1 j ∈ P)] :
    (univ.filter (fun s : {s : Fin (p + 1) → ι // StrictMono s} => ∀ j, s.1 j ∈ P)).card = P.card.choose (p + 1) := by
  classical
  rw [← Finset.card_powersetCard (p + 1) P]
  refine Finset.card_bij (fun s _ => (univ : Finset (Fin (p + 1))).image s.1) ?_ ?_ ?_
  · intro s hs
    rw [mem_filter] at hs
    rw [mem_powersetCard]
    refine ⟨?_, ?_⟩
    · intro x hx
      obtain ⟨j, -, rfl⟩ := mem_image.mp hx
      exact hs.2 j
    · rw [card_image_of_injective _ s.2.injective, card_univ, Fintype.card_fin]
  · intro s hs s' hs' heq
    have heq' : (univ : Finset (Fin (p + 1))).image s.1 = (univ : Finset (Fin (p + 1))).image s'.1 := heq
    apply Subtype.ext
    have h1 : ∀ j, s.1 j ∈ (univ : Finset (Fin (p + 1))).image s.1 := fun j => mem_image_of_mem _ (mem_univ j)
    have h2 : ∀ j, s'.1 j ∈ (univ : Finset (Fin (p + 1))).image s.1 := fun j => by
      rw [heq']; exact mem_image_of_mem _ (mem_univ j)
    have hc : ((univ : Finset (Fin (p + 1))).image s.1).card = p + 1 := by
      rw [card_image_of_injective _ s.2.injective, card_univ, Fintype.card_fin]
    rw [orderEmbOfFin_unique hc h1 s.2, orderEmbOfFin_unique hc h2 s'.2]
  · intro t ht
    rw [mem_powersetCard] at ht
    refine ⟨⟨t.orderEmbOfFin ht.2, (t.orderEmbOfFin ht.2).strictMono⟩, ?_, ?_⟩
    · rw [mem_filter]
      exact ⟨mem_univ _, fun j => ht.1 (orderEmbOfFin_mem t ht.2 j)⟩
    · apply coe_injective
      rw [coe_image, coe_univ, Set.image_univ]
      exact range_orderEmbOfFin t ht.2

theorem sum_neg_one_pow_mul_card_filter_eq_one (P : Finset ι) (hP : P.Nonempty) (N : ℕ)
    (hN : Fintype.card ι ≤ N)
    [∀ p, DecidablePred (fun s : {s : Fin (p + 1) → ι // StrictMono s} => ∀ j, s.1 j ∈ P)] :
    ∑ p ∈ range N, (-1 : ℤ) ^ p *
      ((univ.filter (fun s : {s : Fin (p + 1) → ι // StrictMono s} => ∀ j, s.1 j ∈ P)).card : ℤ) = 1 := by
  have hm : P.card ≠ 0 := by rw [Finset.card_ne_zero]; exact hP
  have hmN : P.card ≤ N := (card_le_univ P).trans hN
  simp_rw [card_filter_strictMono_eq_choose]
  have key : ∑ j ∈ range (P.card + 1), (-1 : ℤ) ^ j * (P.card.choose j : ℤ) = 0 :=
    Int.alternating_sum_range_choose_of_ne hm
  have hvan : ∀ j, P.card < j → (P.card.choose j : ℤ) = 0 := fun j hj => by
    rw [Nat.choose_eq_zero_of_lt hj]; rfl
  have h1 : ∑ p ∈ range N, (-1 : ℤ) ^ p * (P.card.choose (p + 1) : ℤ) =
      ∑ p ∈ range P.card, (-1 : ℤ) ^ p * (P.card.choose (p + 1) : ℤ) := by
    obtain ⟨d, rfl⟩ : ∃ d, N = P.card + d := ⟨N - P.card, by omega⟩
    rw [Finset.sum_range_add]
    conv_rhs => rw [← add_zero (∑ p ∈ range P.card, (-1 : ℤ) ^ p * (P.card.choose (p + 1) : ℤ))]
    congr 1
    refine Finset.sum_eq_zero (fun x _ => ?_)
    rw [hvan _ (by omega), mul_zero]
  rw [h1]
  rw [Finset.sum_range_succ'] at key
  simp only [Nat.choose_zero_right, Nat.cast_one, pow_zero, one_mul] at key
  have : ∑ p ∈ range P.card, (-1 : ℤ) ^ (p + 1) * (P.card.choose (p + 1) : ℤ) =
      -∑ p ∈ range P.card, (-1 : ℤ) ^ p * (P.card.choose (p + 1) : ℤ) := by
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl (fun p _ => by ring)
  rw [this] at key
  linarith

end AltChainCount

open Classical in

theorem solution
    {ι : Type u} [Fintype ι] [LinearOrder ι] {β : Type v} (T : Finset β) (a : β → ℤ)
    (mem : ι → β → Prop) (hcov : ∀ y ∈ T, ∃ i, mem i y) (N : ℕ) (hN : Fintype.card ι ≤ N) :
    ∑ p ∈ Finset.range N, (-1 : ℤ) ^ p *
        ∑ s : {s : Fin (p + 1) → ι // StrictMono s}, ∑ y ∈ T, (if ∀ j, mem (s.1 j) y then a y else 0) =
      ∑ y ∈ T, a y := by
  classical

  have hx : ∀ p : ℕ, ∑ s : {s : Fin (p + 1) → ι // StrictMono s}, ∑ y ∈ T, (if ∀ j, mem (s.1 j) y then a y else 0) =
      ∑ y ∈ T, a y * ((univ.filter (fun s : {s : Fin (p + 1) → ι // StrictMono s} =>
        ∀ j, s.1 j ∈ univ.filter (fun i => mem i y))).card : ℤ) := by
    intro p
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl (fun y _ => ?_)
    rw [Finset.card_filter, Nat.cast_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun s _ => ?_)
    simp only [mem_filter, mem_univ, true_and]
    split_ifs <;> simp
  simp_rw [hx, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun y hy => ?_)
  have hP : (univ.filter (fun i => mem i y)).Nonempty := by
    obtain ⟨i, hi⟩ := hcov y hy
    exact ⟨i, by simp [hi]⟩
  have := AltChainCount.sum_neg_one_pow_mul_card_filter_eq_one (univ.filter (fun i => mem i y)) hP N hN
  calc ∑ p ∈ range N, (-1 : ℤ) ^ p * (a y * ((univ.filter (fun s : {s : Fin (p + 1) → ι // StrictMono s} =>
          ∀ j, s.1 j ∈ univ.filter (fun i => mem i y))).card : ℤ))
      = a y * ∑ p ∈ range N, (-1 : ℤ) ^ p * ((univ.filter (fun s : {s : Fin (p + 1) → ι // StrictMono s} =>
          ∀ j, s.1 j ∈ univ.filter (fun i => mem i y))).card : ℤ) := by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun p _ => by ring)
    _ = a y := by rw [this, mul_one]

end S_Finset_sum_neg_one_pow_mul_sum_strictMono_sum_ite_eq_sum
end P2MW

-- merged from Theorems/Thm_Finset_sum_neg_one_pow_mul_sum_strictMono_sum_ite_eq_sum.lean
section
set_option autoImplicit false

universe u v

open Classical in

theorem Finset.sum_neg_one_pow_mul_sum_strictMono_sum_ite_eq_sum
    {ι : Type u} [Fintype ι] [LinearOrder ι] {β : Type v} (T : Finset β) (a : β → ℤ)
    (mem : ι → β → Prop) (hcov : ∀ y ∈ T, ∃ i, mem i y) (N : ℕ) (hN : Fintype.card ι ≤ N) :
    ∑ p ∈ Finset.range N, (-1 : ℤ) ^ p *
        ∑ s : {s : Fin (p + 1) → ι // StrictMono s}, ∑ y ∈ T, (if ∀ j, mem (s.1 j) y then a y else 0) =
      ∑ y ∈ T, a y := by p2m_exact_reverting @_root_.P2MW.S_Finset_sum_neg_one_pow_mul_sum_strictMono_sum_ite_eq_sum.solution

end
