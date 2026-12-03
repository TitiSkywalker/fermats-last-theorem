import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.Ring.Units
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Completion.InfinitePlace
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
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
import Mathlib.NumberTheory.NumberField.InfinitePlace.Ramification
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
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
import P2M.Util

namespace P2MW.S_NumberField_InfinitePlace_natCard_units_completion_quotient_range_powMonoidHom_of_isReal

set_option autoImplicit false

theorem P2mS26ArchPowR.index_range_powMonoidHom_congr {G H : Type*} [CommGroup G] [CommGroup H] (φ : G ≃* H) (n : ℕ) :
    (powMonoidHom n : G →* G).range.index = (powMonoidHom n : H →* H).range.index := by
  rw [← Subgroup.index_map_of_bijective (f := φ.toMonoidHom) φ.bijective, ← MonoidHom.range_comp]
  have hc : φ.toMonoidHom.comp (powMonoidHom n) = (powMonoidHom n).comp φ.toMonoidHom := by
    ext x; simp
  rw [hc, MonoidHom.range_comp, MonoidHom.range_eq_top.2 φ.surjective, ← MonoidHom.range_eq_map]

theorem P2mS26ArchPowR.range_powMonoidHom_real_units_eq_top_of_odd {n : ℕ} (hn : Odd n) :
    (powMonoidHom n : ℝˣ →* ℝˣ).range = ⊤ := by
  have hn0 : n ≠ 0 := by rintro rfl; exact Nat.not_odd_zero hn
  rw [eq_top_iff]
  rintro u -
  rcases le_or_gt 0 (u : ℝ) with hu | hu
  · have hy : ((u : ℝ) ^ ((n : ℝ)⁻¹)) ^ n = u := Real.rpow_inv_natCast_pow hu hn0
    have hy0 : (u : ℝ) ^ ((n : ℝ)⁻¹) ≠ 0 := by
      intro h; rw [h, zero_pow hn0] at hy; exact u.ne_zero hy.symm
    exact ⟨Units.mk0 _ hy0, Units.ext (by simp [hy])⟩
  · have hu' : 0 ≤ -(u : ℝ) := by linarith
    have hy : (-((-(u : ℝ)) ^ ((n : ℝ)⁻¹))) ^ n = u := by
      rw [Odd.neg_pow hn, Real.rpow_inv_natCast_pow hu' hn0, neg_neg]
    have hy0 : -((-(u : ℝ)) ^ ((n : ℝ)⁻¹)) ≠ 0 := by
      intro h; rw [h, zero_pow hn0] at hy; exact u.ne_zero hy.symm
    exact ⟨Units.mk0 _ hy0, Units.ext (by simp only [powMonoidHom_apply, Units.val_pow_eq_pow_val, Units.val_mk0, hy])⟩

theorem P2mS26ArchPowR.range_powMonoidHom_real_units_eq_posSubgroup {n : ℕ} (hn : Even n) (hn0 : n ≠ 0) :
    (powMonoidHom n : ℝˣ →* ℝˣ).range = Units.posSubgroup ℝ := by
  ext u
  constructor
  · rintro ⟨v, rfl⟩
    simp only [Units.mem_posSubgroup, powMonoidHom_apply, Units.val_pow_eq_pow_val]
    exact hn.pow_pos v.ne_zero
  · intro hu
    rw [Units.mem_posSubgroup] at hu
    have hy : ((u : ℝ) ^ ((n : ℝ)⁻¹)) ^ n = u := Real.rpow_inv_natCast_pow hu.le hn0
    have hy0 : (u : ℝ) ^ ((n : ℝ)⁻¹) ≠ 0 := by
      intro h; rw [h, zero_pow hn0] at hy; exact u.ne_zero hy.symm
    exact ⟨Units.mk0 _ hy0, Units.ext (by simp [hy])⟩

theorem P2mS26ArchPowR.index_posSubgroup_real : (Units.posSubgroup ℝ).index = 2 := by
  rw [Subgroup.index_eq_two_iff]
  refine ⟨-1, fun b => ?_⟩
  simp only [Units.mem_posSubgroup, Units.val_neg, mul_neg, mul_one]
  rcases lt_or_gt_of_ne b.ne_zero with h | h
  · exact Or.inl ⟨by linarith, by linarith⟩
  · exact Or.inr ⟨h, by linarith⟩

theorem P2mS26ArchPowR.index_range_powMonoidHom_real_units {n : ℕ} (hn : 0 < n) :
    (powMonoidHom n : ℝˣ →* ℝˣ).range.index = if Even n then 2 else 1 := by
  split_ifs with h
  · rw [range_powMonoidHom_real_units_eq_posSubgroup h hn.ne', index_posSubgroup_real]
  · rw [range_powMonoidHom_real_units_eq_top_of_odd (Nat.not_even_iff_odd.1 h), Subgroup.index_top]

theorem solution {K : Type*} [Field K]
    (w : NumberField.InfinitePlace K) (hw : w.IsReal) {n : ℕ} (hn : 0 < n) :
    Nat.card ((w.Completion)ˣ ⧸ (powMonoidHom n : (w.Completion)ˣ →* (w.Completion)ˣ).range)
      = if Even n then 2 else 1 := by
  rw [← Subgroup.index_eq_card,
    P2mS26ArchPowR.index_range_powMonoidHom_congr
      (Units.mapEquiv (NumberField.InfinitePlace.Completion.ringEquivRealOfIsReal hw).toMulEquiv) n,
    P2mS26ArchPowR.index_range_powMonoidHom_real_units hn]

end S_NumberField_InfinitePlace_natCard_units_completion_quotient_range_powMonoidHom_of_isReal
end P2MW

-- merged from Theorems/Thm_NumberField_InfinitePlace_natCard_units_completion_quotient_range_powMonoidHom_of_isReal.lean
section
set_option autoImplicit false
theorem NumberField.InfinitePlace.natCard_units_completion_quotient_range_powMonoidHom_of_isReal {K : Type*} [Field K]
    (w : NumberField.InfinitePlace K) (hw : w.IsReal) {n : ℕ} (hn : 0 < n) :
    Nat.card ((w.Completion)ˣ ⧸ (powMonoidHom n : (w.Completion)ˣ →* (w.Completion)ˣ).range)
      = if Even n then 2 else 1 := by p2m_exact_reverting @_root_.P2MW.S_NumberField_InfinitePlace_natCard_units_completion_quotient_range_powMonoidHom_of_isReal.solution

end
