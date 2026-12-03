import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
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

namespace P2MW.S_AddMonoidHom_exists_comp_self_sub_smul_add_eq_zero_of_quaternionic_relations_of_char_two_words

set_option autoImplicit false

set_option linter.unusedSimpArgs false in

theorem solution
    {V : Type*} [AddCommGroup V] (σ i j : V →+ V)
    (hσ3 : ∀ T, σ (σ (σ T)) = T) (hi : ∀ T, i (i T) = -T) (hj : ∀ T, j (j T) = -T)
    (hij : ∀ T, i (j T) = -(j (i T))) (hσi : ∀ T, σ (i T) = j (σ T)) (hσj : ∀ T, σ (j T) = j (i (σ T)))
    (hσ : ∀ T, σ (σ T) + σ T + T = 0)
    (m : V →+ V)
    (hm : m = AddMonoidHom.id _ ∨ m = σ ∨ m = σ.comp σ ∨
        m = i ∨ m = i.comp σ ∨ m = i.comp (σ.comp σ) ∨
        m = j ∨ m = j.comp σ ∨ m = j.comp (σ.comp σ) ∨
        m = i.comp j ∨ m = (i.comp j).comp σ ∨ m = (i.comp j).comp (σ.comp σ)) :
    ∃ t : ℤ, (t = -1 ∨ t = 0 ∨ t = 1 ∨ t = 2) ∧ (t = 2 → m = AddMonoidHom.id _) ∧
      ∀ T, m (m T) - t • m T + T = 0 := by
  rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  ·
    refine ⟨2, by norm_num, fun _ => rfl, fun T => ?_⟩
    simp only [map_add, map_zero, map_neg, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.id_apply, hσ3, hi, hj, hij, hσi, hσj, neg_neg, neg_smul, one_smul, zero_smul, sub_neg_eq_add, sub_zero, neg_add_rev]
    abel
  ·
    refine ⟨-1, by norm_num, fun h => absurd h (by norm_num), fun T => ?_⟩
    have E0 := congrArg (fun w => w) (hσ (T))
    simp only [map_add, map_zero, map_neg, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.id_apply, hσ3, hi, hj, hij, hσi, hσj, neg_neg, neg_smul, one_smul, zero_smul, sub_neg_eq_add, sub_zero, neg_add_rev] at E0 ⊢
    linear_combination (norm := abel) E0
  ·
    refine ⟨-1, by norm_num, fun h => absurd h (by norm_num), fun T => ?_⟩
    have E0 := congrArg (fun w => w) (hσ (T))
    simp only [map_add, map_zero, map_neg, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.id_apply, hσ3, hi, hj, hij, hσi, hσj, neg_neg, neg_smul, one_smul, zero_smul, sub_neg_eq_add, sub_zero, neg_add_rev] at E0 ⊢
    linear_combination (norm := abel) E0
  ·
    refine ⟨0, by norm_num, fun h => absurd h (by norm_num), fun T => ?_⟩
    simp only [map_add, map_zero, map_neg, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.id_apply, hσ3, hi, hj, hij, hσi, hσj, neg_neg, neg_smul, one_smul, zero_smul, sub_neg_eq_add, sub_zero, neg_add_rev]
    abel
  ·
    refine ⟨-1, by norm_num, fun h => absurd h (by norm_num), fun T => ?_⟩
    have E0 := congrArg (fun w => j (w)) (hσ (i (σ (σ (T)))))
    simp only [map_add, map_zero, map_neg, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.id_apply, hσ3, hi, hj, hij, hσi, hσj, neg_neg, neg_smul, one_smul, zero_smul, sub_neg_eq_add, sub_zero, neg_add_rev] at E0 ⊢
    have E0' := neg_eq_zero.mpr E0
    simp only [neg_add_rev, neg_neg] at E0'
    linear_combination (norm := abel) E0'
  ·
    refine ⟨1, by norm_num, fun h => absurd h (by norm_num), fun T => ?_⟩
    have E0 := congrArg (fun w => j (i (w))) (hσ (i (σ (T))))
    simp only [map_add, map_zero, map_neg, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.id_apply, hσ3, hi, hj, hij, hσi, hσj, neg_neg, neg_smul, one_smul, zero_smul, sub_neg_eq_add, sub_zero, neg_add_rev] at E0 ⊢
    have E0' := neg_eq_zero.mpr E0
    simp only [neg_add_rev, neg_neg] at E0'
    linear_combination (norm := abel) E0'
  ·
    refine ⟨0, by norm_num, fun h => absurd h (by norm_num), fun T => ?_⟩
    simp only [map_add, map_zero, map_neg, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.id_apply, hσ3, hi, hj, hij, hσi, hσj, neg_neg, neg_smul, one_smul, zero_smul, sub_neg_eq_add, sub_zero, neg_add_rev]
    abel
  ·
    refine ⟨-1, by norm_num, fun h => absurd h (by norm_num), fun T => ?_⟩
    have E0 := congrArg (fun w => j (i (w))) (hσ (i (σ (T))))
    simp only [map_add, map_zero, map_neg, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.id_apply, hσ3, hi, hj, hij, hσi, hσj, neg_neg, neg_smul, one_smul, zero_smul, sub_neg_eq_add, sub_zero, neg_add_rev] at E0 ⊢
    have E0' := neg_eq_zero.mpr E0
    simp only [neg_add_rev, neg_neg] at E0'
    linear_combination (norm := abel) E0'
  ·
    refine ⟨1, by norm_num, fun h => absurd h (by norm_num), fun T => ?_⟩
    have E0 := congrArg (fun w => i (w)) (hσ (i (T)))
    simp only [map_add, map_zero, map_neg, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.id_apply, hσ3, hi, hj, hij, hσi, hσj, neg_neg, neg_smul, one_smul, zero_smul, sub_neg_eq_add, sub_zero, neg_add_rev] at E0 ⊢
    have E0' := neg_eq_zero.mpr E0
    simp only [neg_add_rev, neg_neg] at E0'
    linear_combination (norm := abel) E0'
  ·
    refine ⟨0, by norm_num, fun h => absurd h (by norm_num), fun T => ?_⟩
    simp only [map_add, map_zero, map_neg, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.id_apply, hσ3, hi, hj, hij, hσi, hσj, neg_neg, neg_smul, one_smul, zero_smul, sub_neg_eq_add, sub_zero, neg_add_rev]
    abel
  ·
    refine ⟨1, by norm_num, fun h => absurd h (by norm_num), fun T => ?_⟩
    have E0 := congrArg (fun w => i (w)) (hσ (i (T)))
    simp only [map_add, map_zero, map_neg, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.id_apply, hσ3, hi, hj, hij, hσi, hσj, neg_neg, neg_smul, one_smul, zero_smul, sub_neg_eq_add, sub_zero, neg_add_rev] at E0 ⊢
    have E0' := neg_eq_zero.mpr E0
    simp only [neg_add_rev, neg_neg] at E0'
    linear_combination (norm := abel) E0'
  ·
    refine ⟨-1, by norm_num, fun h => absurd h (by norm_num), fun T => ?_⟩
    have E0 := congrArg (fun w => j (w)) (hσ (i (σ (σ (T)))))
    simp only [map_add, map_zero, map_neg, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.id_apply, hσ3, hi, hj, hij, hσi, hσj, neg_neg, neg_smul, one_smul, zero_smul, sub_neg_eq_add, sub_zero, neg_add_rev] at E0 ⊢
    have E0' := neg_eq_zero.mpr E0
    simp only [neg_add_rev, neg_neg] at E0'
    linear_combination (norm := abel) E0'

