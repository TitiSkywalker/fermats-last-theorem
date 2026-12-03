import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PowerSeries.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.MoveAdd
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

namespace P2MW.S_PowerSeries_exists_map_algebraMap_eq_of_digits
set_option autoImplicit false

namespace PowerSeries
p2m_export "PowerSeries" "X_dvd_iff coeff_mk mk constantCoeff coeff_map ext map_C map C coeff X X_pow_dvd_iff"
p2m_open "PowerSeries"

variable {R R' L : Type*} [CommRing R] [CommRing R'] [CommRing L] [Algebra R L]

theorem coeff_eq_zero_of_mem_span_X_pow {φ : PowerSeries L} {n m : ℕ} (h : φ ∈ Ideal.span {(X : PowerSeries L)} ^ n)
    (hm : m < n) : coeff m φ = 0 := by
  rw [Ideal.span_singleton_pow, Ideal.mem_span_singleton] at h
  exact (X_pow_dvd_iff.mp h) m hm

theorem exists_map_algebraMap_eq_of_digits' (ι : R →+* R') (I : Ideal R') (t : R') (e : R' →+* PowerSeries L)
    (hι : ∀ r : R, e (ι r) = C (algebraMap R L r))
    (hI : ∀ i ∈ I, constantCoeff (e i) = 0)
    (u : PowerSeries R) (ht : e t = u.map (algebraMap R L))
    (hdig : ∀ (z : R') (n : ℕ), ∃ a : ℕ → R, z - ∑ i ∈ Finset.range n, ι (a i) * t ^ i ∈ I ^ n)
    (z : R') : ∃ P : PowerSeries R, e z = P.map (algebraMap R L) := by
  classical
  have hmap : Ideal.map e I ≤ Ideal.span {(X : PowerSeries L)} := by
    rw [Ideal.map_le_iff_le_comap]
    intro i hi
    rw [Ideal.mem_comap, Ideal.mem_span_singleton, X_dvd_iff]
    exact hI i hi
  have key : ∀ m : ℕ, ∃ r : R, coeff m (e z) = algebraMap R L r := by
    intro m
    obtain ⟨a, hz⟩ := hdig z (m + 1)
    set Q : PowerSeries R := ∑ i ∈ Finset.range (m + 1), C (a i) * u ^ i with hQ
    have hpoly : e (∑ i ∈ Finset.range (m + 1), ι (a i) * t ^ i) = Q.map (algebraMap R L) := by
      rw [hQ, map_sum, map_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_mul, map_pow, hι, ht, map_mul, map_pow, map_C]
    have hrest : coeff m (e (z - ∑ i ∈ Finset.range (m + 1), ι (a i) * t ^ i)) = 0 := by
      apply coeff_eq_zero_of_mem_span_X_pow _ (Nat.lt_succ_self m)
      have h1 : e (z - ∑ i ∈ Finset.range (m + 1), ι (a i) * t ^ i) ∈ Ideal.map e (I ^ (m + 1)) :=
        Ideal.mem_map_of_mem e hz
      rw [Ideal.map_pow] at h1
      exact Ideal.pow_right_mono hmap _ h1
    refine ⟨coeff m Q, ?_⟩
    have : e z = e (z - ∑ i ∈ Finset.range (m + 1), ι (a i) * t ^ i) + e (∑ i ∈ Finset.range (m + 1), ι (a i) * t ^ i) := by
      rw [← map_add, sub_add_cancel]
    rw [this, map_add, hrest, zero_add, hpoly, coeff_map]
  choose r hr using key
  exact ⟨PowerSeries.mk r, by ext m; rw [coeff_map, coeff_mk, hr m]⟩

end PowerSeries

theorem solution
    {R R' L : Type*} [CommRing R] [CommRing R'] [CommRing L] [Algebra R L]
    (ι : R →+* R') (I : Ideal R') (t : R') (e : R' →+* PowerSeries L)
    (hι : ∀ r : R, e (ι r) = PowerSeries.C (algebraMap R L r))
    (hI : ∀ i ∈ I, PowerSeries.constantCoeff (e i) = 0)
    (u : PowerSeries R) (ht : e t = u.map (algebraMap R L))
    (hdig : ∀ (z : R') (n : ℕ), ∃ a : ℕ → R, z - ∑ i ∈ Finset.range n, ι (a i) * t ^ i ∈ I ^ n)
    (z : R') : ∃ P : PowerSeries R, e z = P.map (algebraMap R L) :=
  PowerSeries.exists_map_algebraMap_eq_of_digits' ι I t e hι hI u ht hdig z

end S_PowerSeries_exists_map_algebraMap_eq_of_digits
end P2MW

-- merged from Theorems/Thm_PowerSeries_exists_map_algebraMap_eq_of_digits.lean
section
set_option autoImplicit false
theorem PowerSeries.exists_map_algebraMap_eq_of_digits
    {R R' L : Type*} [CommRing R] [CommRing R'] [CommRing L] [Algebra R L]
    (ι : R →+* R') (I : Ideal R') (t : R') (e : R' →+* PowerSeries L)
    (hι : ∀ r : R, e (ι r) = PowerSeries.C (algebraMap R L r))
    (hI : ∀ i ∈ I, PowerSeries.constantCoeff (e i) = 0)
    (u : PowerSeries R) (ht : e t = u.map (algebraMap R L))
    (hdig : ∀ (z : R') (n : ℕ), ∃ a : ℕ → R, z - ∑ i ∈ Finset.range n, ι (a i) * t ^ i ∈ I ^ n)
    (z : R') : ∃ P : PowerSeries R, e z = P.map (algebraMap R L) := by p2m_exact_reverting @_root_.P2MW.S_PowerSeries_exists_map_algebraMap_eq_of_digits.solution

end
