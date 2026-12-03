import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.MvPowerSeries.Substitution
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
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
import Definitions.Def_ModularCurve_TateSlots
import Definitions.Def_ModularCurve_PhiGen
import Theorems.Thm_ModularCurve_coeff_slotSubst_tateUnivX
import Theorems.Thm_ModularCurve_coeff_slotSubst_tateUnivY
namespace P2MW.S_ModularCurve_qTwist_nonToricPoint_of_pow_eq_one

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

open ModularCurve

namespace P2MKcQTwistSlot

universe u

variable {K : Type u} [CommRing K]

theorem qTwist_ofPowerSeries (u : Kˣ) (f : PowerSeries K) :
    qTwist u (HahnSeries.ofPowerSeries ℤ K f) =
      HahnSeries.ofPowerSeries ℤ K (PowerSeries.rescale (u : K) f) := by
  ext k
  rw [qTwist_coeff]
  rcases le_or_gt 0 k with hk | hk
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hk
    rw [HahnSeries.ofPowerSeries_apply_coeff, HahnSeries.ofPowerSeries_apply_coeff,
      PowerSeries.coeff_rescale, zpow_natCast, Units.val_pow_eq_pow_val]
  · have h0 : ∀ g : PowerSeries K, (HahnSeries.ofPowerSeries ℤ K g).coeff k = 0 := by
      intro g
      rw [HahnSeries.ofPowerSeries_apply]
      apply HahnSeries.embDomain_notin_range
      rintro ⟨n, hn⟩
      have : (0 : ℤ) ≤ k := by rw [← hn]; exact Int.natCast_nonneg n
      omega
    rw [h0, h0, mul_zero]

theorem zeta_pow_of_eq {M : ℕ} (ζ : Kˣ) (hζ : ζ ^ M = 1) {n m t : ℕ} (h : n = M * m + t) :
    (ζ : K) ^ n = (ζ : K) ^ t := by
  rw [h, pow_add, pow_mul, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, hζ, one_pow,
    Units.val_one, one_mul]

theorem zeta_pow_mul_of_add_eq {M : ℕ} (ζ : Kˣ) (hζ : ζ ^ M = 1) {n m t : ℕ} (h : n + t = M * m) :
    (ζ : K) ^ n * (ζ : K) ^ t = 1 := by
  rw [← pow_add, h, pow_mul, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, hζ, one_pow,
    Units.val_one]

theorem val_mul_pow_pow (c ζ : Kˣ) (j e : ℕ) :
    ((c * ζ ^ j : Kˣ) : K) ^ e = (c : K) ^ e * (ζ : K) ^ (j * e) := by
  rw [Units.val_mul, Units.val_pow_eq_pow_val, mul_pow, ← pow_mul]

theorem val_inv_mul_pow_pow (c ζ : Kˣ) (j e : ℕ) :
    (((c * ζ ^ j)⁻¹ : Kˣ) : K) ^ e * (ζ : K) ^ (j * e) = ((c⁻¹ : Kˣ) : K) ^ e := by
  have h : ((c * ζ ^ j)⁻¹ : Kˣ) ^ e * ζ ^ (j * e) = c⁻¹ ^ e := by
    rw [mul_inv, mul_pow, inv_pow (ζ ^ j), ← pow_mul, mul_assoc, inv_mul_cancel, mul_one]
  have h' := congrArg Units.val h
  rw [Units.val_mul, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val,
    Units.val_pow_eq_pow_val] at h'
  exact h'

