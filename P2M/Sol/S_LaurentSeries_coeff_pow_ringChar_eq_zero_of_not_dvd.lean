import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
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
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Pi.Interval
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LaurentSeries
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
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

namespace P2MW.S_LaurentSeries_coeff_pow_ringChar_eq_zero_of_not_dvd

universe u

set_option autoImplicit false

namespace LaurentSeries
p2m_open "LaurentSeries"

open HahnSeries

variable {K : Type u} [CommRing K]

theorem charP_of_coeff (ℓ : ℕ) [CharP K ℓ] : CharP (LaurentSeries K) ℓ :=
  charP_of_injective_ringHom (HahnSeries.C_injective (Γ := ℤ) (R := K)) ℓ

theorem coeff_pow_ringChar_eq_zero_of_not_dvd
    (ℓ : ℕ) [Fact ℓ.Prime] [CharP K ℓ]
    (g : LaurentSeries K) (n : ℤ) (hn : ¬ (ℓ : ℤ) ∣ n) :
    (g ^ ℓ).coeff n = 0 := by
  classical
  haveI := charP_of_coeff (K := K) ℓ
  have hℓpos : 0 < ℓ := (Fact.out : ℓ.Prime).pos

  set M : ℤ := max (n + 1) 0 with hM
  have hMn : n < (ℓ : ℤ) * M := by
    rcases le_or_gt 0 (n + 1) with h | h
    · have hM' : M = n + 1 := max_eq_left h
      have h1 : (1 : ℤ) ≤ ℓ := by exact_mod_cast hℓpos
      nlinarith
    · have hM' : M = 0 := max_eq_right (le_of_lt h)
      rw [hM', mul_zero]
      linarith

  set H : LaurentSeries K := ∑ k ∈ Finset.Ico g.order M, HahnSeries.single k (g.coeff k) with hH
  set T : LaurentSeries K := g - H with hT
  have hHcoeff : ∀ k : ℤ, H.coeff k = if k ∈ Finset.Ico g.order M then g.coeff k else 0 := by
    intro k
    rw [hH, HahnSeries.coeff_sum]
    simp_rw [HahnSeries.coeff_single]
    by_cases hk : k ∈ Finset.Ico g.order M
    · rw [if_pos hk, Finset.sum_eq_single k]
      · rw [if_pos rfl]
      · intro b _ hb
        exact if_neg fun h => hb h.symm
      · intro hk'
        exact absurd hk hk'
    · rw [if_neg hk]
      exact Finset.sum_eq_zero fun b hb => if_neg fun h => by rw [h] at hk; exact hk hb
  have hTcoeff : ∀ k : ℤ, k < M → T.coeff k = 0 := by
    intro k hk
    rw [hT, HahnSeries.coeff_sub, hHcoeff]
    split_ifs with hmem
    · exact sub_self _
    · rw [Finset.mem_Ico, not_and_or, not_le] at hmem
      rcases hmem with hlt | hge
      · by_cases hg : g = 0
        · simp [hg]
        · rw [HahnSeries.coeff_eq_zero_of_lt_order hlt, sub_zero]
      · exact absurd hk (not_lt.mpr (le_of_not_gt hge))

  have hTtop : ((M : ℤ) : WithTop ℤ) ≤ T.orderTop :=
    HahnSeries.le_orderTop_iff_forall.mpr fun j hj => hTcoeff j (WithTop.coe_lt_coe.mp hj)
  have hTpow : (T ^ ℓ).coeff n = 0 := by
    apply HahnSeries.coeff_eq_zero_of_lt_orderTop
    refine lt_of_lt_of_le ?_ HahnSeries.orderTop_nsmul_le_orderTop_pow
    refine lt_of_lt_of_le ?_ (nsmul_le_nsmul_right hTtop ℓ)
    rw [← WithTop.coe_nsmul, WithTop.coe_lt_coe, nsmul_eq_mul]
    exact hMn

  have hHpow : (H ^ ℓ).coeff n = 0 := by
    rw [hH, sum_pow_char]
    simp_rw [HahnSeries.single_pow]
    rw [HahnSeries.coeff_sum]
    refine Finset.sum_eq_zero fun k _ => ?_
    rw [HahnSeries.coeff_single_of_ne]
    intro hnk
    apply hn
    rw [hnk, ← natCast_zsmul, smul_eq_mul]
    exact dvd_mul_right _ _

  have hg : g = H + T := by rw [hT, add_sub_cancel]
  rw [hg, add_pow_char, HahnSeries.coeff_add, hHpow, hTpow, add_zero]

end LaurentSeries

theorem solution
    {K : Type u} [CommRing K] (ℓ : ℕ) [Fact ℓ.Prime] [CharP K ℓ]
    (g : LaurentSeries K) (n : ℤ) (hn : ¬ (ℓ : ℤ) ∣ n) :
    (g ^ ℓ).coeff n = 0 :=
  LaurentSeries.coeff_pow_ringChar_eq_zero_of_not_dvd ℓ g n hn

end S_LaurentSeries_coeff_pow_ringChar_eq_zero_of_not_dvd
end P2MW

-- merged from Theorems/Thm_LaurentSeries_coeff_pow_ringChar_eq_zero_of_not_dvd.lean
section
universe u

theorem LaurentSeries.coeff_pow_ringChar_eq_zero_of_not_dvd
    {K : Type u} [CommRing K] (ℓ : ℕ) [Fact ℓ.Prime] [CharP K ℓ]
    (g : LaurentSeries K) (n : ℤ) (hn : ¬ (ℓ : ℤ) ∣ n) :
    (g ^ ℓ).coeff n = 0 := by p2m_exact_reverting @_root_.P2MW.S_LaurentSeries_coeff_pow_ringChar_eq_zero_of_not_dvd.solution

end
