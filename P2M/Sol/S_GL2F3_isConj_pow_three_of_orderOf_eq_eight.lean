import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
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
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_GL2F3_isConj_pow_three_of_orderOf_eq_eight
set_option autoImplicit false

namespace FltWs24
namespace GL2F3
abbrev M2 := Matrix (Fin 2) (Fin 2) (ZMod 3)
def X (M : M2) : M2 := !![0, M 0 1; -M 1 0, 0]

set_option maxHeartbeats 32000000 in
set_option maxRecDepth 20000 in
theorem key (a b c d : ZMod 3) :
    ((!![a, b; c, d] : M2) ^ 4 = -1 →
      X !![a, b; c, d] * !![a, b; c, d] = !![a, b; c, d] ^ 3 * X !![a, b; c, d] ∧
      (X !![a, b; c, d]).det ≠ 0 ∧ Matrix.trace (!![a, b; c, d] : M2) ≠ 0) ∧
    ((!![a, b; c, d] : M2) ^ 8 = 1 → (!![a, b; c, d] : M2) ^ 4 ≠ 1 → (!![a, b; c, d] : M2) ^ 4 = -1) := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;> decide

open Matrix in
theorem coe_pow_four_eq_neg_one (g : GL (Fin 2) (ZMod 3)) (hg : orderOf g = 8) :
    ((g : M2)) ^ 4 = -1 := by
  have h8 : (g : M2) ^ 8 = 1 := by
    rw [← Units.val_pow_eq_pow_val, ← hg, pow_orderOf_eq_one, Units.val_one]
  have h4 : (g : M2) ^ 4 ≠ 1 := by
    intro h
    have : g ^ 4 = 1 := Units.ext (by rw [Units.val_pow_eq_pow_val, h, Units.val_one])
    exact absurd this (pow_ne_one_of_lt_orderOf (by norm_num) (by rw [hg]; norm_num))
  have e : (g : M2) = !![(g : M2) 0 0, (g : M2) 0 1; (g : M2) 1 0, (g : M2) 1 1] := Matrix.eta_fin_two _
  rw [e] at h8 h4 ⊢
  exact (key _ _ _ _).2 h8 h4

theorem isConj_pow_three_of_orderOf_eq_eight (g : GL (Fin 2) (ZMod 3)) (hg : orderOf g = 8) :
    IsConj g (g ^ 3) := by
  have h4 := coe_pow_four_eq_neg_one g hg
  have e : (g : M2) = !![(g : M2) 0 0, (g : M2) 0 1; (g : M2) 1 0, (g : M2) 1 1] := Matrix.eta_fin_two _
  have hk := (key ((g : M2) 0 0) ((g : M2) 0 1) ((g : M2) 1 0) ((g : M2) 1 1)).1 (by rw [← e]; exact h4)
  rw [← e] at hk
  obtain ⟨hXM, hdet, -⟩ := hk

  let c : GL (Fin 2) (ZMod 3) := Matrix.GeneralLinearGroup.mkOfDetNeZero (X (g : M2)) hdet
  refine isConj_iff.mpr ⟨c, ?_⟩
  rw [mul_inv_eq_iff_eq_mul]
  apply Units.ext
  show X (g : M2) * (g : M2) = ((g ^ 3 : GL (Fin 2) (ZMod 3)) : M2) * X (g : M2)
  rw [Units.val_pow_eq_pow_val]
  exact hXM

end FltWs24.GL2F3

theorem solution (g : GL (Fin 2) (ZMod 3))
    (hg : orderOf g = 8) : IsConj g (g ^ 3) :=
  FltWs24.GL2F3.isConj_pow_three_of_orderOf_eq_eight g hg

end S_GL2F3_isConj_pow_three_of_orderOf_eq_eight
end P2MW

-- merged from Theorems/Thm_GL2F3_isConj_pow_three_of_orderOf_eq_eight.lean
section
theorem GL2F3.isConj_pow_three_of_orderOf_eq_eight (g : GL (Fin 2) (ZMod 3))
    (hg : orderOf g = 8) : IsConj g (g ^ 3) := by p2m_exact_reverting @_root_.P2MW.S_GL2F3_isConj_pow_three_of_orderOf_eq_eight.solution

end
