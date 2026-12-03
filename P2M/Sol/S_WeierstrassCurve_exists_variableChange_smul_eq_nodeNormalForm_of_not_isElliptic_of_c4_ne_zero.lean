import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WeierstrassCurve_exists_variableChange_smul_eq_nodeNormalForm_of_not_isElliptic_of_c4_ne_zero

set_option maxHeartbeats 6400000
open WeierstrassCurve

theorem solution
    {K : Type*} [Field K] [CharZero K] (W : WeierstrassCurve K)
    (hW : ¬ W.IsElliptic) (hc4 : W.c₄ ≠ 0) :
    ∃ (c : K) (_ : c ≠ 0) (C : WeierstrassCurve.VariableChange K),
      C • W = (⟨0, c, 0, 0, 0⟩ : WeierstrassCurve K) := by
  haveI : Invertible (2:K) := invertibleOfNonzero two_ne_zero
  haveI : Invertible (3:K) := invertibleOfNonzero three_ne_zero
  have hΔ : W.Δ = 0 := by by_contra h; exact hW ⟨isUnit_iff_ne_zero.mpr h⟩

  set W' := W.toShortNF • W with hW'
  have hSNF := W.toShortNF_spec
  have ha1 : W'.a₁ = 0 := hSNF.a₁
  have ha2 : W'.a₂ = 0 := hSNF.a₂
  have ha3 : W'.a₃ = 0 := hSNF.a₃
  have hc4' : W'.c₄ ≠ 0 := by
    rw [hW', variableChange_c₄]; exact mul_ne_zero (pow_ne_zero _ (Units.ne_zero _)) hc4
  have hΔ' : W'.Δ = 0 := by rw [hW', variableChange_Δ, hΔ, mul_zero]
  set A := W'.a₄ with hA_def
  set B := W'.a₆ with hB_def

  have hA : A ≠ 0 := by
    intro h; apply hc4'
    have : W'.c₄ = -48 * A := by
      simp only [c₄, b₂, b₄, ha1, ha2, ha3, hA_def]; ring
    rw [this, h, mul_zero]

  have hDisc : 4 * A^3 + 27 * B^2 = 0 := by
    have hΔeq : W'.Δ = -16 * (4 * A^3 + 27 * B^2) := by
      simp only [Δ, b₂, b₄, b₆, b₈, ha1, ha2, ha3, hA_def, hB_def]; ring
    have h16 : (-16 : K) ≠ 0 := by norm_num
    have := hΔ'.symm.trans hΔeq
    exact (mul_eq_zero.mp this.symm).resolve_left h16

  have hB : B ≠ 0 := by
    intro h; apply hA
    have h4A3 : 4 * A^3 = 0 := by
      have hD := hDisc; rw [h] at hD; linear_combination hD
    exact pow_eq_zero_iff (n:=3) (by norm_num) |>.mp
      ((mul_eq_zero.mp h4A3).resolve_left (by norm_num : (4:K) ≠ 0))

  set x₀ := -3 * B / (2 * A) with hx₀
  have h2A : (2:K) * A ≠ 0 := mul_ne_zero two_ne_zero hA

  have hx₀sq : x₀^2 = -A/3 := by
    rw [hx₀]; field_simp; linear_combination hDisc
  have ha4' : A + 3 * x₀^2 = 0 := by rw [hx₀sq]; ring
  have ha6' : B + A * x₀ + x₀^3 = 0 := by
    have : x₀^3 = x₀ * x₀^2 := by ring
    rw [this, hx₀sq, hx₀]; field_simp; ring
  refine ⟨3 * x₀, ?_, ⟨1, x₀, 0, 0⟩ * W.toShortNF, ?_⟩
  ·
    have hc : (3:K) * x₀ = -9 * B / (2 * A) := by rw [hx₀]; ring
    rw [hc]; exact div_ne_zero (mul_ne_zero (by norm_num : (-9:K) ≠ 0) hB) h2A
  · rw [mul_smul, ← hW']
    refine WeierstrassCurve.ext ?_ ?_ ?_ ?_ ?_
    · simp only [variableChange_a₁, ha1, Units.val_one, inv_one, mul_zero,
        one_mul, add_zero]
    · simp only [variableChange_a₂, ha1, ha2, Units.val_one, inv_one, one_pow,
        one_mul, mul_zero, zero_mul, sub_zero, zero_add]
      ring
    · simp only [variableChange_a₃, ha1, ha3, Units.val_one, inv_one, one_pow,
        one_mul, mul_zero, zero_mul, add_zero]
    · simp only [variableChange_a₄, ha1, ha2, ha3, hA_def, Units.val_one, inv_one,
        one_pow, one_mul, mul_zero, zero_mul, sub_zero, add_zero, zero_add]
      linear_combination ha4'
    · simp only [variableChange_a₆, ha1, ha2, ha3, hA_def, hB_def, Units.val_one,
        inv_one, one_pow, one_mul, mul_zero, zero_mul, sub_zero, add_zero, zero_add]
      linear_combination ha6'

end S_WeierstrassCurve_exists_variableChange_smul_eq_nodeNormalForm_of_not_isElliptic_of_c4_ne_zero
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_exists_variableChange_smul_eq_nodeNormalForm_of_not_isElliptic_of_c4_ne_zero.lean
section
theorem WeierstrassCurve.exists_variableChange_smul_eq_nodeNormalForm_of_not_isElliptic_of_c4_ne_zero
    {K : Type*} [Field K] [CharZero K] (W : WeierstrassCurve K)
    (hW : ¬ W.IsElliptic) (hc4 : W.c₄ ≠ 0) :
    ∃ (c : K) (_ : c ≠ 0) (C : WeierstrassCurve.VariableChange K),
      C • W = (⟨0, c, 0, 0, 0⟩ : WeierstrassCurve K) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_variableChange_smul_eq_nodeNormalForm_of_not_isElliptic_of_c4_ne_zero.solution

end
