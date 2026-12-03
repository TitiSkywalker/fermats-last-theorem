import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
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
import Mathlib.RingTheory.PowerSeries.Substitution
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
import Definitions.Def_DrinfeldCurve_LocalChart
import P2M.Util
namespace P2MW.S_DrinfeldCurve_LocalChart_exists_sub_C_eq_mk_of_sub_eq_pow_mul

set_option autoImplicit false

open MvPowerSeries

namespace DrinfeldCurve
p2m_export "DrinfeldCurve" "LocalChart.drinfeldForm mk relation"
namespace LocalChart
p2m_export "DrinfeldCurve.LocalChart" "drinfeldForm"
p2m_open "DrinfeldCurve.LocalChart DrinfeldCurve"

def lowVanish (W : Type*) [CommRing W] (k : ℕ) : Ideal (MvPowerSeries (Fin 2) W) where
  carrier := {φ | ∀ n : Fin 2 →₀ ℕ, n.degree < k → coeff n φ = 0}
  zero_mem' := fun n _ => by simp
  add_mem' := fun {a b} ha hb n hn => by simp [ha n hn, hb n hn]
  smul_mem' := fun r {a} ha n hn => by
    classical
    rw [smul_eq_mul, coeff_mul]
    refine Finset.sum_eq_zero fun p hp => ?_
    have hpn : p.1 + p.2 = n := Finset.HasAntidiagonal.mem_antidiagonal.mp hp
    have : p.2.degree < k := by
      have := congrArg Finsupp.degree hpn; rw [map_add] at this; omega
    rw [ha p.2 this, mul_zero]

theorem lowVanish_mul_le {W : Type*} [CommRing W] (k l : ℕ) :
    lowVanish W k * lowVanish W l ≤ lowVanish W (k + l) := by
  classical
  refine Ideal.mul_le.mpr fun a ha b hb n hn => ?_
  rw [coeff_mul]
  refine Finset.sum_eq_zero fun p hp => ?_
  have hpn : p.1 + p.2 = n := Finset.HasAntidiagonal.mem_antidiagonal.mp hp
  have hdeg : p.1.degree + p.2.degree = n.degree := by rw [← map_add, hpn]
  by_cases h1 : p.1.degree < k
  · rw [ha p.1 h1, zero_mul]
  · have : p.2.degree < l := by omega
    rw [hb p.2 this, mul_zero]

theorem span_X_le_lowVanish (W : Type*) [CommRing W] :
    Ideal.span {(X 0 : MvPowerSeries (Fin 2) W), X 1} ≤ lowVanish W 1 := by
  classical
  rw [Ideal.span_le]
  rintro φ (rfl | rfl) <;>
  · intro n hn
    have hn0 : n = 0 := (Finsupp.degree_eq_zero_iff n).mp (by omega)
    subst hn0
    rw [coeff_X]; simp [eq_comm, Finsupp.single_eq_zero]

theorem span_X_pow_le_lowVanish (W : Type*) [CommRing W] (k : ℕ) :
    (Ideal.span {(X 0 : MvPowerSeries (Fin 2) W), X 1}) ^ k ≤ lowVanish W k := by
  induction k with
  | zero => intro φ _ n hn; omega
  | succ k ih =>
    rw [pow_succ]
    exact (Ideal.mul_mono ih (span_X_le_lowVanish W)).trans (lowVanish_mul_le k 1)

end DrinfeldCurve.LocalChart

