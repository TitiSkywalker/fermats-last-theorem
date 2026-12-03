import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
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

namespace P2MW.S_LaurentSeries_forall_coeff_mem_map_maximalIdeal_of_mul_eq_C_of_forall_coeff_mem_range_of_isUnit_coeff_order

set_option autoImplicit false

theorem solution
    (A L : Type) [CommRing A] [Field L] [Algebra A L] (hinj : Function.Injective (algebraMap A L))
    (I : Ideal A)
    (Y Z : LaurentSeries L) (n₀ : ℤ) (c : A)
    (hZA : ∀ n : ℤ, ∃ a : A, Z.coeff n = algebraMap A L a)
    (hZ0 : ∀ n : ℤ, n < n₀ → Z.coeff n = 0)
    (hZu : ∃ u : A, IsUnit u ∧ Z.coeff n₀ = algebraMap A L u)
    (hYZ : Y * Z = HahnSeries.C (algebraMap A L c))
    (hc : c ∈ I) :
    ∀ n : ℤ, ∃ a ∈ I, Y.coeff n = algebraMap A L a := by
  classical
  obtain ⟨u, hu, hZn₀⟩ := hZu
  haveI : Nontrivial A := ⟨⟨0, 1, fun h => zero_ne_one (α := L)
    (by rw [← map_zero (algebraMap A L), h, map_one])⟩⟩
  have hu0 : algebraMap A L u ≠ 0 := by
    intro h
    exact hu.ne_zero (hinj (by rw [h, map_zero]))
  have hZne : Z ≠ 0 := by
    intro h
    apply hu0
    rw [← hZn₀, h, HahnSeries.coeff_zero]

  have hord : Z.order = n₀ := by
    apply le_antisymm
    · exact HahnSeries.order_le_of_coeff_ne_zero (by rw [hZn₀]; exact hu0)
    · by_contra h
      push_neg at h
      exact (HahnSeries.coeff_order_eq_zero.not.mpr) hZne (hZ0 _ h)

  choose za hza using hZA
  let PA : PowerSeries A := PowerSeries.mk fun k => za (n₀ + (k : ℤ))
  have hPA : PA.map (algebraMap A L) = Z.powerSeriesPart := by
    ext k
    rw [PowerSeries.coeff_map, LaurentSeries.powerSeriesPart_coeff, hord, PowerSeries.coeff_mk, hza]
  have hPA0 : PA.constantCoeff = u := by
    apply hinj
    rw [← hZn₀, hza n₀, ← PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_mk]
    simp
  let QA : PowerSeries A := PA.invOfUnit hu.unit
  have hPQ : PA * QA = 1 := PowerSeries.mul_invOfUnit PA hu.unit (by rw [hPA0, IsUnit.unit_spec])
  have hPQL : Z.powerSeriesPart * QA.map (algebraMap A L) = 1 := by
    rw [← hPA, ← RingHom.map_mul, hPQ, RingHom.map_one]

  set W : LaurentSeries L :=
    HahnSeries.single (-n₀) (1 : L) * HahnSeries.ofPowerSeries ℤ L (QA.map (algebraMap A L)) with hWdef
  have hZW : Z * W = 1 := by
    have hZ := LaurentSeries.single_order_mul_powerSeriesPart Z
    rw [hord] at hZ
    rw [← hZ, hWdef]
    calc HahnSeries.single n₀ (1 : L) * HahnSeries.ofPowerSeries ℤ L Z.powerSeriesPart *
          (HahnSeries.single (-n₀) (1 : L) * HahnSeries.ofPowerSeries ℤ L (QA.map (algebraMap A L)))
        = (HahnSeries.single n₀ (1 : L) * HahnSeries.single (-n₀) (1 : L)) *
          (HahnSeries.ofPowerSeries ℤ L Z.powerSeriesPart * HahnSeries.ofPowerSeries ℤ L (QA.map (algebraMap A L))) := by ring
      _ = 1 := by
        rw [HahnSeries.single_mul_single, add_neg_cancel, one_mul, ← RingHom.map_mul, hPQL, RingHom.map_one,
          mul_one, HahnSeries.single_zero_one]
  have hY : Y = HahnSeries.C (algebraMap A L c) * W := by
    calc Y = Y * (Z * W) := by rw [hZW, mul_one]
      _ = (Y * Z) * W := by ring
      _ = HahnSeries.C (algebraMap A L c) * W := by rw [hYZ]

  have hWcoef : ∀ n : ℤ, ∃ a : A, W.coeff n = algebraMap A L a := by
    intro n
    rw [hWdef, HahnSeries.coeff_single_mul, one_mul]
    rcases le_or_gt 0 (n - -n₀) with hm | hm
    · obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le hm
      rw [hk, HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_map]
      exact ⟨_, rfl⟩
    · refine ⟨0, ?_⟩
      rw [map_zero, HahnSeries.ofPowerSeries_apply, HahnSeries.embDomain_notin_range]
      intro hmem
      obtain ⟨k, hk⟩ := hmem
      change (k : ℤ) = _ at hk
      omega
  intro n
  obtain ⟨a, ha⟩ := hWcoef n
  refine ⟨c * a, I.mul_mem_right _ hc, ?_⟩
  rw [hY, HahnSeries.C_mul_eq_smul, HahnSeries.coeff_smul, ha, smul_eq_mul, map_mul]

end S_LaurentSeries_forall_coeff_mem_map_maximalIdeal_of_mul_eq_C_of_forall_coeff_mem_range_of_isUnit_coeff_order
end P2MW

-- merged from Theorems/Thm_LaurentSeries_forall_coeff_mem_map_maximalIdeal_of_mul_eq_C_of_forall_coeff_mem_range_of_isUnit_coeff_order.lean
section
set_option autoImplicit false

theorem LaurentSeries.forall_coeff_mem_map_maximalIdeal_of_mul_eq_C_of_forall_coeff_mem_range_of_isUnit_coeff_order
    (A L : Type) [CommRing A] [Field L] [Algebra A L] (hinj : Function.Injective (algebraMap A L))
    (I : Ideal A)
    (Y Z : LaurentSeries L) (n₀ : ℤ) (c : A)
    (hZA : ∀ n : ℤ, ∃ a : A, Z.coeff n = algebraMap A L a)
    (hZ0 : ∀ n : ℤ, n < n₀ → Z.coeff n = 0)
    (hZu : ∃ u : A, IsUnit u ∧ Z.coeff n₀ = algebraMap A L u)
    (hYZ : Y * Z = HahnSeries.C (algebraMap A L c))
    (hc : c ∈ I) :
    ∀ n : ℤ, ∃ a ∈ I, Y.coeff n = algebraMap A L a := by p2m_exact_reverting @_root_.P2MW.S_LaurentSeries_forall_coeff_mem_map_maximalIdeal_of_mul_eq_C_of_forall_coeff_mem_range_of_isUnit_coeff_order.solution

end
