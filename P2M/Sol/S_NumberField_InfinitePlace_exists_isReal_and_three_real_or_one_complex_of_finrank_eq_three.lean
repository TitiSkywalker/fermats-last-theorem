import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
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
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Lie.Basic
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
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_InfinitePlace_exists_isReal_and_three_real_or_one_complex_of_finrank_eq_three

set_option autoImplicit false

open NumberField

theorem solution
    (K : Type) [Field K] [NumberField K] (hdeg : Module.finrank ℚ K = 3) :
    ∃ (w₀ : InfinitePlace K) (h₀ : w₀.IsReal),
      (∃ (w₁ w₂ : InfinitePlace K) (h₁ : w₁.IsReal) (h₂ : w₂.IsReal),
          w₀ ≠ w₁ ∧ w₀ ≠ w₂ ∧ w₁ ≠ w₂ ∧ (∀ w : InfinitePlace K, w = w₀ ∨ w = w₁ ∨ w = w₂)) ∨
        (∃ (wC : InfinitePlace K) (hC : wC.IsComplex), ∀ w : InfinitePlace K, w = wC ∨ w = w₀) := by
  classical
  have hsum := NumberField.InfinitePlace.card_add_two_mul_card_eq_rank K
  rw [hdeg] at hsum
  have hcard := NumberField.InfinitePlace.card_eq_nrRealPlaces_add_nrComplexPlaces K
  have hcases : NumberField.InfinitePlace.nrComplexPlaces K = 0 ∨ NumberField.InfinitePlace.nrComplexPlaces K = 1 := by omega
  rcases hcases with h0 | h1
  ·
    have hr3 : NumberField.InfinitePlace.nrRealPlaces K = 3 := by omega
    have hreal : ∀ w : InfinitePlace K, w.IsReal := by
      intro w
      by_contra h
      have hc' : w.IsComplex := NumberField.InfinitePlace.not_isReal_iff_isComplex.mp h
      have hpos : 0 < Fintype.card {w : InfinitePlace K // w.IsComplex} := Fintype.card_pos_iff.mpr ⟨⟨w, hc'⟩⟩
      have : Fintype.card {w : InfinitePlace K // w.IsComplex} = 0 := h0
      omega
    have huniv : (Finset.univ : Finset (InfinitePlace K)).card = 3 := by
      rw [Finset.card_univ, hcard, hr3, h0]
    obtain ⟨x, y, z, hxy, hxz, hyz, hu⟩ := Finset.card_eq_three.mp huniv
    refine ⟨x, hreal x, Or.inl ⟨y, z, hreal y, hreal z, hxy, hxz, hyz, fun w => ?_⟩⟩
    have hw : w ∈ (Finset.univ : Finset (InfinitePlace K)) := Finset.mem_univ w
    rw [hu] at hw
    simpa [Finset.mem_insert, Finset.mem_singleton] using hw
  ·
    have hr1 : NumberField.InfinitePlace.nrRealPlaces K = 1 := by omega
    have hR : Fintype.card {w : InfinitePlace K // w.IsReal} = 1 := hr1
    have hC : Fintype.card {w : InfinitePlace K // w.IsComplex} = 1 := h1
    obtain ⟨⟨w₀, h₀⟩⟩ := Fintype.card_pos_iff.mp (show 0 < Fintype.card {w : InfinitePlace K // w.IsReal} by omega)
    obtain ⟨⟨wC, hwC⟩⟩ := Fintype.card_pos_iff.mp (show 0 < Fintype.card {w : InfinitePlace K // w.IsComplex} by omega)
    have hsR : Subsingleton {w : InfinitePlace K // w.IsReal} := Fintype.card_le_one_iff_subsingleton.mp hR.le
    have hsC : Subsingleton {w : InfinitePlace K // w.IsComplex} := Fintype.card_le_one_iff_subsingleton.mp hC.le
    refine ⟨w₀, h₀, Or.inr ⟨wC, hwC, fun w => ?_⟩⟩
    rcases w.isReal_or_isComplex with hw | hw
    · right
      exact congrArg Subtype.val (hsR.elim ⟨w, hw⟩ ⟨w₀, h₀⟩)
    · left
      exact congrArg Subtype.val (hsC.elim ⟨w, hw⟩ ⟨wC, hwC⟩)

end S_NumberField_InfinitePlace_exists_isReal_and_three_real_or_one_complex_of_finrank_eq_three
end P2MW

-- merged from Theorems/Thm_NumberField_InfinitePlace_exists_isReal_and_three_real_or_one_complex_of_finrank_eq_three.lean
section
set_option autoImplicit false

open NumberField

theorem NumberField.InfinitePlace.exists_isReal_and_three_real_or_one_complex_of_finrank_eq_three
    (K : Type) [Field K] [NumberField K] (hdeg : Module.finrank ℚ K = 3) :
    ∃ (w₀ : InfinitePlace K) (h₀ : w₀.IsReal),
      (∃ (w₁ w₂ : InfinitePlace K) (h₁ : w₁.IsReal) (h₂ : w₂.IsReal),
          w₀ ≠ w₁ ∧ w₀ ≠ w₂ ∧ w₁ ≠ w₂ ∧ (∀ w : InfinitePlace K, w = w₀ ∨ w = w₁ ∨ w = w₂)) ∨
        (∃ (wC : InfinitePlace K) (hC : wC.IsComplex), ∀ w : InfinitePlace K, w = wC ∨ w = w₀) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_InfinitePlace_exists_isReal_and_three_real_or_one_complex_of_finrank_eq_three.solution

end
