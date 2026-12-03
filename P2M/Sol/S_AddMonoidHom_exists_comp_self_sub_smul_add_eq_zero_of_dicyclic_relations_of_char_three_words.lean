import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.LinearAlgebra.RootSystem.Defs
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddMonoidHom_exists_comp_self_sub_smul_add_eq_zero_of_dicyclic_relations_of_char_three_words

set_option autoImplicit false

theorem solution
    {V : Type*} [AddCommGroup V] (α β : V →+ V)
    (hα : ∀ T, α (α T) = -T) (hβ : ∀ T, β (β T) + β T + T = 0) (hαβ : ∀ T, α (β T) = β (β (α T)))
    (m : V →+ V)
    (hm : m = AddMonoidHom.id _ ∨ m = α ∨ m = β ∨ m = β.comp β ∨ m = α.comp β ∨ m = α.comp (β.comp β)) :
    ∃ t : ℤ, (t = -1 ∨ t = 0 ∨ t = 1 ∨ t = 2) ∧ (t = 2 → m = AddMonoidHom.id _) ∧
      ∀ T, m (m T) - t • m T + T = 0 := by

  have hβ3 : ∀ S, β (β (β S)) = S := by
    intro S
    have h1 := hβ (β S)
    have h2 := hβ S
    calc β (β (β S)) = (β (β (β S)) + β (β S) + β S) - (β (β S) + β S + S) + S := by abel
      _ = S := by rw [h1, h2]; abel

  have hββ : ∀ T, β (β (β (β T))) - (-1 : ℤ) • β (β T) + T = 0 := by
    intro T
    rw [hβ3, neg_one_zsmul, sub_neg_eq_add]
    have h2 := hβ T
    calc β T + β (β T) + T = β (β T) + β T + T := by abel
      _ = 0 := h2

  have hαβ2 : ∀ T, α (β (α (β T))) = -T := by
    intro T
    rw [hαβ (α (β T)), hα, map_neg, map_neg, hβ3]

  have hαββ : ∀ T, α (β (β T)) = β (α T) := by
    intro T
    rw [hαβ (β T), hαβ T, hβ3]

  have hβα2 : ∀ T, β (α (β (α T))) = -T := by
    intro T
    rw [hαβ (α T), hα, map_neg, map_neg, map_neg, hβ3]
  rcases hm with rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨2, by norm_num, fun _ => rfl, fun T => by simp [two_zsmul]⟩
  · refine ⟨0, by norm_num, by norm_num, fun T => ?_⟩
    rw [zero_zsmul, sub_zero, hα, neg_add_cancel]
  · refine ⟨-1, by norm_num, by norm_num, fun T => ?_⟩
    rw [neg_one_zsmul, sub_neg_eq_add]; exact hβ T
  · refine ⟨-1, by norm_num, by norm_num, fun T => ?_⟩
    simpa only [AddMonoidHom.comp_apply] using hββ T
  · refine ⟨0, by norm_num, by norm_num, fun T => ?_⟩
    simp only [AddMonoidHom.comp_apply, zero_zsmul, sub_zero]
    rw [hαβ2, neg_add_cancel]
  · refine ⟨0, by norm_num, by norm_num, fun T => ?_⟩
    simp only [AddMonoidHom.comp_apply, zero_zsmul, sub_zero]
    rw [hαββ, hαββ, hβα2, neg_add_cancel]

end S_AddMonoidHom_exists_comp_self_sub_smul_add_eq_zero_of_dicyclic_relations_of_char_three_words
end P2MW

-- merged from Theorems/Thm_AddMonoidHom_exists_comp_self_sub_smul_add_eq_zero_of_dicyclic_relations_of_char_three_words.lean
section
set_option autoImplicit false

theorem AddMonoidHom.exists_comp_self_sub_smul_add_eq_zero_of_dicyclic_relations_of_char_three_words
    {V : Type*} [AddCommGroup V] (α β : V →+ V)
    (hα : ∀ T, α (α T) = -T) (hβ : ∀ T, β (β T) + β T + T = 0) (hαβ : ∀ T, α (β T) = β (β (α T)))
    (m : V →+ V)
    (hm : m = AddMonoidHom.id _ ∨ m = α ∨ m = β ∨ m = β.comp β ∨ m = α.comp β ∨ m = α.comp (β.comp β)) :
    ∃ t : ℤ, (t = -1 ∨ t = 0 ∨ t = 1 ∨ t = 2) ∧ (t = 2 → m = AddMonoidHom.id _) ∧
      ∀ T, m (m T) - t • m T + T = 0 := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidHom_exists_comp_self_sub_smul_add_eq_zero_of_dicyclic_relations_of_char_three_words.solution

end