theorem term_twist {M : ℕ} (ζ : Kˣ) (hζ : ζ ^ M = 1) (c : Kˣ) (j n m e : ℕ) (hj : 0 < j)
    (α β γ : K) :
    (ζ : K) ^ n * (α * (if n = M * m + j * e then (c : K) ^ e else 0) +
        β * (if n + j * e = M * m then ((c⁻¹ : Kˣ) : K) ^ e else 0) +
        γ * (if n = M * m then 1 else 0)) =
      α * (if n = M * m + j * e then ((c * ζ ^ j : Kˣ) : K) ^ e else 0) +
        β * (if n + j * e = M * m then (((c * ζ ^ j)⁻¹ : Kˣ) : K) ^ e else 0) +
        γ * (if n = M * m then 1 else 0) := by
  have S1 : (ζ : K) ^ n * (if n = M * m + j * e then (c : K) ^ e else 0) =
      (if n = M * m + j * e then ((c * ζ ^ j : Kˣ) : K) ^ e else 0) := by
    by_cases h : n = M * m + j * e
    · rw [if_pos h, if_pos h, val_mul_pow_pow, zeta_pow_of_eq ζ hζ h]; ring
    · rw [if_neg h, if_neg h, mul_zero]
  have S2 : (ζ : K) ^ n * (if n + j * e = M * m then ((c⁻¹ : Kˣ) : K) ^ e else 0) =
      (if n + j * e = M * m then (((c * ζ ^ j)⁻¹ : Kˣ) : K) ^ e else 0) := by
    by_cases h : n + j * e = M * m
    · rw [if_pos h, if_pos h, ← val_inv_mul_pow_pow c ζ j e]
      have hz : (ζ : K) ^ n * (ζ : K) ^ (j * e) = 1 := zeta_pow_mul_of_add_eq ζ hζ h
      linear_combination ((((c * ζ ^ j)⁻¹ : Kˣ) : K) ^ e) * hz
    · rw [if_neg h, if_neg h, mul_zero]
  have S3 : (ζ : K) ^ n * (if n = M * m then (1 : K) else 0) = (if n = M * m then 1 else 0) := by
    by_cases h : n = M * m
    · rw [if_pos h]
      have := zeta_pow_of_eq ζ hζ (t := 0) (m := m) (n := n) (by omega)
      rw [this, pow_zero, mul_one]
    · rw [if_neg h, mul_zero]
  calc (ζ : K) ^ n * (α * (if n = M * m + j * e then (c : K) ^ e else 0) +
        β * (if n + j * e = M * m then ((c⁻¹ : Kˣ) : K) ^ e else 0) +
        γ * (if n = M * m then 1 else 0))
        = α * ((ζ : K) ^ n * (if n = M * m + j * e then (c : K) ^ e else 0)) +
          β * ((ζ : K) ^ n * (if n + j * e = M * m then ((c⁻¹ : Kˣ) : K) ^ e else 0)) +
          γ * ((ζ : K) ^ n * (if n = M * m then 1 else 0)) := by ring
    _ = _ := by rw [S1, S2, S3]

theorem head_twist (ζ : Kˣ) (c : Kˣ) (j n : ℕ) (hj : 0 < j) (δ : ℕ → K) :
    (ζ : K) ^ n * (if j ∣ n then δ (n / j) * (c : K) ^ (n / j) else 0) =
      (if j ∣ n then δ (n / j) * ((c * ζ ^ j : Kˣ) : K) ^ (n / j) else 0) := by
  split_ifs with hjn
  · obtain ⟨d, rfl⟩ := hjn
    rw [Nat.mul_div_cancel_left d hj, val_mul_pow_pow]
    ring
  · rw [mul_zero]

theorem rescale_slotSubst_tateUnivX (M : ℕ) [NeZero M] (ζ : Kˣ) (hζ : ζ ^ M = 1) (c : Kˣ)
    (j : ℕ) (hj : 0 < j) (hjM : j < M) :
    PowerSeries.rescale (ζ : K) (slotSubst K M c j tateUnivX) =
      slotSubst K M (c * ζ ^ j) j tateUnivX := by
  ext n
  rw [PowerSeries.coeff_rescale, coeff_slotSubst_tateUnivX M c j hj hjM n,
    coeff_slotSubst_tateUnivX M (c * ζ ^ j) j hj hjM n, mul_add, Finset.mul_sum]
  congr 1
  · exact head_twist ζ c j n hj (fun d => ((d : ℕ) : K))
  · refine Finset.sum_congr rfl fun m _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun e _ => ?_
    have := term_twist ζ hζ c j n m e hj (e : K) (e : K) (-(2 * (e : K)))
    have lhs : (e : K) * ((if n = M * m + j * e then (c : K) ^ e else 0) +
        (if n + j * e = M * m then ((c⁻¹ : Kˣ) : K) ^ e else 0) - (if n = M * m then 2 else 0)) =
        (e : K) * (if n = M * m + j * e then (c : K) ^ e else 0) +
        (e : K) * (if n + j * e = M * m then ((c⁻¹ : Kˣ) : K) ^ e else 0) +
        (-(2 * (e : K))) * (if n = M * m then 1 else 0) := by
      split_ifs <;> ring
    have rhs : (e : K) * ((if n = M * m + j * e then ((c * ζ ^ j : Kˣ) : K) ^ e else 0) +
        (if n + j * e = M * m then (((c * ζ ^ j)⁻¹ : Kˣ) : K) ^ e else 0) -
        (if n = M * m then 2 else 0)) =
        (e : K) * (if n = M * m + j * e then ((c * ζ ^ j : Kˣ) : K) ^ e else 0) +
        (e : K) * (if n + j * e = M * m then (((c * ζ ^ j)⁻¹ : Kˣ) : K) ^ e else 0) +
        (-(2 * (e : K))) * (if n = M * m then 1 else 0) := by
      split_ifs <;> ring
    rw [lhs, rhs, this]

