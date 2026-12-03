import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.Ring.Units
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.ScottTopology
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.UpperLowerSetTopology
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_InfinitePlace_isOpen_range_powMonoidHom_units_completion

set_option autoImplicit false

namespace P2mS26B7inf

theorem mem_range_powMonoidHom_iff_of_mulEquiv {G H : Type*} [CommGroup G] [CommGroup H] (φ : G ≃* H) (n : ℕ) (u : G) :
    u ∈ (powMonoidHom n : G →* G).range ↔ φ u ∈ (powMonoidHom n : H →* H).range := by
  constructor
  · rintro ⟨v, rfl⟩
    exact ⟨φ v, by simp [map_pow]⟩
  · rintro ⟨v, hv⟩
    refine ⟨φ.symm v, φ.injective ?_⟩
    simp only [powMonoidHom_apply] at hv ⊢
    rw [map_pow, MulEquiv.apply_symm_apply, hv]

theorem range_powMonoidHom_units_eq_top_of_isAlgClosed (F : Type*) [Field F] [IsAlgClosed F]
    {n : ℕ} (hn : 0 < n) : (powMonoidHom n : Fˣ →* Fˣ).range = ⊤ := by
  rw [eq_top_iff]
  rintro u -
  obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq (u : F) hn
  have hz0 : z ≠ 0 := by
    rintro rfl
    rw [zero_pow hn.ne'] at hz
    exact u.ne_zero hz.symm
  refine ⟨Units.mk0 z hz0, ?_⟩
  ext
  simp [hz]

theorem range_powMonoidHom_real_units_eq_top_of_odd {n : ℕ} (hn : Odd n) :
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

theorem range_powMonoidHom_real_units_eq_posSubgroup {n : ℕ} (hn : Even n) (hn0 : n ≠ 0) :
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

end P2mS26B7inf

theorem solution {K : Type*} [Field K]
    (w : NumberField.InfinitePlace K) {n : ℕ} (hn : 0 < n) :
    IsOpen ((powMonoidHom n : (w.Completion)ˣ →* (w.Completion)ˣ).range : Set (w.Completion)ˣ) := by
  rcases w.isReal_or_isComplex with hw | hw
  ·
    have he : Continuous (NumberField.InfinitePlace.Completion.extensionEmbeddingOfIsReal hw) :=
      (NumberField.InfinitePlace.Completion.isometry_extensionEmbeddingOfIsReal hw).continuous
    let e := NumberField.InfinitePlace.Completion.ringEquivRealOfIsReal hw
    have hee : ∀ x, e x = NumberField.InfinitePlace.Completion.extensionEmbeddingOfIsReal hw x := fun x => rfl
    rcases Nat.even_or_odd n with hev | hodd
    · have hset : ((powMonoidHom n : (w.Completion)ˣ →* (w.Completion)ˣ).range : Set (w.Completion)ˣ)
          = (fun u : (w.Completion)ˣ => NumberField.InfinitePlace.Completion.extensionEmbeddingOfIsReal hw u)
              ⁻¹' Set.Ioi 0 := by
        ext u
        rw [SetLike.mem_coe, P2mS26B7inf.mem_range_powMonoidHom_iff_of_mulEquiv (Units.mapEquiv e.toMulEquiv) n u,
          P2mS26B7inf.range_powMonoidHom_real_units_eq_posSubgroup hev hn.ne', Units.mem_posSubgroup]
        rfl
      rw [hset]
      exact isOpen_Ioi.preimage (he.comp Units.continuous_val)
    · have htop : (powMonoidHom n : (w.Completion)ˣ →* (w.Completion)ˣ).range = ⊤ := by
        ext u
        rw [P2mS26B7inf.mem_range_powMonoidHom_iff_of_mulEquiv (Units.mapEquiv e.toMulEquiv) n u,
          P2mS26B7inf.range_powMonoidHom_real_units_eq_top_of_odd hodd]
        simp only [Subgroup.mem_top]
      rw [htop]
      exact isOpen_univ
  ·
    let e := NumberField.InfinitePlace.Completion.ringEquivComplexOfIsComplex hw
    have htop : (powMonoidHom n : (w.Completion)ˣ →* (w.Completion)ˣ).range = ⊤ := by
      ext u
      rw [P2mS26B7inf.mem_range_powMonoidHom_iff_of_mulEquiv (Units.mapEquiv e.toMulEquiv) n u,
        P2mS26B7inf.range_powMonoidHom_units_eq_top_of_isAlgClosed ℂ hn]
      simp only [Subgroup.mem_top]
    rw [htop]
    exact isOpen_univ

end S_NumberField_InfinitePlace_isOpen_range_powMonoidHom_units_completion
end P2MW

-- merged from Theorems/Thm_NumberField_InfinitePlace_isOpen_range_powMonoidHom_units_completion.lean
section
set_option autoImplicit false
theorem NumberField.InfinitePlace.isOpen_range_powMonoidHom_units_completion {K : Type*} [Field K]
    (w : NumberField.InfinitePlace K) {n : ℕ} (hn : 0 < n) :
    IsOpen ((powMonoidHom n : (w.Completion)ˣ →* (w.Completion)ˣ).range : Set (w.Completion)ˣ) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_InfinitePlace_isOpen_range_powMonoidHom_units_completion.solution

end
