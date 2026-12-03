import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WeierstrassCurve_Affine_exists_ne_zero_forall_equation_dualNumber_iff

set_option autoImplicit false

universe u

open TrivSqZeroExt

theorem solution
    {k : Type u} [Field k] (W : WeierstrassCurve.Affine k) (hΔ : W.Δ ≠ 0)
    (x₀ y₀ : k) (h₀ : W.Equation x₀ y₀) :
    ∃ v : k × k, v ≠ 0 ∧
      ∀ x y : DualNumber k, x.fst = x₀ → y.fst = y₀ →
        ((W.map (algebraMap k (DualNumber k))).Equation x y ↔ ∃ c : k, x.snd = c * v.1 ∧ y.snd = c * v.2) := by
  classical
  obtain ⟨-, hgrad⟩ := (W.nonsingular_iff' x₀ y₀).mp ((W.equation_iff_nonsingular_of_Δ_ne_zero hΔ).mp h₀)
  refine ⟨(2 * y₀ + W.a₁ * x₀ + W.a₃, -(W.a₁ * y₀ - (3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄))), ?_, ?_⟩
  · intro h
    obtain ⟨hy, hx⟩ := Prod.mk_eq_zero.mp h
    rcases hgrad with h1 | h1
    · exact h1 (neg_eq_zero.mp hx)
    · exact h1 hy
  · intro x y hx hy
    subst hx hy
    have h₀' := (W.equation_iff' _ _).mp h₀
    have hiff : ∀ z : DualNumber k, z = 0 ↔ z.fst = 0 ∧ z.snd = 0 := fun z =>
      ⟨fun h => by subst h; exact ⟨rfl, rfl⟩, fun h => TrivSqZeroExt.ext h.1 h.2⟩
    have key : (W.map (algebraMap k (DualNumber k))).toAffine.Equation x y ↔
        (W.a₁ * y.fst - (3 * x.fst ^ 2 + 2 * W.a₂ * x.fst + W.a₄)) * x.snd + (2 * y.fst + W.a₁ * x.fst + W.a₃) * y.snd = 0 := by
      rw [WeierstrassCurve.Affine.equation_iff', hiff]
      simp only [WeierstrassCurve.map_a₁, WeierstrassCurve.map_a₂, WeierstrassCurve.map_a₃, WeierstrassCurve.map_a₄,
        WeierstrassCurve.map_a₆, TrivSqZeroExt.algebraMap_eq_inl, TrivSqZeroExt.fst_add, TrivSqZeroExt.fst_sub,
        TrivSqZeroExt.fst_mul, TrivSqZeroExt.fst_pow, TrivSqZeroExt.snd_add, TrivSqZeroExt.snd_sub,
        TrivSqZeroExt.snd_mul, TrivSqZeroExt.fst_inl, TrivSqZeroExt.snd_inl, smul_eq_mul, op_smul_eq_mul,
        pow_succ, pow_zero, one_mul, mul_zero, zero_mul, add_zero, zero_add]
      constructor
      · rintro ⟨-, h2⟩; linear_combination h2
      · intro h2
        refine ⟨by linear_combination h₀', by linear_combination h2⟩
    show (W.map (algebraMap k (DualNumber k))).toAffine.Equation x y ↔ _
    rw [key]
    constructor
    · intro h
      rcases hgrad with hFx | hFy
      · refine ⟨-y.snd / (W.a₁ * y.fst - (3 * x.fst ^ 2 + 2 * W.a₂ * x.fst + W.a₄)), ?_, ?_⟩
        · rw [div_mul_eq_mul_div, eq_div_iff hFx]; linear_combination h
        · rw [div_mul_eq_mul_div, eq_div_iff hFx]; ring
      · refine ⟨x.snd / (2 * y.fst + W.a₁ * x.fst + W.a₃), ?_, ?_⟩
        · exact (div_mul_cancel₀ _ hFy).symm
        · rw [div_mul_eq_mul_div, eq_div_iff hFy]; linear_combination h
    · rintro ⟨c, h1, h2⟩
      rw [h1, h2]; ring

end S_WeierstrassCurve_Affine_exists_ne_zero_forall_equation_dualNumber_iff
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_Affine_exists_ne_zero_forall_equation_dualNumber_iff.lean
section
set_option autoImplicit false

universe u

open TrivSqZeroExt

theorem WeierstrassCurve.Affine.exists_ne_zero_forall_equation_dualNumber_iff
    {k : Type u} [Field k] (W : WeierstrassCurve.Affine k) (hΔ : W.Δ ≠ 0)
    (x₀ y₀ : k) (h₀ : W.Equation x₀ y₀) :
    ∃ v : k × k, v ≠ 0 ∧
      ∀ x y : DualNumber k, x.fst = x₀ → y.fst = y₀ →
        ((W.map (algebraMap k (DualNumber k))).Equation x y ↔ ∃ c : k, x.snd = c * v.1 ∧ y.snd = c * v.2) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Affine_exists_ne_zero_forall_equation_dualNumber_iff.solution

end
