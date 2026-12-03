import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FourierTransformDeriv
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Sifted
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
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Compactness.DeltaGeneratedSpace
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Analysis.Fourier.FourierTransform
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Convenient.GeneratedBy
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LocalParametrix_continuous_fourier_and_contDiffOn_compl_zero_of_norm_iteratedFDeriv_le

set_option autoImplicit false
set_option linter.unusedSectionVars false

noncomputable section

open MeasureTheory FourierTransform Real Complex
open scoped InnerProductSpace

namespace R4SymFourier

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
  [MeasurableSpace V] [BorelSpace V]

variable {r : V → ℂ} (hr : ContDiff ℝ (⊤ : ℕ∞) r) {s : ℝ} (hs : (Module.finrank ℝ V : ℝ) < s)
  (hb : ∀ n : ℕ, ∃ C : ℝ, ∀ ξ : V, ‖iteratedFDeriv ℝ n r ξ‖ ≤ C * (1 + ‖ξ‖) ^ (-(s + n)))

include hb in

theorem bound_nonneg (n : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ ξ : V, ‖iteratedFDeriv ℝ n r ξ‖ ≤ C * (1 + ‖ξ‖) ^ (-(s + n)) := by
  obtain ⟨C, hC⟩ := hb n
  refine ⟨C, ?_, hC⟩
  have h := hC 0
  rw [norm_zero, add_zero, Real.one_rpow, mul_one] at h
  exact (norm_nonneg _).trans h

def dirD (r : V → ℂ) (n : ℕ) (a : V) : V → ℂ := fun ξ => iteratedFDeriv ℝ n r ξ (fun _ => a)

theorem norm_dirD_le (n : ℕ) (a : V) (ξ : V) :
    ‖dirD r n a ξ‖ ≤ ‖iteratedFDeriv ℝ n r ξ‖ * ‖a‖ ^ n := by
  unfold dirD
  have := (iteratedFDeriv ℝ n r ξ).le_opNorm (fun _ => a)
  simpa [Finset.prod_const] using this

include hr in
theorem continuous_dirD (n : ℕ) (a : V) : Continuous (dirD r n a) := by
  unfold dirD
  have hc : Continuous (iteratedFDeriv ℝ n r) :=
    hr.continuous_iteratedFDeriv (by exact_mod_cast le_top)
  exact (continuous_eval_const (fun _ : Fin n => a)).comp hc

include hs hb in

theorem integrable_pow_mul_dirD (n i : ℕ) (hi : i ≤ n) (a : V) (hrm : AEStronglyMeasurable (dirD r n a)) :
    Integrable (fun ξ => ‖ξ‖ ^ i * ‖dirD r n a ξ‖) := by
  obtain ⟨C, hC0, hC⟩ := bound_nonneg hb n
  have hexp : (Module.finrank ℝ V : ℝ) < s + n - i := by
    have : (i : ℝ) ≤ n := by exact_mod_cast hi
    linarith
  have hint := (integrable_one_add_norm (E := V) (μ := volume) hexp).const_mul (C * ‖a‖ ^ n)
  refine hint.mono' (by exact (continuous_norm.pow i).aestronglyMeasurable.mul hrm.norm)
    (Filter.Eventually.of_forall fun ξ => ?_)
  rw [Real.norm_of_nonneg (by positivity)]
  have h1 : ‖dirD r n a ξ‖ ≤ C * (1 + ‖ξ‖) ^ (-(s + n)) * ‖a‖ ^ n :=
    (norm_dirD_le n a ξ).trans (mul_le_mul_of_nonneg_right (hC ξ) (by positivity))
  have hpos : 0 < 1 + ‖ξ‖ := by positivity
  have h2 : ‖ξ‖ ^ i ≤ (1 + ‖ξ‖) ^ (i : ℝ) := by
    rw [Real.rpow_natCast]
    exact pow_le_pow_left₀ (norm_nonneg _) (by linarith [norm_nonneg ξ]) i
  calc ‖ξ‖ ^ i * ‖dirD r n a ξ‖
      ≤ (1 + ‖ξ‖) ^ (i : ℝ) * (C * (1 + ‖ξ‖) ^ (-(s + n)) * ‖a‖ ^ n) :=
        mul_le_mul h2 h1 (norm_nonneg _) (by positivity)
    _ = C * ‖a‖ ^ n * ((1 + ‖ξ‖) ^ (i : ℝ) * (1 + ‖ξ‖) ^ (-(s + n))) := by ring
    _ = C * ‖a‖ ^ n * (1 + ‖ξ‖) ^ (-(s + n - i)) := by
        rw [← Real.rpow_add hpos]
        congr 2
        ring

include hr hs hb in
theorem integrable_dirD (n : ℕ) (a : V) : Integrable (dirD r n a) := by
  have h := integrable_pow_mul_dirD hs hb n 0 (Nat.zero_le n) a (continuous_dirD hr n a).aestronglyMeasurable
  simp only [pow_zero, one_mul] at h
  exact (integrable_norm_iff (continuous_dirD hr n a).aestronglyMeasurable).mp h

include hr hs hb in
theorem integrable_r : Integrable r := by
  have h := integrable_dirD hr hs hb 0 0
  have : dirD r 0 (0 : V) = r := by
    funext ξ; simp [dirD]
  rwa [this] at h

include hr hs hb in
theorem integrable_iteratedFDeriv (n : ℕ) : Integrable (iteratedFDeriv ℝ n r) := by
  obtain ⟨C, hC0, hC⟩ := bound_nonneg hb n
  have hexp : (Module.finrank ℝ V : ℝ) < s + n := by
    have : (0 : ℝ) ≤ n := by positivity
    linarith
  have hint := (integrable_one_add_norm (E := V) (μ := volume) hexp).const_mul C
  refine hint.mono' (hr.continuous_iteratedFDeriv (by exact_mod_cast le_top)).aestronglyMeasurable
    (Filter.Eventually.of_forall fun ξ => ?_)
  exact hC ξ

include hr hs hb in

theorem fourier_dirD (n : ℕ) (a x : V) :
    𝓕 (dirD r n a) x = (2 * π * Complex.I * ((⟪x, a⟫_ℝ : ℝ) : ℂ)) ^ n * 𝓕 r x := by
  have hF := Real.fourier_iteratedFDeriv (N := (⊤ : ℕ∞)) (f := r) hr
    (fun k _ => integrable_iteratedFDeriv hr hs hb k) (n := n) (by exact_mod_cast le_top)
  have h1 : 𝓕 (dirD r n a) x = 𝓕 (iteratedFDeriv ℝ n r) x (fun _ => a) := by
    unfold dirD
    rw [fourier_continuousMultilinearMap_apply (integrable_iteratedFDeriv hr hs hb n)]
  rw [h1, hF]
  simp only [VectorFourier.fourierPowSMulRight_apply, Finset.prod_const, Finset.card_univ,
    Fintype.card_fin, smul_eq_mul]
  change (-(2 * ↑π * Complex.I)) ^ n * ((-⟪x, a⟫_ℝ) ^ n • 𝓕 r x) = _
  rw [Complex.real_smul]
  push_cast
  rw [← mul_assoc, ← mul_pow]
  congr 1
  ring

include hr hs hb in
theorem contDiff_fourier_dirD (n : ℕ) (a : V) : ContDiff ℝ (n : ℕ∞) (𝓕 (dirD r n a)) := by
  refine Real.contDiff_fourier (N := (n : ℕ∞)) fun i hi => ?_
  exact integrable_pow_mul_dirD hs hb n i (by exact_mod_cast hi) a
    (continuous_dirD hr n a).aestronglyMeasurable

include hr hs hb in

theorem contDiffOn_slice (n : ℕ) (a : V) :
    ContDiffOn ℝ (n : ℕ∞) (𝓕 r) {x : V | ⟪x, a⟫_ℝ ≠ 0} := by
  set U : Set V := {x : V | ⟪x, a⟫_ℝ ≠ 0}
  have hφ : ContDiff ℝ (n : ℕ∞) (fun x : V => (2 * π * Complex.I * ((⟪x, a⟫_ℝ : ℝ) : ℂ)) ^ n) := by
    refine ContDiff.pow ?_ n
    refine contDiff_const.mul ?_
    exact Complex.ofRealCLM.contDiff.comp ((innerSL ℝ).flip a).contDiff
  have hφne : ∀ x ∈ U, (2 * π * Complex.I * ((⟪x, a⟫_ℝ : ℝ) : ℂ)) ^ n ≠ 0 := by
    intro x hx
    apply pow_ne_zero
    have hπ : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    have hxa : (((⟪x, a⟫_ℝ : ℝ)) : ℂ) ≠ 0 := by exact_mod_cast hx
    simp [hπ, Complex.I_ne_zero, hxa]
  have hg : ContDiffOn ℝ (n : ℕ∞)
      (fun x => ((2 * π * Complex.I * ((⟪x, a⟫_ℝ : ℝ) : ℂ)) ^ n)⁻¹ * 𝓕 (dirD r n a) x) U :=
    (hφ.contDiffOn.inv hφne).mul (contDiff_fourier_dirD hr hs hb n a).contDiffOn
  refine hg.congr fun x hx => ?_
  rw [fourier_dirD hr hs hb n a x, ← mul_assoc, inv_mul_cancel₀ (hφne x hx), one_mul]

include hr hs hb in
theorem main : Continuous (𝓕 r) ∧ ContDiffOn ℝ (⊤ : ℕ∞) (𝓕 r) {0}ᶜ := by
  refine ⟨VectorFourier.fourierIntegral_continuous Real.continuous_fourierChar (innerSL ℝ).continuous₂
    (integrable_r hr hs hb), ?_⟩
  rw [contDiffOn_infty]
  intro n x hx

  let b := stdOrthonormalBasis ℝ V
  have hex : ∃ i, ⟪x, b i⟫_ℝ ≠ 0 := by
    by_contra h
    push Not at h
    apply hx
    change x = 0
    rw [← b.sum_repr' x]
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [real_inner_comm, h i, zero_smul]
  obtain ⟨i, hi⟩ := hex
  have hU : IsOpen {y : V | ⟪y, b i⟫_ℝ ≠ 0} :=
    isOpen_ne_fun ((innerSL ℝ).flip (b i)).continuous continuous_const
  have hslice := contDiffOn_slice hr hs hb n (b i)
  exact (hslice.contDiffAt (hU.mem_nhds hi)).contDiffWithinAt

end R4SymFourier

end

open MeasureTheory FourierTransform in
theorem solution
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    [MeasurableSpace V] [BorelSpace V]
    (r : V → ℂ) (hr : ContDiff ℝ (⊤ : ℕ∞) r) (s : ℝ) (hs : (Module.finrank ℝ V : ℝ) < s)
    (hb : ∀ n : ℕ, ∃ C : ℝ, ∀ ξ : V, ‖iteratedFDeriv ℝ n r ξ‖ ≤ C * (1 + ‖ξ‖) ^ (-(s + n))) :
    Continuous (𝓕 r) ∧ ContDiffOn ℝ (⊤ : ℕ∞) (𝓕 r) {0}ᶜ :=
  R4SymFourier.main hr hs hb

end S_LocalParametrix_continuous_fourier_and_contDiffOn_compl_zero_of_norm_iteratedFDeriv_le
end P2MW

-- merged from Theorems/Thm_LocalParametrix_continuous_fourier_and_contDiffOn_compl_zero_of_norm_iteratedFDeriv_le.lean
section
set_option autoImplicit false

open MeasureTheory FourierTransform

theorem LocalParametrix.continuous_fourier_and_contDiffOn_compl_zero_of_norm_iteratedFDeriv_le
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    [MeasurableSpace V] [BorelSpace V]
    (r : V → ℂ) (hr : ContDiff ℝ (⊤ : ℕ∞) r) (s : ℝ) (hs : (Module.finrank ℝ V : ℝ) < s)
    (hb : ∀ n : ℕ, ∃ C : ℝ, ∀ ξ : V, ‖iteratedFDeriv ℝ n r ξ‖ ≤ C * (1 + ‖ξ‖) ^ (-(s + n))) :
    Continuous (𝓕 r) ∧ ContDiffOn ℝ (⊤ : ℕ∞) (𝓕 r) {0}ᶜ := by p2m_exact_reverting @_root_.P2MW.S_LocalParametrix_continuous_fourier_and_contDiffOn_compl_zero_of_norm_iteratedFDeriv_le.solution

end
