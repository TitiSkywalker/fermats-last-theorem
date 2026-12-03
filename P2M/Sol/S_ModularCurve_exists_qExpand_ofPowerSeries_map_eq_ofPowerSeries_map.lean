import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Interval.Finset.Box
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Disjointed
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.Ring.Prod
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Quotient
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_X0
import P2M.Util
namespace P2MW.S_ModularCurve_exists_qExpand_ofPowerSeries_map_eq_ofPowerSeries_map

set_option autoImplicit false

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd"
namespace BetaGauss
p2m_open "ModularCurve"

open PowerSeries

variable {A : Type*} [CommRing A]

noncomputable def expandPS (N : ℕ) (x : PowerSeries A) : PowerSeries A :=
  PowerSeries.mk fun n => if N ∣ n then PowerSeries.coeff (n / N) x else 0

theorem coeff_expandPS (N : ℕ) (x : PowerSeries A) (n : ℕ) :
    PowerSeries.coeff n (expandPS N x) = if N ∣ n then PowerSeries.coeff (n / N) x else 0 := by
  rw [expandPS, PowerSeries.coeff_mk]

theorem coeff_expandPS_mul (N : ℕ) [NeZero N] (x : PowerSeries A) (m : ℕ) :
    PowerSeries.coeff (N * m) (expandPS N x) = PowerSeries.coeff m x := by
  rw [coeff_expandPS, if_pos (dvd_mul_right N m), Nat.mul_div_cancel_left m (Nat.pos_of_ne_zero (NeZero.ne N))]

theorem map_expandPS {B : Type*} [CommRing B] (φ : A →+* B) (N : ℕ) (x : PowerSeries A) :
    (expandPS N x).map φ = expandPS N (x.map φ) := by
  ext n
  simp only [PowerSeries.coeff_map, coeff_expandPS]
  split_ifs <;> simp

theorem expandPS_eq_zero_iff (N : ℕ) [NeZero N] (x : PowerSeries A) : expandPS N x = 0 ↔ x = 0 := by
  constructor
  · intro h
    ext m
    have := congrArg (PowerSeries.coeff (N * m)) h
    rwa [coeff_expandPS_mul, map_zero] at this
  · rintro rfl
    ext n
    rw [coeff_expandPS]
    split_ifs <;> simp

theorem coeff_ofPowerSeries {R : Type*} [CommRing R] (y : PowerSeries R) (k : ℤ) :
    (HahnSeries.ofPowerSeries ℤ R y).coeff k = if 0 ≤ k then PowerSeries.coeff k.toNat y else 0 := by
  split_ifs with hk
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hk
    rw [Int.toNat_natCast]
    exact HahnSeries.ofPowerSeries_apply_coeff y n
  · apply HahnSeries.embDomain_notin_range
    rintro ⟨n, hn⟩
    apply hk
    have : (n : ℤ) = k := by simpa using hn
    omega

theorem qExpand_ofPowerSeries {R : Type*} [CommRing R] (N : ℕ) [NeZero N] (y : PowerSeries R) :
    ModularCurve.qExpand R N (HahnSeries.ofPowerSeries ℤ R y) = HahnSeries.ofPowerSeries ℤ R (expandPS N y) := by
  have hN : (0 : ℤ) < N := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne N)
  ext k
  by_cases hk : (N : ℤ) ∣ k
  · obtain ⟨m, rfl⟩ := hk
    rw [ModularCurve.qExpand_coeff_mul, coeff_ofPowerSeries, coeff_ofPowerSeries]
    by_cases hm : 0 ≤ m
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hm
      have htn : ((N : ℤ) * (n : ℤ)).toNat = N * n := by rw [← Nat.cast_mul, Int.toNat_natCast]
      rw [if_pos hm, if_pos (by positivity), Int.toNat_natCast, htn, coeff_expandPS_mul]
    · rw [if_neg hm, if_neg]
      intro h
      exact hm ((mul_nonneg_iff_of_pos_left hN).mp h)
  · rw [ModularCurve.qExpand_coeff_of_not_dvd N _ hk, coeff_ofPowerSeries]
    split_ifs with h0
    · rw [coeff_expandPS, if_neg]
      intro hd
      apply hk
      obtain ⟨c, hc⟩ := hd
      refine ⟨c, ?_⟩
      have : ((k.toNat : ℕ) : ℤ) = k := Int.toNat_of_nonneg h0
      rw [← this, hc]; push_cast; ring
    · rfl

end ModularCurve.BetaGauss

theorem solution
    (A : Type*) [CommRing A] (L : Type*) [Field L] [Algebra A L] (N : ℕ) [NeZero N] (x : PowerSeries A) :
    ∃ x' : PowerSeries A,
      (∀ n : ℕ, PowerSeries.coeff n x' = if N ∣ n then PowerSeries.coeff (n / N) x else 0) ∧
      ModularCurve.qExpand L N (HahnSeries.ofPowerSeries ℤ L (x.map (algebraMap A L))) =
        HahnSeries.ofPowerSeries ℤ L (x'.map (algebraMap A L)) ∧
      ∀ (B : Type*) [CommRing B] (φ : A →+* B), x'.map φ = 0 ↔ x.map φ = 0 := by
  refine ⟨ModularCurve.BetaGauss.expandPS N x, ModularCurve.BetaGauss.coeff_expandPS N x, ?_, ?_⟩
  · rw [ModularCurve.BetaGauss.qExpand_ofPowerSeries, ModularCurve.BetaGauss.map_expandPS]
  · intro B _ φ
    rw [ModularCurve.BetaGauss.map_expandPS, ModularCurve.BetaGauss.expandPS_eq_zero_iff]
