import Mathlib.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Basic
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
import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.CategoryTheory.CancelIso
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic
import Mathlib.Tactic.Measurability
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.MetricSpace.PiNat
import P2M.Util
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Topology.Sheaves.Init
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic

namespace P2MW.S_WeierstrassCurve_eval_psiSq_eq_zero_of_singular

open WeierstrassCurve Polynomial

namespace M3dS11

variable {R : Type*} [CommRing R] (W : WeierstrassCurve R) {x₀ y₀ : R}

theorem eval_Ψ₂Sq_eq_zero (he : W.toAffine.Equation x₀ y₀)
    (hFy : 2 * y₀ + W.a₁ * x₀ + W.a₃ = 0) : W.Ψ₂Sq.eval x₀ = 0 := by
  rw [WeierstrassCurve.Affine.equation_iff'] at he
  simp only [WeierstrassCurve.Ψ₂Sq, eval_add, eval_mul, eval_C, eval_pow, eval_X,
    WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆]
  linear_combination (2 * y₀ + W.a₁ * x₀ + W.a₃) * hFy - 4 * he

theorem eval_Ψ₃_eq_zero (he : W.toAffine.Equation x₀ y₀)
    (hFx : W.a₁ * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    (hFy : 2 * y₀ + W.a₁ * x₀ + W.a₃ = 0) : W.Ψ₃.eval x₀ = 0 := by
  rw [WeierstrassCurve.Affine.equation_iff'] at he
  simp only [WeierstrassCurve.Ψ₃, eval_add, eval_mul, eval_C, eval_pow, eval_X, eval_ofNat,
    WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆, WeierstrassCurve.b₈]
  linear_combination ((3 * x₀ + W.a₂) * (2 * y₀ + W.a₁ * x₀ + W.a₃) +
      W.a₁ * (W.a₁ * y₀ - (3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄))) * hFy -
    (W.a₁ * y₀ - (3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)) * hFx -
    (12 * x₀ + (W.a₁ ^ 2 + 4 * W.a₂)) * he

theorem eval_preΨ'_eq_zero_of_odd (he : W.toAffine.Equation x₀ y₀)
    (hFx : W.a₁ * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    (hFy : 2 * y₀ + W.a₁ * x₀ + W.a₃ = 0) :
    ∀ n : ℕ, Odd n → 3 ≤ n → (W.preΨ' n).eval x₀ = 0 := by
  have h2 := eval_Ψ₂Sq_eq_zero W he hFy
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hodd h3
    obtain ⟨k, rfl⟩ := hodd

    rcases k with _ | k
    · omega
    rcases k with _ | m
    ·
      simpa using eval_Ψ₃_eq_zero W he hFx hFy
    ·
      have hn : 2 * (m + 1 + 1) + 1 = 2 * (m + 2) + 1 := by ring
      rw [hn, WeierstrassCurve.preΨ'_odd]
      by_cases hm : Even m
      · rw [if_pos hm, if_pos hm]
        have ih3 : (W.preΨ' (m + 3)).eval x₀ = 0 := by
          obtain ⟨j, hj⟩ := hm
          exact ih (m + 3) (by omega) ⟨j + 1, by omega⟩ (by omega)
        simp only [eval_sub, eval_mul, eval_pow, h2, ih3]
        ring
      · rw [if_neg hm, if_neg hm]
        obtain ⟨j, hj⟩ := Nat.not_even_iff_odd.mp hm
        have ih2 : (W.preΨ' (m + 2)).eval x₀ = 0 :=
          ih (m + 2) (by omega) ⟨j + 1, by omega⟩ (by omega)
        simp only [eval_sub, eval_mul, eval_pow, h2, ih2]
        ring

theorem eval_ΨSq_natCast_eq_zero (he : W.toAffine.Equation x₀ y₀)
    (hFx : W.a₁ * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    (hFy : 2 * y₀ + W.a₁ * x₀ + W.a₃ = 0) {n : ℕ} (hn : 2 ≤ n) :
    (W.ΨSq n).eval x₀ = 0 := by
  rw [WeierstrassCurve.ΨSq_ofNat]
  by_cases hev : Even n
  · rw [if_pos hev, eval_mul, eval_Ψ₂Sq_eq_zero W he hFy, mul_zero]
  · rw [if_neg hev, mul_one, eval_pow]
    have hodd : Odd n := Nat.not_even_iff_odd.mp hev
    have h3 : 3 ≤ n := by
      obtain ⟨k, rfl⟩ := hodd
      omega
    rw [eval_preΨ'_eq_zero_of_odd W he hFx hFy n hodd h3, zero_pow two_ne_zero]

end M3dS11

theorem solution {R : Type*} [CommRing R] (W : WeierstrassCurve R) {x₀ y₀ : R} (he : W.toAffine.Equation x₀ y₀) (hFx : W.a₁ * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄) (hFy : 2 * y₀ + W.a₁ * x₀ + W.a₃ = 0) {n : ℤ} (hn : 1 < n.natAbs) : (W.ΨSq n).eval x₀ = 0 := by
  rcases Int.natAbs_eq n with h | h
  · rw [h]
    exact M3dS11.eval_ΨSq_natCast_eq_zero W he hFx hFy hn
  · rw [h, WeierstrassCurve.ΨSq_neg]
    exact M3dS11.eval_ΨSq_natCast_eq_zero W he hFx hFy hn

end S_WeierstrassCurve_eval_psiSq_eq_zero_of_singular
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_eval_psiSq_eq_zero_of_singular.lean
section
open WeierstrassCurve Polynomial
theorem WeierstrassCurve.eval_psiSq_eq_zero_of_singular {R : Type*} [CommRing R] (W : WeierstrassCurve R) {x₀ y₀ : R} (he : W.toAffine.Equation x₀ y₀) (hFx : W.a₁ * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄) (hFy : 2 * y₀ + W.a₁ * x₀ + W.a₃ = 0) {n : ℤ} (hn : 1 < n.natAbs) : (W.ΨSq n).eval x₀ = 0 := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_eval_psiSq_eq_zero_of_singular.solution

end
