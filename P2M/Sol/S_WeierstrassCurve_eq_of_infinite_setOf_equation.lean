import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WeierstrassCurve_eq_of_infinite_setOf_equation

set_option autoImplicit false

open Polynomial

namespace WeqRigid

variable {F : Type*} [Field F]

noncomputable def R (a₁ a₂ a₃ a₄ a₆ A B C' D E : F) : F[X] :=
  C (-A ^ 2) * X ^ 5
  + C (-A ^ 2 * a₂ - 2 * A * B + A * C' * a₁ + C' ^ 2) * X ^ 4
  + C (-A ^ 2 * a₄ - 2 * A * B * a₂ + A * C' * a₃ + A * D * a₁ - B ^ 2 + B * C' * a₁ + 2 * C' * D) * X ^ 3
  + C (-A ^ 2 * a₆ - 2 * A * B * a₄ + A * D * a₃ + A * E * a₁ - B ^ 2 * a₂ + B * C' * a₃ + B * D * a₁
        + 2 * C' * E + D ^ 2) * X ^ 2
  + C (-2 * A * B * a₆ + A * E * a₃ - B ^ 2 * a₄ + B * D * a₃ + B * E * a₁ + 2 * D * E) * X
  + C (-B ^ 2 * a₆ + B * E * a₃ + E ^ 2)

theorem eval_R (a₁ a₂ a₃ a₄ a₆ A B C' D E x : F) :
    (R a₁ a₂ a₃ a₄ a₆ A B C' D E).eval x =
      (-A ^ 2) * x ^ 5
      + (-A ^ 2 * a₂ - 2 * A * B + A * C' * a₁ + C' ^ 2) * x ^ 4
      + (-A ^ 2 * a₄ - 2 * A * B * a₂ + A * C' * a₃ + A * D * a₁ - B ^ 2 + B * C' * a₁ + 2 * C' * D) * x ^ 3
      + (-A ^ 2 * a₆ - 2 * A * B * a₄ + A * D * a₃ + A * E * a₁ - B ^ 2 * a₂ + B * C' * a₃ + B * D * a₁
          + 2 * C' * E + D ^ 2) * x ^ 2
      + (-2 * A * B * a₆ + A * E * a₃ - B ^ 2 * a₄ + B * D * a₃ + B * E * a₁ + 2 * D * E) * x
      + (-B ^ 2 * a₆ + B * E * a₃ + E ^ 2) := by
  simp only [R, eval_add, eval_mul, eval_C, eval_pow, eval_X]

theorem coeff_R_five (a₁ a₂ a₃ a₄ a₆ A B C' D E : F) :
    (R a₁ a₂ a₃ a₄ a₆ A B C' D E).coeff 5 = -A ^ 2 := by
  rw [R]; simp only [coeff_add, coeff_C_mul_X_pow, coeff_C_mul_X, coeff_C]; norm_num

theorem coeff_R_four (a₁ a₂ a₃ a₄ a₆ A B C' D E : F) :
    (R a₁ a₂ a₃ a₄ a₆ A B C' D E).coeff 4 = -A ^ 2 * a₂ - 2 * A * B + A * C' * a₁ + C' ^ 2 := by
  rw [R]; simp only [coeff_add, coeff_C_mul_X_pow, coeff_C_mul_X, coeff_C]; norm_num

theorem coeff_R_three (a₁ a₂ a₃ a₄ a₆ A B C' D E : F) :
    (R a₁ a₂ a₃ a₄ a₆ A B C' D E).coeff 3 =
      -A ^ 2 * a₄ - 2 * A * B * a₂ + A * C' * a₃ + A * D * a₁ - B ^ 2 + B * C' * a₁ + 2 * C' * D := by
  rw [R]; simp only [coeff_add, coeff_C_mul_X_pow, coeff_C_mul_X, coeff_C]; norm_num

theorem coeff_R_two (a₁ a₂ a₃ a₄ a₆ A B C' D E : F) :
    (R a₁ a₂ a₃ a₄ a₆ A B C' D E).coeff 2 =
      -A ^ 2 * a₆ - 2 * A * B * a₄ + A * D * a₃ + A * E * a₁ - B ^ 2 * a₂ + B * C' * a₃ + B * D * a₁
          + 2 * C' * E + D ^ 2 := by
  rw [R]; simp only [coeff_add, coeff_C_mul_X_pow, coeff_C_mul_X, coeff_C]; norm_num

theorem coeff_R_zero (a₁ a₂ a₃ a₄ a₆ A B C' D E : F) :
    (R a₁ a₂ a₃ a₄ a₆ A B C' D E).coeff 0 = -B ^ 2 * a₆ + B * E * a₃ + E ^ 2 := by
  rw [R]; simp only [coeff_add, coeff_C_mul_X_pow, coeff_C_mul_X, coeff_C]; norm_num

theorem all_zero_of_R_eq_zero {a₁ a₂ a₃ a₄ a₆ A B C' D E : F}
    (h : R a₁ a₂ a₃ a₄ a₆ A B C' D E = 0) : A = 0 ∧ B = 0 ∧ C' = 0 ∧ D = 0 ∧ E = 0 := by
  have h5 := coeff_R_five a₁ a₂ a₃ a₄ a₆ A B C' D E
  have h4 := coeff_R_four a₁ a₂ a₃ a₄ a₆ A B C' D E
  have h3 := coeff_R_three a₁ a₂ a₃ a₄ a₆ A B C' D E
  have h2 := coeff_R_two a₁ a₂ a₃ a₄ a₆ A B C' D E
  have h0 := coeff_R_zero a₁ a₂ a₃ a₄ a₆ A B C' D E
  rw [h, coeff_zero] at h5 h4 h3 h2 h0
  have hA : A = 0 := pow_eq_zero_iff (two_ne_zero) |>.1 (by linear_combination h5)
  subst hA
  have hC : C' = 0 := pow_eq_zero_iff (two_ne_zero) |>.1 (by linear_combination -h4)
  subst hC
  have hB : B = 0 := pow_eq_zero_iff (two_ne_zero) |>.1 (by linear_combination h3)
  subst hB
  have hD : D = 0 := pow_eq_zero_iff (two_ne_zero) |>.1 (by linear_combination -h2)
  subst hD
  have hE : E = 0 := pow_eq_zero_iff (two_ne_zero) |>.1 (by linear_combination -h0)
  exact ⟨rfl, rfl, rfl, rfl, hE⟩

theorem isRoot_R (W V : WeierstrassCurve F) {x y : F}
    (hW : W.toAffine.Equation x y) (hV : V.toAffine.Equation x y) :
    (R W.a₁ W.a₂ W.a₃ W.a₄ W.a₆ (W.a₁ - V.a₁) (W.a₃ - V.a₃) (W.a₂ - V.a₂) (W.a₄ - V.a₄) (W.a₆ - V.a₆)).IsRoot x := by
  rw [WeierstrassCurve.Affine.equation_iff] at hW hV
  rw [IsRoot.def, eval_R]
  linear_combination
    (((W.a₁ - V.a₁) * x + (W.a₃ - V.a₃)) ^ 2
      + (-(((W.a₁ - V.a₁) * x + (W.a₃ - V.a₃)) * y + ((W.a₂ - V.a₂) * x ^ 2 + (W.a₄ - V.a₄) * x + (W.a₆ - V.a₆)))
        - (W.a₁ * x + W.a₃) * ((W.a₁ - V.a₁) * x + (W.a₃ - V.a₃)))) * hW
    + ((((W.a₁ - V.a₁) * x + (W.a₃ - V.a₃)) * y + ((W.a₂ - V.a₂) * x ^ 2 + (W.a₄ - V.a₄) * x + (W.a₆ - V.a₆)))
        + (W.a₁ * x + W.a₃) * ((W.a₁ - V.a₁) * x + (W.a₃ - V.a₃))) * hV

theorem ordinates_finite (W : WeierstrassCurve F) (x : F) : {y : F | W.toAffine.Equation x y}.Finite := by
  by_cases hne : ∃ y₁, W.toAffine.Equation x y₁
  · obtain ⟨y₁, h₁⟩ := hne
    apply (Set.toFinite ({y₁, -y₁ - (W.a₁ * x + W.a₃)} : Set F)).subset
    intro y hy
    rw [Set.mem_setOf_eq, WeierstrassCurve.Affine.equation_iff] at hy
    rw [WeierstrassCurve.Affine.equation_iff] at h₁
    have hprod : (y - y₁) * (y + y₁ + (W.a₁ * x + W.a₃)) = 0 := by linear_combination hy - h₁
    rcases mul_eq_zero.1 hprod with h | h
    · left; linear_combination h
    · right; rw [Set.mem_singleton_iff]; linear_combination h
  · exact Set.finite_empty.subset (fun y hy => (hne ⟨y, hy⟩).elim)

end WeqRigid

namespace WeierstrassCurve p2m_export "WeierstrassCurve" "Affine a₃ a₁ a₄ a₂ a₆ toAffine Affine.equation_iff" end WeierstrassCurve
p2m_open_scoped "WeierstrassCurve" in
open WeqRigid in
theorem WeierstrassCurve.eq_of_infinite_setOf_equation
    {F : Type*} [Field F] {W V : WeierstrassCurve F}
    (h : {xy : F × F | W.toAffine.Equation xy.1 xy.2 ∧ V.toAffine.Equation xy.1 xy.2}.Infinite) :
    W = V := by
  set S := {xy : F × F | W.toAffine.Equation xy.1 xy.2 ∧ V.toAffine.Equation xy.1 xy.2} with hS
  by_cases hx : (Prod.fst '' S).Infinite
  ·
    have hR : R W.a₁ W.a₂ W.a₃ W.a₄ W.a₆ (W.a₁ - V.a₁) (W.a₃ - V.a₃) (W.a₂ - V.a₂) (W.a₄ - V.a₄) (W.a₆ - V.a₆) = 0 := by
      apply Polynomial.eq_zero_of_infinite_isRoot
      apply hx.mono
      rintro x ⟨⟨x', y⟩, ⟨hW, hV⟩, rfl⟩
      exact isRoot_R W V hW hV
    obtain ⟨hA, hB, hC, hD, hE⟩ := all_zero_of_R_eq_zero hR
    ext
    · linear_combination hA
    · linear_combination hC
    · linear_combination hB
    · linear_combination hD
    · linear_combination hE
  ·
    exfalso
    apply h
    have hfin : (Prod.fst '' S).Finite := Set.not_infinite.1 hx
    apply (hfin.biUnion (t := fun x => (fun y => (x, y)) '' {y : F | W.toAffine.Equation x y})
      (fun x _ => (ordinates_finite W x).image _)).subset
    rintro ⟨x, y⟩ ⟨hW, hV⟩
    simp only [Set.mem_iUnion, Set.mem_image]
    exact ⟨x, ⟨(x, y), ⟨hW, hV⟩, rfl⟩, y, hW, rfl⟩

theorem solution
    {F : Type*} [Field F] {W V : WeierstrassCurve F}
    (h : {xy : F × F | W.toAffine.Equation xy.1 xy.2 ∧ V.toAffine.Equation xy.1 xy.2}.Infinite) :
    W = V :=
  WeierstrassCurve.eq_of_infinite_setOf_equation h

end S_WeierstrassCurve_eq_of_infinite_setOf_equation
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_eq_of_infinite_setOf_equation.lean
section
theorem WeierstrassCurve.eq_of_infinite_setOf_equation
    {F : Type*} [Field F] {W V : WeierstrassCurve F}
    (h : {xy : F × F | W.toAffine.Equation xy.1 xy.2 ∧ V.toAffine.Equation xy.1 xy.2}.Infinite) :
    W = V := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_eq_of_infinite_setOf_equation.solution

end
