import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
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
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RingTheory.Bialgebra.Hom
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Hom
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Profinite
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_exists_continuous_hasCompactSupport_forall_integral_comp_mul_eq_one

namespace K42Trunc

open MeasureTheory Topology
open scoped Pointwise

variable {G H : Type*} [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H]

noncomputable def fibreIntegral [MeasurableSpace H] (τ : Measure H) (ι : H →* G) (g : G → ℝ) (x : G) : ℝ :=
  ∫ h, g (ι h * x) ∂τ

omit [TopologicalSpace G] [TopologicalSpace H] in
theorem fibreIntegral_mul_left [MeasurableSpace H] [MeasurableMul H] (τ : Measure H)
    [τ.IsMulRightInvariant] (ι : H →* G) (g : G → ℝ) (h₀ : H) (x : G) :
    fibreIntegral τ ι g (ι h₀ * x) = fibreIntegral τ ι g x := by
  show ∫ h, g (ι h * (ι h₀ * x)) ∂τ = ∫ h, g (ι h * x) ∂τ
  have hfun : (fun h => g (ι h * (ι h₀ * x))) = fun h => (fun s => g (ι s * x)) (h * h₀) := by
    funext h
    simp only [map_mul, mul_assoc]
  rw [hfun]
  exact integral_mul_right_eq_self (fun s => g (ι s * x)) h₀

theorem continuous_shifted [ContinuousMul G] {ι : H →* G} (hι : Continuous ι) {g : G → ℝ}
    (hg : Continuous g) (x : G) : Continuous fun h => g (ι h * x) :=
  hg.comp (hι.mul continuous_const)

theorem hasCompactSupport_shifted [ContinuousMul G] [T2Space G] [T2Space H] {ι : H →* G} (hι : IsClosedEmbedding ι)
    {g : G → ℝ} (hgc : HasCompactSupport g) (x : G) : HasCompactSupport fun h => g (ι h * x) := by
  refine HasCompactSupport.intro
    (hι.isCompact_preimage (hgc.image (continuous_id.mul (continuous_const (y := x⁻¹))))) fun t ht => ?_
  by_contra h
  exact ht ⟨ι t * x, subset_tsupport g h, by simp⟩

