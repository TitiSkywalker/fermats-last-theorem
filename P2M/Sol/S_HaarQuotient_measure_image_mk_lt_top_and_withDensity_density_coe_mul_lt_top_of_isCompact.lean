import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Completion
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Profinite
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Theorems.Thm_HaarQuotient_lintegral_eq_lintegral_lintegral_mul_out
namespace P2MW.S_HaarQuotient_measure_image_mk_lt_top_and_withDensity_density_coe_mul_lt_top_of_isCompact

set_option autoImplicit false

open MeasureTheory
open scoped ENNReal Pointwise

theorem solution
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
    (μ : Measure G) [μ.IsHaarMeasure]
    (H : Subgroup G) (hH : IsClosed (H : Set G))
    (μH : Measure H) [μH.IsHaarMeasure] [μH.IsMulRightInvariant]
    (K : Set G) (hK : IsCompact K) :
    HaarQuotient.measure μ H μH ((Quotient.mk'' : G → MulAction.orbitRel.Quotient H G) '' K) < ⊤ ∧
    (μ.withDensity (HaarQuotient.density H μH)) ((H : Set G) * K) < ⊤ := by
  classical
  set π : G → MulAction.orbitRel.Quotient H G := Quotient.mk'' with hπ
  set μd := μ.withDensity (HaarQuotient.density H μH) with hμd

  have hsat : π ⁻¹' (π '' K) = (H : Set G) * K := by
    ext g
    simp only [Set.mem_preimage, Set.mem_image, Set.mem_mul]
    constructor
    · rintro ⟨k, hk, hkg⟩
      have hrel : MulAction.orbitRel H G g k := Quotient.eq''.mp hkg.symm
      rw [MulAction.orbitRel_apply, MulAction.mem_orbit_iff] at hrel
      obtain ⟨h, rfl⟩ := hrel
      exact ⟨h, h.2, k, hk, rfl⟩
    · rintro ⟨h, hh, k, hk, rfl⟩
      refine ⟨k, hk, ?_⟩
      apply Quotient.sound
      change k ∈ MulAction.orbit H (h * k)
      rw [MulAction.mem_orbit_iff]
      exact ⟨⟨h, hh⟩⁻¹, by simp [Subgroup.smul_def]⟩
  have hHK : IsClosed ((H : Set G) * K) := hH.mul_right_of_isCompact hK
  have hmeasHK : MeasurableSet ((H : Set G) * K) := hHK.measurableSet
  have hmeasS : MeasurableSet (π '' K) := by
    rw [measurableSet_quotient]
    show MeasurableSet (π ⁻¹' (π '' K))
    rw [hsat]; exact hmeasHK
  have hπm : Measurable π := measurable_quotient_mk''
  have hνS : HaarQuotient.measure μ H μH (π '' K) = μd ((H : Set G) * K) := by
    show (Measure.map π μd) (π '' K) = _
    rw [Measure.map_apply hπm hmeasS, hsat]

  obtain ⟨V, hVc, hV1⟩ := exists_compact_mem_nhds (1 : G)
  obtain ⟨u, hu1, -, huc, hu01⟩ := exists_continuous_one_zero_of_isCompact (hVc.mul hK) isClosed_empty
    (Set.disjoint_empty _)
  set F : G → ℝ≥0∞ := fun g => ENNReal.ofReal (u g) with hF
  have hFm : Measurable F := ENNReal.measurable_ofReal.comp u.continuous.measurable
  have hFint : ∫⁻ g, F g ∂μ < ⊤ := by
    have hle : ∀ g, F g ≤ (tsupport u).indicator (fun _ => (1 : ℝ≥0∞)) g := by
      intro g
      by_cases hg : g ∈ tsupport u
      · rw [Set.indicator_of_mem hg]
        exact ENNReal.ofReal_le_one.mpr (hu01 g).2
      · rw [Set.indicator_of_notMem hg]
        simp [hF, image_eq_zero_of_notMem_tsupport hg]
    refine lt_of_le_of_lt (lintegral_mono hle) ?_
    rw [lintegral_indicator_const (isClosed_tsupport _).measurableSet, one_mul]
    exact huc.isCompact.measure_lt_top

  have hopen : IsOpen ((Subtype.val : H → G) ⁻¹' interior V) := isOpen_interior.preimage continuous_subtype_val
  have hVmeas : MeasurableSet ((Subtype.val : H → G) ⁻¹' interior V) := hopen.measurableSet
  set c : ℝ≥0∞ := μH ((Subtype.val : H → G) ⁻¹' interior V) with hc
  have hcpos : c ≠ 0 := by
    have hne : ((Subtype.val : H → G) ⁻¹' interior V).Nonempty := ⟨1, mem_interior_iff_mem_nhds.mpr hV1⟩
    exact (hopen.measure_pos μH hne).ne'

  have hfib : ∀ g ∈ (H : Set G) * K, c ≤ ∫⁻ x : H, F ((x : G) * g) ∂μH := by
    intro g hg
    obtain ⟨h, hh, k, hk, rfl⟩ := Set.mem_mul.mp hg
    have heq : ∫⁻ x : H, F ((x : G) * (h * k)) ∂μH = ∫⁻ x : H, F ((x : G) * k) ∂μH := by
      have := lintegral_mul_right_eq_self (μ := μH) (fun x : ↥H => F ((x : G) * k)) (⟨h, hh⟩ : ↥H)
      simpa only [Subgroup.coe_mul, mul_assoc] using this
    rw [heq, hc, ← one_mul (μH _), ← lintegral_indicator_const hVmeas]
    refine lintegral_mono fun x => ?_
    by_cases hx : x ∈ (Subtype.val : H → G) ⁻¹' interior V
    · rw [Set.indicator_of_mem hx]
      have hx' : (x : G) ∈ V := interior_subset hx
      have h1 : u ((x : G) * k) = 1 := hu1 (Set.mul_mem_mul hx' hk)
      simp only [hF, h1, ENNReal.ofReal_one, le_refl]
    · rw [Set.indicator_of_notMem hx]
      exact bot_le

  have hkey : c * HaarQuotient.measure μ H μH (π '' K) ≤ ∫⁻ g, F g ∂μ := by
    rw [HaarQuotient.lintegral_eq_lintegral_lintegral_mul_out μ H hH μH F hFm,
      ← lintegral_indicator_const hmeasS]
    refine lintegral_mono fun q => ?_
    by_cases hq : q ∈ π '' K
    · rw [Set.indicator_of_mem hq]
      refine hfib _ ?_
      rw [← hsat, Set.mem_preimage]
      simpa [hπ] using hq
    · rw [Set.indicator_of_notMem hq]
      exact bot_le
  have h1 : HaarQuotient.measure μ H μH (π '' K) < ⊤ := by
    have hlt : c * HaarQuotient.measure μ H μH (π '' K) < ⊤ := lt_of_le_of_lt hkey hFint
    rcases ENNReal.mul_lt_top_iff.mp hlt with h | h | h
    · exact h.2
    · exact absurd h hcpos
    · rw [h]; exact ENNReal.zero_lt_top
  exact ⟨h1, hνS ▸ h1⟩