theorem rescale_slotSubst_tateUnivY (M : ℕ) [NeZero M] (ζ : Kˣ) (hζ : ζ ^ M = 1) (c : Kˣ)
    (j : ℕ) (hj : 0 < j) (hjM : j < M) :
    PowerSeries.rescale (ζ : K) (slotSubst K M c j tateUnivY) =
      slotSubst K M (c * ζ ^ j) j tateUnivY := by
  ext n
  rw [PowerSeries.coeff_rescale, coeff_slotSubst_tateUnivY M c j hj hjM n,
    coeff_slotSubst_tateUnivY M (c * ζ ^ j) j hj hjM n, mul_add, Finset.mul_sum]
  congr 1
  · exact head_twist ζ c j n hj (fun d => (((d.choose 2 : ℕ)) : K))
  · refine Finset.sum_congr rfl fun m _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun e _ => ?_
    have := term_twist ζ hζ c j n m e hj (((e.choose 2 : ℕ)) : K)
      (-((((e + 1).choose 2 : ℕ)) : K)) (e : K)
    have lhs : ((if n = M * m + j * e then (((e.choose 2 : ℕ)) : K) * (c : K) ^ e else 0) -
        (if n + j * e = M * m then ((((e + 1).choose 2 : ℕ)) : K) * ((c⁻¹ : Kˣ) : K) ^ e else 0) +
        (if n = M * m then (e : K) else 0)) =
        (((e.choose 2 : ℕ)) : K) * (if n = M * m + j * e then (c : K) ^ e else 0) +
        (-((((e + 1).choose 2 : ℕ)) : K)) *
          (if n + j * e = M * m then ((c⁻¹ : Kˣ) : K) ^ e else 0) +
        (e : K) * (if n = M * m then 1 else 0) := by
      split_ifs <;> ring
    have rhs : ((if n = M * m + j * e then (((e.choose 2 : ℕ)) : K) * ((c * ζ ^ j : Kˣ) : K) ^ e
          else 0) -
        (if n + j * e = M * m then
          ((((e + 1).choose 2 : ℕ)) : K) * (((c * ζ ^ j)⁻¹ : Kˣ) : K) ^ e else 0) +
        (if n = M * m then (e : K) else 0)) =
        (((e.choose 2 : ℕ)) : K) * (if n = M * m + j * e then ((c * ζ ^ j : Kˣ) : K) ^ e else 0) +
        (-((((e + 1).choose 2 : ℕ)) : K)) *
          (if n + j * e = M * m then (((c * ζ ^ j)⁻¹ : Kˣ) : K) ^ e else 0) +
        (e : K) * (if n = M * m then 1 else 0) := by
      split_ifs <;> ring
    rw [lhs, rhs, this]

theorem main (M : ℕ) [NeZero M] (ζ : Kˣ) (hζ : ζ ^ M = 1) (c : Kˣ)
    (j : ℕ) (hj : 0 < j) (hjM : j < M) :
    (qTwist ζ (nonToricPoint K M c j).1, qTwist ζ (nonToricPoint K M c j).2) =
      nonToricPoint K M (c * ζ ^ j) j := by
  rw [nonToricPoint, nonToricPoint, Prod.mk.injEq, qTwist_ofPowerSeries, qTwist_ofPowerSeries,
    rescale_slotSubst_tateUnivX M ζ hζ c j hj hjM, rescale_slotSubst_tateUnivY M ζ hζ c j hj hjM]
  exact ⟨rfl, rfl⟩

end P2MKcQTwistSlot

open ModularCurve

universe u in
theorem solution
    (K : Type u) [CommRing K] (M : ℕ) [NeZero M] (ζ : Kˣ) (hζ : ζ ^ M = 1) (c : Kˣ)
    (j : ℕ) (hj : 0 < j) (hjM : j < M) :
    (qTwist ζ (nonToricPoint K M c j).1, qTwist ζ (nonToricPoint K M c j).2) =
      nonToricPoint K M (c * ζ ^ j) j :=
  P2MKcQTwistSlot.main M ζ hζ c j hj hjM