open _root_.DrinfeldCurve.LocalChart _root_.P2MW.S_DrinfeldCurve_LocalChart_exists_sub_C_eq_mk_of_sub_eq_pow_mul.DrinfeldCurve.LocalChart in
theorem solution
    (q : ℕ) {W : Type} [CommRing W]
    (c : W) (f u v : MvPowerSeries (Fin 2) W) (hv : IsUnit v)
    (hf : f - DrinfeldCurve.LocalChart.drinfeldForm q W ∈
      (Ideal.span {(X 0 : MvPowerSeries (Fin 2) W), X 1}) ^ (q + 2))
    (s : MvPowerSeries (Fin 2) W ⧸ Ideal.span {C c * v - f * u})
    (a₀ a w : W) (N : ℕ) (ha : a₀ - a = c ^ N * w)
    (e₀ : ℕ) (hN : e₀ + 1 ≤ N * (q + 1))
    (h : MvPowerSeries (Fin 2) W)
    (hh : h ∈ (Ideal.span {(X 0 : MvPowerSeries (Fin 2) W), X 1}) ^ e₀)
    (hs : s - Ideal.Quotient.mk _ (C a₀) = Ideal.Quotient.mk _ h) :
    ∃ h' : MvPowerSeries (Fin 2) W,
      h' ∈ (Ideal.span {(X 0 : MvPowerSeries (Fin 2) W), X 1}) ^ e₀ ∧
      (∀ i : ℕ, i ≤ e₀ → coeff (Finsupp.single (0 : Fin 2) i + Finsupp.single (1 : Fin 2) (e₀ - i)) h' =
        coeff (Finsupp.single (0 : Fin 2) i + Finsupp.single (1 : Fin 2) (e₀ - i)) h) ∧
      s - Ideal.Quotient.mk _ (C a) = Ideal.Quotient.mk _ h' := by
  classical
  obtain ⟨vU, rfl⟩ := hv
  set J : Ideal (MvPowerSeries (Fin 2) W) := Ideal.span {(X 0 : MvPowerSeries (Fin 2) W), X 1} with hJ

  set g : MvPowerSeries (Fin 2) W := f * u * ((vU⁻¹ : (MvPowerSeries (Fin 2) W)ˣ) : MvPowerSeries (Fin 2) W) with hg
  have hcg : C c - g ∈ (Ideal.span {C c * (vU : MvPowerSeries (Fin 2) W) - f * u}) := by
    have : C c - g = (C c * (vU : MvPowerSeries (Fin 2) W) - f * u) * ((vU⁻¹ : (MvPowerSeries (Fin 2) W)ˣ) : MvPowerSeries (Fin 2) W) := by
      rw [sub_mul, mul_assoc, Units.mul_inv, mul_one]
    rw [this]; exact Ideal.mul_mem_right _ _ (Ideal.subset_span rfl)
  have hfJ : f ∈ J ^ (q + 1) := by
    have hD : DrinfeldCurve.LocalChart.drinfeldForm q W ∈ J ^ (q + 1) := by
      unfold DrinfeldCurve.LocalChart.drinfeldForm
      have hX0 : (X 0 : MvPowerSeries (Fin 2) W) ∈ J := Ideal.subset_span (by simp)
      have hX1 : (X 1 : MvPowerSeries (Fin 2) W) ∈ J := Ideal.subset_span (by simp)
      refine Ideal.sub_mem _ ?_ ?_
      · rw [pow_succ']; exact Ideal.mul_mem_mul hX0 (Ideal.pow_mem_pow hX1 q)
      · rw [pow_succ]; exact Ideal.mul_mem_mul (Ideal.pow_mem_pow hX0 q) hX1
    have : f = (f - DrinfeldCurve.LocalChart.drinfeldForm q W) + DrinfeldCurve.LocalChart.drinfeldForm q W := by ring
    rw [this]
    exact Ideal.add_mem _ (Ideal.pow_le_pow_right (by omega) hf) hD
  have hgJ : g ∈ J ^ (q + 1) := by
    rw [hg, mul_assoc]; exact Ideal.mul_mem_right _ _ hfJ
  have hgN : g ^ N * C w ∈ J ^ (e₀ + 1) := by
    have : g ^ N ∈ J ^ (N * (q + 1)) := by rw [mul_comm, pow_mul]; exact Ideal.pow_mem_pow hgJ N
    exact Ideal.pow_le_pow_right hN (Ideal.mul_mem_right _ _ this)
  refine ⟨h + g ^ N * C w, ?_, ?_, ?_⟩
  · exact Ideal.add_mem _ hh (Ideal.pow_le_pow_right (Nat.le_succ e₀) hgN)
  · intro i hi
    rw [map_add]
    have : coeff (Finsupp.single (0 : Fin 2) i + Finsupp.single (1 : Fin 2) (e₀ - i)) (g ^ N * C w) = 0 := by
      apply span_X_pow_le_lowVanish W (e₀ + 1) hgN
      rw [map_add, Finsupp.degree_single, Finsupp.degree_single]; omega
    rw [this, add_zero]
  ·
    have h1 : s - Ideal.Quotient.mk (Ideal.span {C c * (vU : MvPowerSeries (Fin 2) W) - f * u}) (C a) =
        (s - Ideal.Quotient.mk (Ideal.span {C c * (vU : MvPowerSeries (Fin 2) W) - f * u}) (C a₀)) + Ideal.Quotient.mk (Ideal.span {C c * (vU : MvPowerSeries (Fin 2) W) - f * u}) (C (a₀ - a)) := by
      rw [map_sub (C : W →+* _), map_sub]; ring
    rw [h1, hs, ← map_add]
    apply (Ideal.Quotient.eq).mpr
    rw [ha, map_mul, map_pow]

    have : h + (C c) ^ N * C w - (h + g ^ N * C w) = ((C c) ^ N - g ^ N) * C w := by ring
    rw [this]
    exact Ideal.mul_mem_right _ _ (by
      obtain ⟨r, hr⟩ := sub_dvd_pow_sub_pow (C c) g N
      rw [hr]; exact Ideal.mul_mem_right _ _ hcg)
