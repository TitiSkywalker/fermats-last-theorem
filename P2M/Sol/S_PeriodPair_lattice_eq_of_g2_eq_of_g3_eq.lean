import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Elliptic.Weierstrass
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.ZLattice.Summable
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Analytic.Binomial
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.InfiniteSum.UniformOn
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.MetricSpace.ProperSpace.Lemmas
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PeriodPair_lattice_eq_of_g2_eq_of_g3_eq

set_option autoImplicit false

noncomputable section

open Complex Filter Topology
p2m_open_scoped "PeriodPair P2MW.S_PeriodPair_lattice_eq_of_g2_eq_of_g3_eq.PeriodPair"

namespace PeriodPair
p2m_export "PeriodPair" "analyticAt_weierstrassPExcept isClosed_lattice derivWeierstrassPExcept_sub lattice weierstrassPExcept order_weierstrassP analyticAt_derivWeierstrassPExcept g₃ weierstrassPExcept_add derivWeierstrassP_sq eqOn_deriv_weierstrassPExcept_derivWeierstrassPExcept derivWeierstrassPExcept compl_lattice_diff_singleton_mem_nhds g₂ analyticOnNhd_weierstrassP"
namespace LatticeFromInvariants
p2m_open "PeriodPair"

lemma weierstrassP_eq_except (L : PeriodPair) (z : ℂ) :
    ℘[L] z = (L.weierstrassPExcept 0) z + 1 / z ^ 2 := by
  have h := L.weierstrassPExcept_add ⟨0, zero_mem _⟩ z
  simp only [sub_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, div_zero] at h
  exact h.symm

lemma derivWeierstrassP_eq_except (L : PeriodPair) (z : ℂ) :
    ℘'[L] z = (L.derivWeierstrassPExcept 0) z - 2 / z ^ 3 := by
  have h := L.derivWeierstrassPExcept_sub ⟨0, zero_mem _⟩ z
  simp only [sub_zero] at h
  exact h.symm

lemma ode_except (L : PeriodPair) {z : ℂ} (hz : z ∉ L.lattice) :
    (z ^ 3 * (L.derivWeierstrassPExcept 0) z - 2) ^ 2 -
      (4 * (z ^ 2 * (L.weierstrassPExcept 0) z + 1) ^ 3
        - L.g₂ * z ^ 4 * (z ^ 2 * (L.weierstrassPExcept 0) z + 1)
        - L.g₃ * z ^ 6) = 0 := by
  have hz0 : z ≠ 0 := fun h => hz (h ▸ zero_mem _)
  have hODE := L.derivWeierstrassP_sq z hz
  rw [weierstrassP_eq_except L z, derivWeierstrassP_eq_except L z] at hODE
  have key : (z ^ 3 * (L.derivWeierstrassPExcept 0) z - 2) ^ 2 -
      (4 * (z ^ 2 * (L.weierstrassPExcept 0) z + 1) ^ 3
        - L.g₂ * z ^ 4 * (z ^ 2 * (L.weierstrassPExcept 0) z + 1)
        - L.g₃ * z ^ 6) =
      z ^ 6 * (((L.derivWeierstrassPExcept 0) z - 2 / z ^ 3) ^ 2 -
        (4 * ((L.weierstrassPExcept 0) z + 1 / z ^ 2) ^ 3
          - L.g₂ * ((L.weierstrassPExcept 0) z + 1 / z ^ 2) - L.g₃)) := by
    field_simp
  rw [key, hODE, sub_self, mul_zero]

