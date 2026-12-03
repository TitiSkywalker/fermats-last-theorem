import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.MetricSpace.Ultra.Pi
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PadicAlgCl_apply_eq_self_of_forall_norm_sub_lt_one_of_pow_eq_one_of_coprime

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    (p : ℕ) [Fact p.Prime] (σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p)
    (hσ : ∀ x : PadicAlgCl p, ‖x‖ ≤ 1 → ‖σ x - x‖ < 1)
    {m : ℕ} (hm : Nat.Coprime p m) {ζ : PadicAlgCl p} (hζ : ζ ^ m = 1) :
    σ ζ = ζ := by
  have hp : p.Prime := Fact.out
  have hpm : ¬ p ∣ m := fun h => hp.ne_one (Nat.Coprime.eq_one_of_dvd hm h)
  have hm0 : m ≠ 0 := by rintro rfl; exact hpm (dvd_zero p)

  have hnorm1 : ∀ {x : PadicAlgCl p}, x ^ m = 1 → ‖x‖ = 1 := fun {x} hx => by
    have h := congrArg norm hx
    rw [norm_pow, norm_one] at h
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hm0).mp h
  have hζ1 : ‖ζ‖ = 1 := hnorm1 hζ
  have hζ0 : ζ ≠ 0 := norm_ne_zero_iff.mp (by rw [hζ1]; exact one_ne_zero)
  have hσζ : (σ ζ) ^ m = 1 := by rw [← map_pow, hζ, map_one]
  set ω : PadicAlgCl p := σ ζ * ζ⁻¹ with hωdef
  have hω : ω ^ m = 1 := by rw [hωdef, mul_pow, inv_pow, hσζ, hζ, inv_one, one_mul]
  have hω1 : ‖ω‖ = 1 := hnorm1 hω

  have hmnorm : ‖(m : PadicAlgCl p)‖ = 1 := by
    rw [← map_natCast (algebraMap ℚ_[p] (PadicAlgCl p)) m, norm_algebraMap']
    have h1 : ‖((m : ℤ) : ℚ_[p])‖ ≤ 1 := Padic.norm_int_le_one (m : ℤ)
    have h2 : ¬ ‖(m : ℚ_[p])‖ < 1 := by
      rw [Padic.norm_natCast_lt_one_iff]
      exact hpm
    push_cast at h1
    exact le_antisymm h1 (not_lt.mp h2)

  have hi : ∀ i : ℕ, ‖1 - ω ^ i‖ ≤ ‖1 - ω‖ := by
    intro i
    rw [← mul_neg_geom_sum ω i, norm_mul]
    refine mul_le_of_le_one_right (norm_nonneg _) ?_
    refine IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg zero_le_one fun j _ => ?_
    rw [norm_pow, hω1, one_pow]
  by_contra hne
  have hω_ne : ω ≠ 1 := by
    intro h
    apply hne
    have : σ ζ * ζ⁻¹ * ζ = 1 * ζ := by rw [← hωdef, h]
    rwa [inv_mul_cancel_right₀ hζ0, one_mul] at this
  have hgeom : ∑ i ∈ Finset.range m, ω ^ i = 0 := by
    have h := mul_neg_geom_sum ω m
    rw [hω, sub_self] at h
    exact (mul_eq_zero.mp h).resolve_left (sub_ne_zero.mpr (Ne.symm hω_ne))
  have hsum : (m : PadicAlgCl p) = ∑ i ∈ Finset.range m, (1 - ω ^ i) := by
    rw [Finset.sum_sub_distrib, hgeom, sub_zero, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
  have hle : ‖(m : PadicAlgCl p)‖ ≤ ‖1 - ω‖ := by
    rw [hsum]
    exact IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg (norm_nonneg _) fun i _ => hi i
  rw [hmnorm] at hle

  have hlt := hσ ζ hζ1.le
  have hfac : σ ζ - ζ = (ω - 1) * ζ := by
    rw [hωdef, sub_mul, inv_mul_cancel_right₀ hζ0, one_mul]
  rw [hfac, norm_mul, hζ1, mul_one, norm_sub_rev] at hlt
  exact absurd (lt_of_le_of_lt hle hlt) (lt_irrefl _)

end S_PadicAlgCl_apply_eq_self_of_forall_norm_sub_lt_one_of_pow_eq_one_of_coprime
end P2MW

-- merged from Theorems/Thm_PadicAlgCl_apply_eq_self_of_forall_norm_sub_lt_one_of_pow_eq_one_of_coprime.lean
section
set_option autoImplicit false

open scoped TensorProduct
theorem PadicAlgCl.apply_eq_self_of_forall_norm_sub_lt_one_of_pow_eq_one_of_coprime
    (p : ℕ) [Fact p.Prime] (σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p)
    (hσ : ∀ x : PadicAlgCl p, ‖x‖ ≤ 1 → ‖σ x - x‖ < 1)
    {m : ℕ} (hm : Nat.Coprime p m) {ζ : PadicAlgCl p} (hζ : ζ ^ m = 1) :
    σ ζ = ζ := by p2m_exact_reverting @_root_.P2MW.S_PadicAlgCl_apply_eq_self_of_forall_norm_sub_lt_one_of_pow_eq_one_of_coprime.solution

end
