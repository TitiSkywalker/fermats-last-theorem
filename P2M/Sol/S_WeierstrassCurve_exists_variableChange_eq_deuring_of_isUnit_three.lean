import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.ClassGroup.Basic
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WeierstrassCurve_exists_variableChange_eq_deuring_of_isUnit_three

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

open WeierstrassCurve WeierstrassCurve.Affine

namespace P2MKcDeuringLocal

variable {M : Type*} [Field M]

section Deuring

variable {R : Type*} [CommRing R] (α : R)

lemma deuring_Δ : (⟨α, 0, 1, 0, 0⟩ : WeierstrassCurve R).Δ = α ^ 3 - 27 := by
  simp only [WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆,
    WeierstrassCurve.b₈]
  ring

lemma deuring_c₄ : (⟨α, 0, 1, 0, 0⟩ : WeierstrassCurve R).c₄ = α * (α ^ 3 - 24) := by
  simp only [WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄]
  ring

lemma deuring_map {S : Type*} [CommRing S] (φ : R →+* S) :
    (⟨α, 0, 1, 0, 0⟩ : WeierstrassCurve R).map φ = ⟨φ α, 0, 1, 0, 0⟩ := by
  simp only [WeierstrassCurve.map, map_zero, map_one]

lemma j_deuring_mul {F : Type*} [Field F] (α : F) [(⟨α, 0, 1, 0, 0⟩ : WeierstrassCurve F).IsElliptic] :
    (⟨α, 0, 1, 0, 0⟩ : WeierstrassCurve F).j * (α ^ 3 - 27) = α ^ 3 * (α ^ 3 - 24) ^ 3 := by
  set V : WeierstrassCurve F := ⟨α, 0, 1, 0, 0⟩ with hV
  have hjΔ : V.j * V.Δ = V.c₄ ^ 3 := by
    rw [WeierstrassCurve.j, mul_comm, ← mul_assoc, ← coe_Δ', Units.mul_inv, one_mul]
  rw [deuring_Δ, deuring_c₄] at hjΔ
  linear_combination hjΔ

end Deuring

section Val

variable (A : ValuationSubring M)

lemma val_natCast_le (n : ℕ) : A.valuation (n : M) ≤ 1 := by
  rw [show (n : M) = ((n : A) : M) by simp]
  exact A.valuation_le_one _

lemma val_alpha {j α : M} (hj : A.valuation j ≤ 1) (h3 : A.valuation (3 : M) = 1)
    (hjα : j * (α ^ 3 - 27) = α ^ 3 * (α ^ 3 - 24) ^ 3) :
    A.valuation α ≤ 1 ∧ A.valuation (α ^ 3 - 27) = 1 := by
  have h27 : A.valuation (27 : M) = 1 := by
    rw [show (27 : M) = 3 ^ 3 by norm_num, Valuation.map_pow, h3, one_pow]
  have h24 : A.valuation (24 : M) ≤ 1 := by
    have := val_natCast_le A 24; simpa using this

  have hle : A.valuation α ≤ 1 := by
    by_contra h
    push Not at h
    have h3α : 1 < A.valuation α ^ 3 := one_lt_pow₀ h (by norm_num)
    have hα27 : A.valuation (α ^ 3 - 27) = A.valuation α ^ 3 := by
      rw [sub_eq_add_neg, Valuation.map_add_eq_of_lt_left, Valuation.map_pow]
      rw [Valuation.map_neg, h27, Valuation.map_pow]; exact h3α
    have hα24 : A.valuation (α ^ 3 - 24) = A.valuation α ^ 3 := by
      rw [sub_eq_add_neg, Valuation.map_add_eq_of_lt_left, Valuation.map_pow]
      rw [Valuation.map_neg, Valuation.map_pow]; exact lt_of_le_of_lt h24 h3α
    have hL : A.valuation (j * (α ^ 3 - 27)) ≤ A.valuation α ^ 3 := by
      rw [Valuation.map_mul, hα27]
      calc A.valuation j * A.valuation α ^ 3 ≤ 1 * A.valuation α ^ 3 := mul_le_mul_left hj _
        _ = A.valuation α ^ 3 := one_mul _
    have hR : A.valuation (α ^ 3 * (α ^ 3 - 24) ^ 3) = A.valuation α ^ 12 := by
      rw [Valuation.map_mul, Valuation.map_pow, Valuation.map_pow, hα24, ← pow_mul, ← pow_add]
    rw [hjα, hR] at hL
    have : A.valuation α ^ 3 < A.valuation α ^ 12 := pow_lt_pow_right₀ h (by norm_num)
    exact absurd (lt_of_le_of_lt hL this) (lt_irrefl _)
  refine ⟨hle, ?_⟩

  have hle27 : A.valuation (α ^ 3 - 27) ≤ 1 := by
    rw [sub_eq_add_neg]
    refine le_trans (Valuation.map_add _ _ _) (max_le ?_ ?_)
    · rw [Valuation.map_pow]; exact pow_le_one₀ zero_le' hle
    · rw [Valuation.map_neg, h27]
  rcases lt_or_eq_of_le hle27 with h | h
  · exfalso

    set m : M := α ^ 3 - 27 with hm
    have hα3 : α ^ 3 = 27 + m := by rw [hm]; ring
    have h1 : A.valuation (27 + m) = 1 := by
      rw [Valuation.map_add_eq_of_lt_left, h27]; rw [h27]; exact h
    have h2 : A.valuation (3 + m) = 1 := by
      rw [Valuation.map_add_eq_of_lt_left, h3]; rw [h3]; exact h
    have hR : A.valuation (α ^ 3 * (α ^ 3 - 24) ^ 3) = 1 := by
      rw [hα3, show (27 : M) + m - 24 = 3 + m by ring, Valuation.map_mul, Valuation.map_pow, h1, h2,
        one_pow, one_mul]
    have hL : A.valuation (j * (α ^ 3 - 27)) < 1 := by
      rw [Valuation.map_mul]
      calc A.valuation j * A.valuation (α ^ 3 - 27) ≤ 1 * A.valuation (α ^ 3 - 27) :=
            mul_le_mul_left hj _
        _ = A.valuation (α ^ 3 - 27) := one_mul _
        _ < 1 := h
    rw [hjα, hR] at hL
    exact lt_irrefl _ hL
  · exact h

end Val

section Flex

variable [DecidableEq M] (E : WeierstrassCurve M) [E.IsElliptic]

lemma flex_of_order_three {x₀ y₀ : M} (hP : E.toAffine.Nonsingular x₀ y₀)
    (h3P : (3 : ℕ) • Point.some x₀ y₀ hP = 0) :
    2 * y₀ + E.a₁ * x₀ + E.a₃ ≠ 0 ∧
      ((3 * x₀ ^ 2 + 2 * E.a₂ * x₀ + E.a₄ - E.a₁ * y₀) / (2 * y₀ + E.a₁ * x₀ + E.a₃)) ^ 2 +
        E.a₁ * ((3 * x₀ ^ 2 + 2 * E.a₂ * x₀ + E.a₄ - E.a₁ * y₀) / (2 * y₀ + E.a₁ * x₀ + E.a₃)) -
        E.a₂ = 3 * x₀ := by
  have h3 : Point.some x₀ y₀ hP + Point.some x₀ y₀ hP + Point.some x₀ y₀ hP = 0 := by
    rw [← h3P, show (3 : ℕ) = 2 + 1 from rfl, succ_nsmul, two_nsmul]
  have h2P : Point.some x₀ y₀ hP + Point.some x₀ y₀ hP = -Point.some x₀ y₀ hP :=
    eq_neg_of_add_eq_zero_left h3
  have hnegY : E.toAffine.negY x₀ y₀ = -y₀ - E.a₁ * x₀ - E.a₃ := rfl
  have hy : y₀ ≠ E.toAffine.negY x₀ y₀ := by
    intro hy
    have h0 : Point.some x₀ y₀ hP + Point.some x₀ y₀ hP = 0 := Point.add_self_of_Y_eq hy
    rw [h0] at h2P
    exact Point.some_ne_zero _ (neg_eq_zero.mp h2P.symm)
  have hD : y₀ - E.toAffine.negY x₀ y₀ = 2 * y₀ + E.a₁ * x₀ + E.a₃ := by rw [hnegY]; ring
  have hd : 2 * y₀ + E.a₁ * x₀ + E.a₃ ≠ 0 := by rw [← hD]; exact sub_ne_zero.mpr hy
  refine ⟨hd, ?_⟩
  rw [Point.add_self_of_Y_ne hy, Affine.Point.neg_some] at h2P
  have hX := (Point.some.inj h2P).1
  rw [Affine.slope_of_Y_ne rfl hy, hD, Affine.addX] at hX
  have e1 : E.toAffine.a₁ = E.a₁ := rfl
  have e2 : E.toAffine.a₂ = E.a₂ := rfl
  have e4 : E.toAffine.a₄ = E.a₄ := rfl
  rw [e1, e2, e4] at hX
  linear_combination hX

end Flex

theorem main [DecidableEq M] (A : ValuationSubring M) (h3 : IsUnit (3 : A))
    (E : WeierstrassCurve M) [E.IsElliptic] (hj : E.j ∈ A)
    {x₀ y₀ : M} (hP : E.toAffine.Nonsingular x₀ y₀) (h3P : (3 : ℕ) • Point.some x₀ y₀ hP = 0)
    {c : M} (hc : c ^ 3 = 2 * y₀ + E.a₁ * x₀ + E.a₃) :
    ∃ (α : A) (κ : VariableChange M),
      IsUnit (⟨α, 0, 1, 0, 0⟩ : WeierstrassCurve A).Δ ∧
      (κ.u : M) = c ∧ κ.r = x₀ ∧
      κ.s = (3 * x₀ ^ 2 + 2 * E.a₂ * x₀ + E.a₄ - E.a₁ * y₀) / (2 * y₀ + E.a₁ * x₀ + E.a₃) ∧
      κ.t = y₀ ∧
      κ • E = (⟨α, 0, 1, 0, 0⟩ : WeierstrassCurve A).map A.subtype := by
  obtain ⟨hd, hflex⟩ := flex_of_order_three E hP h3P
  set d : M := 2 * y₀ + E.a₁ * x₀ + E.a₃ with hd_def
  set n : M := 3 * x₀ ^ 2 + 2 * E.a₂ * x₀ + E.a₄ - E.a₁ * y₀ with hn_def
  set m : M := n / d with hm_def
  have hmd : m * d = n := div_mul_cancel₀ _ hd
  have hc0 : c ≠ 0 := by
    intro h; apply hd; rw [← hc, h]; ring
  have heq : y₀ ^ 2 + E.a₁ * x₀ * y₀ + E.a₃ * y₀ = x₀ ^ 3 + E.a₂ * x₀ ^ 2 + E.a₄ * x₀ + E.a₆ :=
    (equation_iff x₀ y₀).mp hP.1

  set α₀ : M := (E.a₁ + 2 * m) / c with hα₀
  set κ : VariableChange M := ⟨Units.mk0 c hc0, x₀, m, y₀⟩ with hκ
  have hκE : κ • E = (⟨α₀, 0, 1, 0, 0⟩ : WeierstrassCurve M) := by
    ext
    · simp only [variableChange_a₁, hκ, Units.val_inv_eq_inv_val, Units.val_mk0, hα₀]
      field_simp
    · simp only [variableChange_a₂, hκ, Units.val_inv_eq_inv_val, Units.val_mk0]
      rw [show E.a₂ - m * E.a₁ + 3 * x₀ - m ^ 2 = 0 by linear_combination -hflex, mul_zero]
    · simp only [variableChange_a₃, hκ, Units.val_inv_eq_inv_val, Units.val_mk0]
      rw [show E.a₃ + x₀ * E.a₁ + 2 * y₀ = c ^ 3 by rw [hc]; ring, inv_pow,
        inv_mul_cancel₀ (pow_ne_zero 3 hc0)]
    · simp only [variableChange_a₄, hκ, Units.val_inv_eq_inv_val, Units.val_mk0]
      rw [show E.a₄ - m * E.a₃ + 2 * x₀ * E.a₂ - (y₀ + x₀ * m) * E.a₁ + 3 * x₀ ^ 2 - 2 * m * y₀
        = n - m * d by rw [hn_def, hd_def]; ring, hmd, sub_self, mul_zero]
    · simp only [variableChange_a₆, hκ, Units.val_inv_eq_inv_val, Units.val_mk0]
      rw [show E.a₆ + x₀ * E.a₄ + x₀ ^ 2 * E.a₂ + x₀ ^ 3 - y₀ * E.a₃ - y₀ ^ 2 - x₀ * y₀ * E.a₁ = 0 by
        linear_combination -heq, mul_zero]

  have h3M : A.valuation (3 : M) = 1 := by
    have := (A.valuation_eq_one_iff (3 : A)).mp h3; exact this
  haveI : (⟨α₀, 0, 1, 0, 0⟩ : WeierstrassCurve M).IsElliptic := by rw [← hκE]; infer_instance
  have hjE : E.j = (⟨α₀, 0, 1, 0, 0⟩ : WeierstrassCurve M).j := by
    have h1 : (κ • E).j = E.j := variableChange_j E κ
    have h2' : ∀ (V₁ V₂ : WeierstrassCurve M) [V₁.IsElliptic] [V₂.IsElliptic], V₁ = V₂ → V₁.j = V₂.j := by
      rintro V₁ V₂ _ _ rfl; rfl
    rw [← h1]; exact h2' _ _ hκE
  have hjα : E.j * (α₀ ^ 3 - 27) = α₀ ^ 3 * (α₀ ^ 3 - 24) ^ 3 := by
    rw [hjE]; exact j_deuring_mul α₀
  obtain ⟨hvα, hvΔ⟩ := val_alpha A ((A.valuation_le_one_iff _).mpr hj) h3M hjα
  have hαA : α₀ ∈ A := (A.valuation_le_one_iff _).mp hvα
  set α : A := ⟨α₀, hαA⟩ with hα
  refine ⟨α, κ, ?_, rfl, rfl, rfl, rfl, ?_⟩
  · rw [deuring_Δ, A.valuation_eq_one_iff]
    show A.valuation ((α₀) ^ 3 - 27) = 1
    exact hvΔ
  · rw [hκE, deuring_map]; rfl

end P2MKcDeuringLocal

universe u in
theorem solution
    {M : Type u} [Field M] [DecidableEq M] (A : ValuationSubring M) (h3 : IsUnit (3 : A))
    (E : WeierstrassCurve M) [E.IsElliptic] (hj : E.j ∈ A)
    {x₀ y₀ : M} (hP : E.toAffine.Nonsingular x₀ y₀) (h3P : (3 : ℕ) • Point.some x₀ y₀ hP = 0)
    {c : M} (hc : c ^ 3 = 2 * y₀ + E.a₁ * x₀ + E.a₃) :
    ∃ (α : A) (κ : VariableChange M),
      IsUnit (⟨α, 0, 1, 0, 0⟩ : WeierstrassCurve A).Δ ∧
      (κ.u : M) = c ∧ κ.r = x₀ ∧
      κ.s = (3 * x₀ ^ 2 + 2 * E.a₂ * x₀ + E.a₄ - E.a₁ * y₀) / (2 * y₀ + E.a₁ * x₀ + E.a₃) ∧
      κ.t = y₀ ∧
      κ • E = (⟨α, 0, 1, 0, 0⟩ : WeierstrassCurve A).map A.subtype :=
  P2MKcDeuringLocal.main A h3 E hj hP h3P hc

end S_WeierstrassCurve_exists_variableChange_eq_deuring_of_isUnit_three
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_exists_variableChange_eq_deuring_of_isUnit_three.lean
section
open WeierstrassCurve WeierstrassCurve.Affine

universe u in

theorem WeierstrassCurve.exists_variableChange_eq_deuring_of_isUnit_three
    {M : Type u} [Field M] [DecidableEq M] (A : ValuationSubring M) (h3 : IsUnit (3 : A))
    (E : WeierstrassCurve M) [E.IsElliptic] (hj : E.j ∈ A)
    {x₀ y₀ : M} (hP : E.toAffine.Nonsingular x₀ y₀) (h3P : (3 : ℕ) • Point.some x₀ y₀ hP = 0)
    {c : M} (hc : c ^ 3 = 2 * y₀ + E.a₁ * x₀ + E.a₃) :
    ∃ (α : A) (κ : VariableChange M),
      IsUnit (⟨α, 0, 1, 0, 0⟩ : WeierstrassCurve A).Δ ∧
      (κ.u : M) = c ∧ κ.r = x₀ ∧
      κ.s = (3 * x₀ ^ 2 + 2 * E.a₂ * x₀ + E.a₄ - E.a₁ * y₀) / (2 * y₀ + E.a₁ * x₀ + E.a₃) ∧
      κ.t = y₀ ∧
      κ • E = (⟨α, 0, 1, 0, 0⟩ : WeierstrassCurve A).map A.subtype := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_variableChange_eq_deuring_of_isUnit_three.solution

end
