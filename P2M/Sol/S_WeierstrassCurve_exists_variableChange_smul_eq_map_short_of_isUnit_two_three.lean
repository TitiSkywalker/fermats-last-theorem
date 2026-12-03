import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Monoidal.Types.Basic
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WeierstrassCurve_exists_variableChange_smul_eq_map_short_of_isUnit_two_three

set_option autoImplicit false

universe u

theorem solution
    {R₀ : Type u} [CommRing R₀] [IsDomain R₀]
    {K : Type u} [Field K] [Algebra R₀ K] [IsFractionRing R₀ K]
    (h2 : IsUnit ((2 : ℕ) : R₀)) (h3 : IsUnit ((3 : ℕ) : R₀)) (W : WeierstrassCurve K) :
    ∃ (C : WeierstrassCurve.VariableChange K) (a b : R₀),
      C • W = (⟨0, 0, 0, a, b⟩ : WeierstrassCurve R₀).map (algebraMap R₀ K) := by
  classical
  have hinj : Function.Injective (algebraMap R₀ K) := IsFractionRing.injective R₀ K
  have h2K : IsUnit (2 : K) := by
    have := h2.map (algebraMap R₀ K)
    rwa [map_natCast, Nat.cast_ofNat] at this
  have h3K : IsUnit (3 : K) := by
    have := h3.map (algebraMap R₀ K)
    rwa [map_natCast, Nat.cast_ofNat] at this
  letI : Invertible (2 : K) := h2K.invertible
  letI : Invertible (3 : K) := h3K.invertible

  obtain ⟨C₀, hC₀⟩ := W.exists_variableChange_isShortNF
  haveI := hC₀
  set W' := C₀ • W with hW'
  have ha₁ : W'.a₁ = 0 := W'.a₁_of_isShortNF
  have ha₂ : W'.a₂ = 0 := W'.a₂_of_isShortNF
  have ha₃ : W'.a₃ = 0 := W'.a₃_of_isShortNF

  obtain ⟨⟨d₁, hd₁⟩, p₁, hp₁⟩ := IsLocalization.exists_integer_multiple (nonZeroDivisors R₀) W'.a₄
  obtain ⟨⟨d₂, hd₂⟩, p₂, hp₂⟩ := IsLocalization.exists_integer_multiple (nonZeroDivisors R₀) W'.a₆
  simp only [Algebra.smul_def] at hp₁ hp₂
  have hd₁0 : d₁ ≠ 0 := nonZeroDivisors.ne_zero hd₁
  have hd₂0 : d₂ ≠ 0 := nonZeroDivisors.ne_zero hd₂
  set d : R₀ := d₁ * d₂ with hd
  have hdK : algebraMap R₀ K d ≠ 0 := (map_ne_zero_iff _ hinj).mpr (mul_ne_zero hd₁0 hd₂0)

  let u : Kˣ := (Units.mk0 (algebraMap R₀ K d) hdK)⁻¹
  refine ⟨⟨u, 0, 0, 0⟩ * C₀, d ^ 3 * d₂ * p₁, d ^ 5 * d₁ * p₂, ?_⟩
  rw [mul_smul, ← hW']
  have hu : ((u⁻¹ : Kˣ) : K) = algebraMap R₀ K d := by simp [u]
  ext
  · simp [WeierstrassCurve.variableChange_a₁, ha₁]
  · simp [WeierstrassCurve.variableChange_a₂, ha₁, ha₂]
  · simp [WeierstrassCurve.variableChange_a₃, ha₁, ha₃]
  · rw [WeierstrassCurve.variableChange_a₄, WeierstrassCurve.map_a₄]
    simp only [ha₁, ha₂, ha₃, mul_zero, zero_mul, sub_zero, add_zero, hu, hd, map_mul, map_pow, hp₁]
    ring
  · rw [WeierstrassCurve.variableChange_a₆, WeierstrassCurve.map_a₆]
    simp only [ha₁, ha₂, ha₃, mul_zero, zero_mul, sub_zero, add_zero, hu, hd, map_mul, map_pow, hp₂]
    ring

end S_WeierstrassCurve_exists_variableChange_smul_eq_map_short_of_isUnit_two_three
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_exists_variableChange_smul_eq_map_short_of_isUnit_two_three.lean
section
set_option autoImplicit false

universe u

theorem WeierstrassCurve.exists_variableChange_smul_eq_map_short_of_isUnit_two_three
    {R₀ : Type u} [CommRing R₀] [IsDomain R₀]
    {K : Type u} [Field K] [Algebra R₀ K] [IsFractionRing R₀ K]
    (h2 : IsUnit ((2 : ℕ) : R₀)) (h3 : IsUnit ((3 : ℕ) : R₀)) (W : WeierstrassCurve K) :
    ∃ (C : WeierstrassCurve.VariableChange K) (a b : R₀),
      C • W = (⟨0, 0, 0, a, b⟩ : WeierstrassCurve R₀).map (algebraMap R₀ K) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_variableChange_smul_eq_map_short_of_isUnit_two_three.solution

end