end S_AddMonoidHom_exists_comp_self_sub_smul_add_eq_zero_of_quaternionic_relations_of_char_two_words
end P2MW

-- merged from Theorems/Thm_AddMonoidHom_exists_comp_self_sub_smul_add_eq_zero_of_quaternionic_relations_of_char_two_words.lean
section
set_option autoImplicit false

theorem AddMonoidHom.exists_comp_self_sub_smul_add_eq_zero_of_quaternionic_relations_of_char_two_words
    {V : Type*} [AddCommGroup V] (σ i j : V →+ V)
    (hσ3 : ∀ T, σ (σ (σ T)) = T) (hi : ∀ T, i (i T) = -T) (hj : ∀ T, j (j T) = -T)
    (hij : ∀ T, i (j T) = -(j (i T))) (hσi : ∀ T, σ (i T) = j (σ T)) (hσj : ∀ T, σ (j T) = j (i (σ T)))
    (hσ : ∀ T, σ (σ T) + σ T + T = 0)
    (m : V →+ V)
    (hm : m = AddMonoidHom.id _ ∨ m = σ ∨ m = σ.comp σ ∨
        m = i ∨ m = i.comp σ ∨ m = i.comp (σ.comp σ) ∨
        m = j ∨ m = j.comp σ ∨ m = j.comp (σ.comp σ) ∨
        m = i.comp j ∨ m = (i.comp j).comp σ ∨ m = (i.comp j).comp (σ.comp σ)) :
    ∃ t : ℤ, (t = -1 ∨ t = 0 ∨ t = 1 ∨ t = 2) ∧ (t = 2 → m = AddMonoidHom.id _) ∧
      ∀ T, m (m T) - t • m T + T = 0 := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidHom_exists_comp_self_sub_smul_add_eq_zero_of_quaternionic_relations_of_char_two_words.solution

end