lemma eventuallyEq_zero (L L' : PeriodPair) (h₂ : L.g₂ = L'.g₂) (h₃ : L.g₃ = L'.g₃) :
    ∀ᶠ z in 𝓝[≠] (0 : ℂ), ℘[L] z = ℘[L'] z := by
  have hP₁ : AnalyticAt ℂ (L.weierstrassPExcept 0) 0 := L.analyticAt_weierstrassPExcept 0
  have hP₂ : AnalyticAt ℂ (L'.weierstrassPExcept 0) 0 := L'.analyticAt_weierstrassPExcept 0
  have hQ₁ : AnalyticAt ℂ (L.derivWeierstrassPExcept 0) 0 :=
    L.analyticAt_derivWeierstrassPExcept 0
  have hQ₂ : AnalyticAt ℂ (L'.derivWeierstrassPExcept 0) 0 :=
    L'.analyticAt_derivWeierstrassPExcept 0
  have hdP₁ : ∀ᶠ z in 𝓝 (0 : ℂ),
      deriv (L.weierstrassPExcept 0) z = (L.derivWeierstrassPExcept 0) z :=
    Filter.eventually_of_mem (L.compl_lattice_diff_singleton_mem_nhds 0)
      (L.eqOn_deriv_weierstrassPExcept_derivWeierstrassPExcept 0)
  have hdP₂ : ∀ᶠ z in 𝓝 (0 : ℂ),
      deriv (L'.weierstrassPExcept 0) z = (L'.derivWeierstrassPExcept 0) z :=
    Filter.eventually_of_mem (L'.compl_lattice_diff_singleton_mem_nhds 0)
      (L'.eqOn_deriv_weierstrassPExcept_derivWeierstrassPExcept 0)

  suffices hD0 : ∀ᶠ z in 𝓝 (0 : ℂ),
      ((L.weierstrassPExcept 0) - (L'.weierstrassPExcept 0)) z = 0 by
    refine mem_nhdsWithin_of_mem_nhds ?_
    filter_upwards [hD0] with z hz
    rw [Pi.sub_apply, sub_eq_zero] at hz
    show ℘[L] z = ℘[L'] z
    rw [weierstrassP_eq_except L, weierstrassP_eq_except L', hz]
  by_contra hD0
  obtain ⟨m, E, hE, hE0, hDE⟩ :=
    (hP₁.sub hP₂).exists_eventuallyEq_pow_smul_nonzero_iff.mpr hD0
  have hDE' : ∀ᶠ z in 𝓝 (0 : ℂ),
      ((L.weierstrassPExcept 0) - (L'.weierstrassPExcept 0)) z = z ^ m * E z := by
    filter_upwards [hDE] with z hz
    rw [hz, sub_zero, smul_eq_mul]

  have hderiv : ∀ᶠ z in 𝓝 (0 : ℂ),
      (L.derivWeierstrassPExcept 0) z - (L'.derivWeierstrassPExcept 0) z =
        (m : ℂ) * z ^ (m - 1) * E z + z ^ m * deriv E z := by
    have h1 : deriv ((L.weierstrassPExcept 0) - (L'.weierstrassPExcept 0)) =ᶠ[𝓝 0]
        deriv (fun z => z ^ m * E z) :=
      Filter.EventuallyEq.deriv hDE'
    filter_upwards [h1, hP₁.eventually_analyticAt, hP₂.eventually_analyticAt,
      hE.eventually_analyticAt, hdP₁, hdP₂] with z hz h1z h2z hEz hd1 hd2
    have lhs : deriv ((L.weierstrassPExcept 0) - (L'.weierstrassPExcept 0)) z =
        deriv (L.weierstrassPExcept 0) z - deriv (L'.weierstrassPExcept 0) z :=
      deriv_sub h1z.differentiableAt h2z.differentiableAt
    have rhs : deriv (fun z => z ^ m * E z) z =
        (m : ℂ) * z ^ (m - 1) * E z + z ^ m * deriv E z :=
      ((hasDerivAt_pow m z).mul hEz.differentiableAt.hasDerivAt).deriv
    rw [← hd1, ← hd2, ← lhs, hz, rhs]

  have key : ∀ᶠ z in 𝓝[≠] (0 : ℂ),
      ((m : ℂ) * E z + z * deriv E z) *
          ((z ^ 3 * (L.derivWeierstrassPExcept 0) z - 2) +
            (z ^ 3 * (L'.derivWeierstrassPExcept 0) z - 2)) =
        E z * (4 * ((z ^ 2 * (L.weierstrassPExcept 0) z + 1) ^ 2 +
          (z ^ 2 * (L.weierstrassPExcept 0) z + 1) *
            (z ^ 2 * (L'.weierstrassPExcept 0) z + 1) +
            (z ^ 2 * (L'.weierstrassPExcept 0) z + 1) ^ 2) - L.g₂ * z ^ 4) := by
    filter_upwards [mem_nhdsWithin_of_mem_nhds (L.compl_lattice_diff_singleton_mem_nhds 0),
      mem_nhdsWithin_of_mem_nhds (L'.compl_lattice_diff_singleton_mem_nhds 0),
      mem_nhdsWithin_of_mem_nhds hDE', mem_nhdsWithin_of_mem_nhds hderiv,
      self_mem_nhdsWithin] with z hz1 hz2 hz3 hz4 hz0
    have hz0' : z ≠ 0 := hz0
    simp only [Set.mem_compl_iff, Set.mem_diff, SetLike.mem_coe, Set.mem_singleton_iff,
      not_and, not_not] at hz1 hz2
    have hzL : z ∉ L.lattice := fun h => hz0' (hz1 h)
    have hzL' : z ∉ L'.lattice := fun h => hz0' (hz2 h)
    have H1 := ode_except L hzL
    have H2 := ode_except L' hzL'
    rw [← h₂, ← h₃] at H2
    have H3 : (L.weierstrassPExcept 0) z - (L'.weierstrassPExcept 0) z = z ^ m * E z :=
      hz3
    have H4 : z * ((L.derivWeierstrassPExcept 0) z - (L'.derivWeierstrassPExcept 0) z) =
        (m : ℂ) * z ^ m * E z + z ^ (m + 1) * deriv E z := by
      rw [hz4]
      rcases m.eq_zero_or_pos with hm | hm
      · subst hm; simp
      · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hm
        simp only [Nat.add_sub_cancel_left, Nat.cast_add, Nat.cast_one]
        ring
    apply mul_left_cancel₀ (pow_ne_zero (m + 2) hz0')
    linear_combination H1 - H2
      - z ^ 2 * ((z ^ 3 * (L.derivWeierstrassPExcept 0) z - 2) +
          (z ^ 3 * (L'.derivWeierstrassPExcept 0) z - 2)) * H4
      + z ^ 2 * (4 * ((z ^ 2 * (L.weierstrassPExcept 0) z + 1) ^ 2 +
          (z ^ 2 * (L.weierstrassPExcept 0) z + 1) *
            (z ^ 2 * (L'.weierstrassPExcept 0) z + 1) +
            (z ^ 2 * (L'.weierstrassPExcept 0) z + 1) ^ 2) - L.g₂ * z ^ 4) * H3

  have hEc : ContinuousAt E 0 := hE.continuousAt
  have hE'c : ContinuousAt (deriv E) 0 := hE.deriv.continuousAt
  have hP₁c := hP₁.continuousAt
  have hP₂c := hP₂.continuousAt
  have hQ₁c := hQ₁.continuousAt
  have hQ₂c := hQ₂.continuousAt
  have hcont1 : ContinuousAt (fun z : ℂ => ((m : ℂ) * E z + z * deriv E z) *
      ((z ^ 3 * (L.derivWeierstrassPExcept 0) z - 2) +
        (z ^ 3 * (L'.derivWeierstrassPExcept 0) z - 2))) 0 := by
    fun_prop
  have hcont2 : ContinuousAt (fun z : ℂ => E z *
      (4 * ((z ^ 2 * (L.weierstrassPExcept 0) z + 1) ^ 2 +
      (z ^ 2 * (L.weierstrassPExcept 0) z + 1) * (z ^ 2 * (L'.weierstrassPExcept 0) z + 1) +
        (z ^ 2 * (L'.weierstrassPExcept 0) z + 1) ^ 2) - L.g₂ * z ^ 4)) 0 := by
    fun_prop
  have hlim := tendsto_nhds_unique_of_eventuallyEq hcont1.continuousWithinAt.tendsto
    hcont2.continuousWithinAt.tendsto key
  have hlim' : ((m : ℂ) * E 0 + 0 * deriv E 0) *
      (((0 : ℂ) ^ 3 * (L.derivWeierstrassPExcept 0) 0 - 2) +
        ((0 : ℂ) ^ 3 * (L'.derivWeierstrassPExcept 0) 0 - 2)) =
      E 0 * (4 * (((0 : ℂ) ^ 2 * (L.weierstrassPExcept 0) 0 + 1) ^ 2 +
        ((0 : ℂ) ^ 2 * (L.weierstrassPExcept 0) 0 + 1) *
          ((0 : ℂ) ^ 2 * (L'.weierstrassPExcept 0) 0 + 1) +
          ((0 : ℂ) ^ 2 * (L'.weierstrassPExcept 0) 0 + 1) ^ 2) - L.g₂ * (0 : ℂ) ^ 4) := hlim
  have hm : (4 * (m : ℂ) + 12) ≠ 0 := by
    have : (4 * (m : ℂ) + 12) = ((4 * m + 12 : ℕ) : ℂ) := by push_cast; ring
    rw [this, Nat.cast_ne_zero]; omega
  apply hE0
  have h : E 0 * (4 * (m : ℂ) + 12) = 0 := by linear_combination -hlim'
  exact (mul_eq_zero.mp h).resolve_right hm

lemma lattice_le_of_eqOn (L L' : PeriodPair)
    (heq : Set.EqOn ℘[L] ℘[L'] ((L.lattice : Set ℂ) ∪ L'.lattice)ᶜ) :
    L.lattice ≤ L'.lattice := by
  intro x hx
  by_contra hx'
  have hU : ((L.lattice : Set ℂ) ∪ L'.lattice)ᶜ ∈ 𝓝[≠] x := by
    have h1 : ((L.lattice : Set ℂ) \ {x})ᶜ ∈ 𝓝[≠] x :=
      mem_nhdsWithin_of_mem_nhds (L.compl_lattice_diff_singleton_mem_nhds x)
    have h2 : (L'.lattice : Set ℂ)ᶜ ∈ 𝓝[≠] x :=
      mem_nhdsWithin_of_mem_nhds (L'.isClosed_lattice.isOpen_compl.mem_nhds hx')
    filter_upwards [h1, h2, self_mem_nhdsWithin] with z hz1 hz2 hz3
    simp only [Set.mem_compl_iff, Set.mem_diff, Set.mem_singleton_iff, SetLike.mem_coe,
      Set.mem_union, not_or] at hz1 hz2 hz3 ⊢
    exact ⟨fun h => hz1 ⟨h, hz3⟩, hz2⟩
  have hfeq : ℘[L] =ᶠ[𝓝[≠] x] ℘[L'] := Filter.eventually_of_mem hU heq
  have h₁ := L.order_weierstrassP x hx
  have h₂ := (L'.analyticOnNhd_weierstrassP x hx').meromorphicOrderAt_nonneg
  rw [← meromorphicOrderAt_congr hfeq, h₁] at h₂
  exact absurd h₂ (by decide)

lemma isPreconnected_compl_union (L L' : PeriodPair) :
    IsPreconnected ((L.lattice : Set ℂ) ∪ L'.lattice)ᶜ := by
  refine (Set.Countable.isConnected_compl_of_one_lt_rank (by simp) ?_).isPreconnected
  refine Set.Countable.union ?_ ?_
  · exact Set.countable_coe_iff.mp (countable_of_Lindelof_of_discrete (X := L.lattice))
  · exact Set.countable_coe_iff.mp (countable_of_Lindelof_of_discrete (X := L'.lattice))

lemma eqOn_of_eventuallyEq_zero (L L' : PeriodPair)
    (h0 : ∀ᶠ z in 𝓝[≠] (0 : ℂ), ℘[L] z = ℘[L'] z) :
    Set.EqOn ℘[L] ℘[L'] ((L.lattice : Set ℂ) ∪ L'.lattice)ᶜ := by
  set U : Set ℂ := ((L.lattice : Set ℂ) ∪ L'.lattice)ᶜ with hU
  have hUmem : ∀ᶠ z in 𝓝[≠] (0 : ℂ), z ∈ U := by
    have h1 : ((L.lattice : Set ℂ) \ {0})ᶜ ∈ 𝓝[≠] (0 : ℂ) :=
      mem_nhdsWithin_of_mem_nhds (L.compl_lattice_diff_singleton_mem_nhds 0)
    have h2 : ((L'.lattice : Set ℂ) \ {0})ᶜ ∈ 𝓝[≠] (0 : ℂ) :=
      mem_nhdsWithin_of_mem_nhds (L'.compl_lattice_diff_singleton_mem_nhds 0)
    filter_upwards [h1, h2, self_mem_nhdsWithin] with z hz1 hz2 hz3
    simp only [Set.mem_compl_iff, Set.mem_diff, Set.mem_singleton_iff, SetLike.mem_coe,
      Set.mem_union, not_or, hU] at hz1 hz2 hz3 ⊢
    exact ⟨fun h => hz1 ⟨h, hz3⟩, fun h => hz2 ⟨h, hz3⟩⟩

  have hboth : ∀ᶠ z in 𝓝[≠] (0 : ℂ),
      ∀ᶠ w in 𝓝 z, w ∈ U ∧ ℘[L] w = ℘[L'] w := by
    have h := (hUmem.and h0)
    rw [eventually_nhdsWithin_iff] at h ⊢
    filter_upwards [h.eventually_nhds] with z hz hz0
    have hne : ∀ᶠ w in 𝓝 z, w ≠ (0 : ℂ) := isOpen_ne.mem_nhds hz0
    filter_upwards [hz, hne] with w hw hwne
    exact hw hwne
  obtain ⟨z₀, hz₀⟩ := hboth.exists
  have hz₀U : z₀ ∈ U := (hz₀.self_of_nhds).1
  have hfg : ℘[L] =ᶠ[𝓝 z₀] ℘[L'] := hz₀.mono fun w hw => hw.2
  have hf : AnalyticOnNhd ℂ ℘[L] U :=
    L.analyticOnNhd_weierstrassP.mono (Set.compl_subset_compl.2 Set.subset_union_left)
  have hg : AnalyticOnNhd ℂ ℘[L'] U :=
    L'.analyticOnNhd_weierstrassP.mono (Set.compl_subset_compl.2 Set.subset_union_right)
  exact hf.eqOn_of_preconnected_of_eventuallyEq hg (isPreconnected_compl_union L L') hz₀U hfg

end PeriodPair.LatticeFromInvariants

end

open PeriodPair.LatticeFromInvariants in

theorem solution (L L' : PeriodPair)
    (h₂ : L.g₂ = L'.g₂) (h₃ : L.g₃ = L'.g₃) : L.lattice = L'.lattice := by
  have heq := eqOn_of_eventuallyEq_zero L L' (eventuallyEq_zero L L' h₂ h₃)
  refine le_antisymm (lattice_le_of_eqOn L L' heq) (lattice_le_of_eqOn L' L ?_)
  rw [Set.union_comm]
  exact heq.symm

end S_PeriodPair_lattice_eq_of_g2_eq_of_g3_eq
end P2MW

-- merged from Theorems/Thm_PeriodPair_lattice_eq_of_g2_eq_of_g3_eq.lean
section
theorem PeriodPair.lattice_eq_of_g2_eq_of_g3_eq (L L' : PeriodPair)
    (h₂ : L.g₂ = L'.g₂) (h₃ : L.g₃ = L'.g₃) : L.lattice = L'.lattice := by p2m_exact_reverting @_root_.P2MW.S_PeriodPair_lattice_eq_of_g2_eq_of_g3_eq.solution

end
