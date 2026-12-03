import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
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
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ModularCurve_exists_eq_mul_of_mem_nonunits_of_forall_mem_iff_gaussPresentation

set_option autoImplicit false

theorem solution
    (L : Type) [Field L] [CharZero L]
    (K : IntermediateField L (LaurentSeries L))
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    [Algebra A ↥K] [IsScalarTower A L ↥K]
    (ϖ : A) (hϖ : IsLocalRing.maximalIdeal A = Ideal.span {ϖ})
    (W₀ : ValuationSubring ↥K)
    (hW₀ : ∀ f : ↥K, f ∈ W₀ ↔ ∃ x y : PowerSeries A, y.map (IsLocalRing.residue A) ≠ 0 ∧
      (f : LaurentSeries L) * HahnSeries.ofPowerSeries ℤ L (y.map (algebraMap A L))
        = HahnSeries.ofPowerSeries ℤ L (x.map (algebraMap A L))) :
    ∀ f : ↥K, f ∈ W₀.nonunits → ∃ g : ↥K, g ∈ W₀ ∧ f = algebraMap A ↥K ϖ * g := by
  classical
  intro f hf

  set ι : A →+* L := algebraMap A L with hι
  have hιinj : Function.Injective ι := IsFractionRing.injective A L

  have hϖ0 : ϖ ≠ 0 := by
    intro h
    apply IsDiscreteValuationRing.not_isField A
    rw [IsLocalRing.isField_iff_maximalIdeal_eq, hϖ, h, Ideal.span_singleton_eq_bot]

  have hAK : ∀ a : A, ((algebraMap A ↥K a : ↥K) : LaurentSeries L) = HahnSeries.C (ι a) := by
    intro a
    rw [IsScalarTower.algebraMap_apply A L ↥K]
    show HahnSeries.ofPowerSeries ℤ L (algebraMap L (PowerSeries L) (ι a)) = _
    simp [HahnSeries.ofPowerSeries_C]
  have hϖK : (algebraMap A ↥K ϖ : ↥K) ≠ 0 := by
    intro h
    have := congrArg (fun z : ↥K => (z : LaurentSeries L)) h
    simp only [hAK, ZeroMemClass.coe_zero] at this
    exact HahnSeries.C_ne_zero ((map_ne_zero_iff ι hιinj).mpr hϖ0) this

  by_cases hf0 : f = 0
  · exact ⟨0, W₀.zero_mem, by rw [hf0, mul_zero]⟩

  have hfW : f ∈ W₀ := W₀.nonunits_subset hf
  obtain ⟨x, y, hy, hxy⟩ := (hW₀ f).mp hfW

  have hx : x.map (IsLocalRing.residue A) = 0 := by
    by_contra hx
    have hfinv : f⁻¹ ∈ W₀ := by
      refine (hW₀ f⁻¹).mpr ⟨y, x, hx, ?_⟩
      have hfL : (f : LaurentSeries L) ≠ 0 := by
        intro h; exact hf0 (Subtype.ext h)
      rw [show ((f⁻¹ : ↥K) : LaurentSeries L) = ((f : ↥K) : LaurentSeries L)⁻¹ from rfl, ← hxy]
      field_simp
    have h1 : W₀.valuation (f : ↥K) < 1 := (ValuationSubring.mem_nonunits_iff W₀).mp hf
    have h2 : W₀.valuation (f⁻¹ : ↥K) ≤ 1 := (W₀.valuation_le_one_iff _).mpr hfinv
    rw [map_inv₀, inv_le_one₀ ((map_ne_zero _).mpr hf0 |>.bot_lt)] at h2
    exact absurd h1 (not_lt.mpr h2)

  have hcoef : ∀ n : ℕ, ∃ c : A, PowerSeries.coeff n x = ϖ * c := by
    intro n
    have h1 : PowerSeries.coeff n x ∈ IsLocalRing.maximalIdeal A := by
      rw [← IsLocalRing.ker_residue, RingHom.mem_ker]
      have := congrArg (PowerSeries.coeff n) hx
      rwa [PowerSeries.coeff_map, map_zero] at this
    rw [hϖ, Ideal.mem_span_singleton'] at h1
    obtain ⟨c, hc⟩ := h1
    exact ⟨c, by rw [← hc, mul_comm]⟩
  choose c hc using hcoef
  set x' : PowerSeries A := PowerSeries.mk c with hx'
  have hxx' : x = PowerSeries.C ϖ * x' := by
    ext n
    rw [PowerSeries.coeff_C_mul, hx', PowerSeries.coeff_mk, hc]

  refine ⟨(algebraMap A ↥K ϖ)⁻¹ * f, ?_, by rw [← mul_assoc, mul_inv_cancel₀ hϖK, one_mul]⟩
  refine (hW₀ _).mpr ⟨x', y, hy, ?_⟩
  have hC : HahnSeries.C (ι ϖ) ≠ (0 : LaurentSeries L) := HahnSeries.C_ne_zero ((map_ne_zero_iff ι hιinj).mpr hϖ0)
  have hxL : HahnSeries.ofPowerSeries ℤ L (x.map ι) = HahnSeries.C (ι ϖ) * HahnSeries.ofPowerSeries ℤ L (x'.map ι) := by
    rw [hxx', map_mul, PowerSeries.map_C, map_mul, HahnSeries.ofPowerSeries_C]
  rw [IntermediateField.coe_mul, show (((algebraMap A ↥K ϖ)⁻¹ : ↥K) : LaurentSeries L) = (((algebraMap A ↥K ϖ : ↥K)) : LaurentSeries L)⁻¹ from rfl,
    hAK, mul_assoc, hxy, hxL, ← mul_assoc, inv_mul_cancel₀ hC, one_mul]

end S_ModularCurve_exists_eq_mul_of_mem_nonunits_of_forall_mem_iff_gaussPresentation
end P2MW

-- merged from Theorems/Thm_ModularCurve_exists_eq_mul_of_mem_nonunits_of_forall_mem_iff_gaussPresentation.lean
section
set_option autoImplicit false

theorem ModularCurve.exists_eq_mul_of_mem_nonunits_of_forall_mem_iff_gaussPresentation
    (L : Type) [Field L] [CharZero L]
    (K : IntermediateField L (LaurentSeries L))
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    [Algebra A ↥K] [IsScalarTower A L ↥K]
    (ϖ : A) (hϖ : IsLocalRing.maximalIdeal A = Ideal.span {ϖ})
    (W₀ : ValuationSubring ↥K)
    (hW₀ : ∀ f : ↥K, f ∈ W₀ ↔ ∃ x y : PowerSeries A, y.map (IsLocalRing.residue A) ≠ 0 ∧
      (f : LaurentSeries L) * HahnSeries.ofPowerSeries ℤ L (y.map (algebraMap A L))
        = HahnSeries.ofPowerSeries ℤ L (x.map (algebraMap A L))) :
    ∀ f : ↥K, f ∈ W₀.nonunits → ∃ g : ↥K, g ∈ W₀ ∧ f = algebraMap A ↥K ϖ * g := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_eq_mul_of_mem_nonunits_of_forall_mem_iff_gaussPresentation.solution

end
