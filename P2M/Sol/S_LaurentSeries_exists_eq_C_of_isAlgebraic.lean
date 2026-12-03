import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LaurentSeries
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_LaurentSeries_exists_eq_C_of_isAlgebraic

universe u

set_option autoImplicit false

namespace LaurentSeries
p2m_export "LaurentSeries" "algebraMap_apply"
p2m_open "LaurentSeries"

open HahnSeries Polynomial

variable {K : Type u} [Field K]

theorem algebraMap_eq_C (c : K) : algebraMap K (LaurentSeries K) c = HahnSeries.C c := by
  rw [HahnSeries.algebraMap_apply', PowerSeries.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply,
    HahnSeries.ofPowerSeries_C]

theorem coeff_C_mul' (c : K) (y : LaurentSeries K) (a : ℤ) : (HahnSeries.C c * y).coeff a = c * y.coeff a :=
  HahnSeries.coeff_single_zero_mul

theorem order_eq_zero_of_isAlgebraic (x : LaurentSeries K) (hx : IsAlgebraic K x) (h0 : x ≠ 0) :
    x.order = 0 := by
  classical
  by_contra hn
  obtain ⟨p, hp0, hpx⟩ := hx
  have hsupp : p.support.Nonempty := Polynomial.support_nonempty.mpr hp0
  obtain ⟨i₀, hi₀, hmin⟩ := p.support.exists_min_image (fun i : ℕ => (i : ℤ) * x.order) hsupp
  have hstrict : ∀ i ∈ p.support, i ≠ i₀ → (i₀ : ℤ) * x.order < (i : ℤ) * x.order := by
    intro i hi hne
    refine lt_of_le_of_ne (hmin i hi) ?_
    intro heq
    apply hne
    have := mul_right_cancel₀ hn heq
    exact_mod_cast this.symm

  have hpx' : (∑ i ∈ p.support, HahnSeries.C (p.coeff i) * x ^ i) = 0 := by
    rw [← hpx, aeval_def, eval₂_eq_sum, Polynomial.sum_def]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [algebraMap_eq_C]
  have hrel := congrArg (fun y : LaurentSeries K => y.coeff ((i₀ : ℤ) * x.order)) hpx'
  simp only [HahnSeries.coeff_zero] at hrel
  rw [HahnSeries.coeff_sum, Finset.sum_eq_single i₀] at hrel
  · have hx0 : x ^ i₀ ≠ 0 := pow_ne_zero _ h0
    have hord : (x ^ i₀).order = (i₀ : ℤ) * x.order := by
      rw [HahnSeries.order_pow, nsmul_eq_mul]
    rw [coeff_C_mul', ← hord] at hrel
    exact (mul_ne_zero (Polynomial.mem_support_iff.mp hi₀) (mt HahnSeries.coeff_order_eq_zero.mp hx0)) hrel
  · intro i hi hne
    rw [coeff_C_mul', HahnSeries.coeff_eq_zero_of_lt_order, mul_zero]
    rw [HahnSeries.order_pow, nsmul_eq_mul]
    exact hstrict i hi hne
  · intro h
    exact absurd hi₀ h

theorem exists_eq_C_of_isAlgebraic (x : LaurentSeries K) (hx : IsAlgebraic K x) :
    ∃ c : K, x = HahnSeries.C c := by
  refine ⟨x.coeff 0, ?_⟩
  have hCa : ∀ c : K, (algebraMap K (LaurentSeries K) c) = HahnSeries.C c := algebraMap_eq_C
  set y : LaurentSeries K := x - algebraMap K (LaurentSeries K) (x.coeff 0) with hy
  have hyalg : IsAlgebraic K y :=
    hx.sub (isAlgebraic_algebraMap (R := K) (A := LaurentSeries K) (x.coeff 0))
  by_cases hy0 : y = 0
  · rw [hy, sub_eq_zero] at hy0
    rw [← hCa]
    exact hy0
  · exfalso
    have hord := order_eq_zero_of_isAlgebraic y hyalg hy0
    have hcoeff : y.coeff 0 = 0 := by
      rw [hy, HahnSeries.coeff_sub, hCa, HahnSeries.C_apply, HahnSeries.coeff_single_same, sub_self]
    have := mt HahnSeries.coeff_order_eq_zero.mp hy0
    rw [hord, hcoeff] at this
    exact this rfl

end LaurentSeries

theorem solution
    {K : Type u} [Field K] (x : LaurentSeries K) (hx : IsAlgebraic K x) :
    ∃ c : K, x = HahnSeries.C c :=
  LaurentSeries.exists_eq_C_of_isAlgebraic x hx

end S_LaurentSeries_exists_eq_C_of_isAlgebraic
end P2MW

-- merged from Theorems/Thm_LaurentSeries_exists_eq_C_of_isAlgebraic.lean
section
universe u

theorem LaurentSeries.exists_eq_C_of_isAlgebraic
    {K : Type u} [Field K] (x : LaurentSeries K) (hx : IsAlgebraic K x) :
    ∃ c : K, x = HahnSeries.C c := by p2m_exact_reverting @_root_.P2MW.S_LaurentSeries_exists_eq_C_of_isAlgebraic.solution

end