theorem continuous_fibreIntegral [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [MeasurableSpace H] [BorelSpace H] (τ : Measure H) [IsFiniteMeasureOnCompacts τ]
    {ι : H →* G} (hι : IsClosedEmbedding ι) {g : G → ℝ} (hg : Continuous g) (hgc : HasCompactSupport g) :
    Continuous (fibreIntegral τ ι g) := by
  rw [continuous_iff_continuousAt]
  intro x₀
  obtain ⟨N, hN, hNx₀⟩ := exists_compact_mem_nhds x₀
  have hk : IsCompact (ι ⁻¹' (tsupport g * N⁻¹)) := hι.isCompact_preimage (hgc.mul hN.inv)
  have hcont : ContinuousOn (fun x => fibreIntegral τ ι g x) N := by
    refine continuousOn_integral_of_compact_support (f := fun x h => g (ι h * x)) hk ?_ ?_
    · exact (hg.comp ((hι.continuous.comp continuous_snd).mul continuous_fst)).continuousOn
    · intro p h hp hh
      by_contra hne
      exact hh ⟨ι h * p, subset_tsupport g hne, p⁻¹, Set.inv_mem_inv.mpr hp, by simp⟩
  exact hcont.continuousAt hNx₀

theorem fibreIntegral_pos [ContinuousMul G] [T2Space G] [T2Space H] [MeasurableSpace H] [BorelSpace H]
    (τ : Measure H) [τ.IsOpenPosMeasure] [IsFiniteMeasureOnCompacts τ] {ι : H →* G} (hι : IsClosedEmbedding ι)
    {g : G → ℝ} (hg : Continuous g) (hgc : HasCompactSupport g) (hg0 : ∀ y, 0 ≤ g y) {x : G}
    (hx : ∃ h : H, 0 < g (ι h * x)) : 0 < fibreIntegral τ ι g x := by
  obtain ⟨t, ht⟩ := hx
  refine (integral_pos_iff_support_of_nonneg (fun s => hg0 (ι s * x))
    ((continuous_shifted hι.continuous hg x).integrable_of_hasCompactSupport
      (hasCompactSupport_shifted hι hgc x))).mpr ?_
  exact (continuous_shifted hι.continuous hg x).isOpen_support.measure_pos τ ⟨t, ht.ne'⟩

end K42Trunc

set_option autoImplicit false

open MeasureTheory

theorem solution
    {G H : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [LocallyCompactSpace H] [T2Space H]
    [SecondCountableTopology H] [MeasurableSpace H] [BorelSpace H]
    (τ : Measure H) [τ.IsHaarMeasure] [τ.IsMulRightInvariant]
    (ι : H →* G) (hι : Topology.IsClosedEmbedding ι)
    (K : Set G) (hK : IsCompact K) :
    ∃ w : G → ℝ, Continuous w ∧ HasCompactSupport w ∧ (∀ g, 0 ≤ w g) ∧
      ∀ (h : H) (k : G), k ∈ K → ∫ h', w (ι h' * (ι h * k)) ∂τ = 1 := by
  classical
  obtain ⟨b, hbK, -, hbc, hb01⟩ := exists_continuous_one_zero_of_isCompact hK isClosed_empty (Set.disjoint_empty K)
  have hb0 : ∀ y, 0 ≤ b y := fun y => (hb01 y).1
  set β : G → ℝ := K42Trunc.fibreIntegral τ ι b with hβ
  have hβc : Continuous β := K42Trunc.continuous_fibreIntegral τ hι b.continuous hbc
  have hβinv : ∀ (h : H) (x : G), β (ι h * x) = β x := fun h x => K42Trunc.fibreIntegral_mul_left τ ι b h x
  have hβpos : ∀ k ∈ K, 0 < β k := fun k hk =>
    K42Trunc.fibreIntegral_pos τ hι b.continuous hbc hb0 ⟨1, by rw [map_one, one_mul, hbK hk]; exact one_pos⟩

  obtain ⟨m, hm, hmK⟩ : ∃ m : ℝ, 0 < m ∧ ∀ k ∈ K, m ≤ β k := by
    rcases K.eq_empty_or_nonempty with hKe | hKne
    · exact ⟨1, one_pos, fun k hk => by simp [hKe] at hk⟩
    · obtain ⟨k₀, hk₀, hmin⟩ := hK.exists_isMinOn hKne hβc.continuousOn
      exact ⟨β k₀, hβpos k₀ hk₀, fun k hk => hmin hk⟩
  have hden : ∀ x, max (β x) m ≠ 0 := fun x => (lt_max_of_lt_right hm).ne'
  refine ⟨fun x => b x * (max (β x) m)⁻¹, ?_, ?_, ?_, ?_⟩
  · exact b.continuous.mul ((hβc.max continuous_const).inv₀ hden)
  · exact hbc.mul_right
  · intro g
    exact mul_nonneg (hb0 g) (inv_nonneg.mpr (le_max_of_le_right hm.le))
  · intro h k hk
    have hx : m ≤ β (ι h * k) := by rw [hβinv]; exact hmK k hk
    have hmax : ∀ h' : H, max (β (ι h' * (ι h * k))) m = β (ι h * k) := fun h' => by
      rw [hβinv, max_eq_left hx]
    simp_rw [hmax]
    rw [integral_mul_const]
    show β (ι h * k) * (β (ι h * k))⁻¹ = 1
    exact mul_inv_cancel₀ (lt_of_lt_of_le hm hx).ne'

end S_MeasureTheory_exists_continuous_hasCompactSupport_forall_integral_comp_mul_eq_one
end P2MW

-- merged from Theorems/Thm_MeasureTheory_exists_continuous_hasCompactSupport_forall_integral_comp_mul_eq_one.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.exists_continuous_hasCompactSupport_forall_integral_comp_mul_eq_one
    {G H : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [LocallyCompactSpace H] [T2Space H]
    [SecondCountableTopology H] [MeasurableSpace H] [BorelSpace H]
    (τ : Measure H) [τ.IsHaarMeasure] [τ.IsMulRightInvariant]
    (ι : H →* G) (hι : Topology.IsClosedEmbedding ι)
    (K : Set G) (hK : IsCompact K) :
    ∃ w : G → ℝ, Continuous w ∧ HasCompactSupport w ∧ (∀ g, 0 ≤ w g) ∧
      ∀ (h : H) (k : G), k ∈ K → ∫ h', w (ι h' * (ι h * k)) ∂τ = 1 := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_exists_continuous_hasCompactSupport_forall_integral_comp_mul_eq_one.solution

end
