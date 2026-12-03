import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Calculus.ContDiff.FiniteDimension
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Galois.IsFundamentalgroup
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
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Galois.Topology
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_contDiff_and_hasCompactSupport_integral_mul_comp_of_contDiff_of_hasCompactSupport

set_option autoImplicit false

open MeasureTheory

namespace L1C9

open MeasureTheory Topology Filter

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {β : Type} [NormedAddCommGroup β] [NormedSpace ℝ β] [FiniteDimensional ℝ β]
  [MeasurableSpace β] [BorelSpace β]
  {α : Type} [MeasurableSpace α] (μ : Measure α)
  (π : α → β) (hπ : Measurable π)
  (h : α → ℂ) (hh : AEStronglyMeasurable h μ)
  (A : Set α) (hA : MeasurableSet A) (hμA : μ A < ⊤)
  (C : ℝ) (hhA : ∀ a ∈ A, ‖h a‖ ≤ C) (hh0 : ∀ a, a ∉ A → h a = 0)

noncomputable def dG (G : E × β → ℂ) (p : E × β) : E →L[ℝ] ℂ :=
  (fderiv ℝ G p).comp (ContinuousLinearMap.inl ℝ E β)

omit [FiniteDimensional ℝ E] [FiniteDimensional ℝ β] [MeasurableSpace β] [BorelSpace β] in
theorem contDiff_dG {G : E × β → ℂ} (hG : ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) G) :
    ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) (dG G) :=
  ((contDiff_infty_iff_fderiv.1 hG).2).clm_comp contDiff_const

omit [FiniteDimensional ℝ E] [FiniteDimensional ℝ β] [MeasurableSpace β] [BorelSpace β] in
theorem hasCompactSupport_dG {G : E × β → ℂ} (hGc : HasCompactSupport G) : HasCompactSupport (dG G) := by
  have h1 : HasCompactSupport (fderiv ℝ G) := hGc.fderiv ℝ
  exact h1.comp_left (g := fun L : E × β →L[ℝ] ℂ => L.comp (ContinuousLinearMap.inl ℝ E β)) (by simp)

omit [FiniteDimensional ℝ E] [FiniteDimensional ℝ β] [MeasurableSpace β] [BorelSpace β] in
theorem hasFDerivAt_G {G : E × β → ℂ} (hG : ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) G) (x : E) (b : β) :
    HasFDerivAt (fun x : E => G (x, b)) (dG G (x, b)) x := by
  have hd : HasFDerivAt G (fderiv ℝ G (x, b)) (x, b) :=
    (hG.differentiable (by simp)).differentiableAt.hasFDerivAt
  exact hd.comp x (hasFDerivAt_prodMk_left x b)

theorem exists_bound {X Y : Type*} [TopologicalSpace X] [NormedAddCommGroup Y] {f : X → Y}
    (hc : Continuous f) (hs : HasCompactSupport f) : ∃ M : ℝ, 0 ≤ M ∧ ∀ x, ‖f x‖ ≤ M := by
  obtain ⟨M, hM⟩ := hs.exists_bound_of_continuous hc
  exact ⟨max M 0, le_max_right _ _, fun x => (hM x).trans (le_max_left _ _)⟩

include hπ hh hA hμA hhA hh0 in

theorem integrable_smul {Y : Type} [NormedAddCommGroup Y] [NormedSpace ℝ Y] [NormedSpace ℂ Y]
    [SecondCountableTopology Y]
    {Φ : E × β → Y} (hΦc : Continuous Φ) {M : ℝ} (hM : ∀ p, ‖Φ p‖ ≤ M) (x : E) :
    Integrable (fun a => h a • Φ (x, π a)) μ ∧
      ∀ a, ‖h a • Φ (x, π a)‖ ≤ A.indicator (fun _ => max C 0 * max M 0) a := by
  have hmeas : AEStronglyMeasurable (fun a => h a • Φ (x, π a)) μ :=
    hh.smul ((hΦc.comp (continuous_const.prodMk continuous_id) :
      Continuous fun b : β => Φ (x, b)).stronglyMeasurable.comp_measurable hπ).aestronglyMeasurable
  have hbound : ∀ a, ‖h a • Φ (x, π a)‖ ≤ A.indicator (fun _ => max C 0 * max M 0) a := by
    intro a
    by_cases ha : a ∈ A
    · rw [Set.indicator_of_mem ha, norm_smul]
      exact mul_le_mul ((hhA a ha).trans (le_max_left _ _)) ((hM _).trans (le_max_left _ _)) (norm_nonneg _)
        (le_max_right _ _)
    · rw [Set.indicator_of_notMem ha, hh0 a ha, zero_smul, norm_zero]
  have hint : Integrable (A.indicator fun _ => max C 0 * max M 0) μ :=
    (integrableOn_const hμA.ne).integrable_indicator hA
  exact ⟨hint.mono' hmeas (Eventually.of_forall hbound), hbound⟩

include hπ hh hA hμA hhA hh0 in

theorem hasFDerivAt_integral {G : E × β → ℂ} (hG : ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) G)
    (hGc : HasCompactSupport G) (x₀ : E) :
    HasFDerivAt (fun x : E => ∫ a, h a * G (x, π a) ∂μ) (∫ a, h a • dG G (x₀, π a) ∂μ) x₀ := by
  obtain ⟨M, hM0, hM⟩ := exists_bound hG.continuous hGc
  obtain ⟨M', hM0', hM'⟩ := exists_bound (contDiff_dG hG).continuous (hasCompactSupport_dG hGc)
  have h1 := fun x => integrable_smul μ π hπ h hh A hA hμA C hhA hh0 (Y := ℂ) hG.continuous hM x
  have h2 := fun x => integrable_smul μ π hπ h hh A hA hμA C hhA hh0 (Y := E →L[ℝ] ℂ)
    (contDiff_dG hG).continuous hM' x
  have e : (fun x : E => ∫ a, h a * G (x, π a) ∂μ) = fun x : E => ∫ a, h a • G (x, π a) ∂μ := by
    simp only [smul_eq_mul]
  rw [e]
  refine hasFDerivAt_integral_of_dominated_of_fderiv_le (s := Set.univ) (bound := A.indicator fun _ => max C 0 * max M' 0)
    Filter.univ_mem (Eventually.of_forall fun x => (h1 x).1.aestronglyMeasurable) (h1 x₀).1
    (h2 x₀).1.aestronglyMeasurable (Eventually.of_forall fun a x _ => (h2 x).2 a)
    ((integrableOn_const hμA.ne).integrable_indicator hA)
    (Eventually.of_forall fun a x _ => ?_)
  exact (hasFDerivAt_G hG x (π a)).const_smul (h a)

include hπ hh hA hμA hhA hh0 in
theorem contDiff_nat : ∀ (n : ℕ) (G : E × β → ℂ), ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) G → HasCompactSupport G →
    ContDiff ℝ (n : WithTop ℕ∞) (fun x : E => ∫ a, h a * G (x, π a) ∂μ) := by
  intro n
  induction n with
  | zero =>
    intro G hG hGc
    rw [show ((0 : ℕ) : WithTop ℕ∞) = 0 from rfl, contDiff_zero]
    exact continuous_iff_continuousAt.mpr fun x => (hasFDerivAt_integral μ π hπ h hh A hA hμA C hhA hh0 hG hGc x).continuousAt
  | succ n ih =>
    intro G hG hGc
    have hD := fun x => hasFDerivAt_integral μ π hπ h hh A hA hμA C hhA hh0 hG hGc x
    rw [show ((n + 1 : ℕ) : WithTop ℕ∞) = (n : WithTop ℕ∞) + 1 by push_cast; rfl, contDiff_succ_iff_fderiv]
    refine ⟨fun x => (hD x).differentiableAt, fun hn => absurd hn (by simp), ?_⟩
    have efd : fderiv ℝ (fun x : E => ∫ a, h a * G (x, π a) ∂μ) = fun x => ∫ a, h a • dG G (x, π a) ∂μ :=
      funext fun x => (hD x).fderiv
    rw [efd, contDiff_clm_apply_iff]
    intro y

    obtain ⟨M', hM0', hM'⟩ := exists_bound (contDiff_dG hG).continuous (hasCompactSupport_dG hGc)
    have h2 := fun x => integrable_smul μ π hπ h hh A hA hμA C hhA hh0 (Y := E →L[ℝ] ℂ)
      (contDiff_dG hG).continuous hM' x
    have e2 : (fun x : E => (∫ a, h a • dG G (x, π a) ∂μ) y) = fun x => ∫ a, h a * dG G (x, π a) y ∂μ := by
      funext x
      rw [ContinuousLinearMap.integral_apply (h2 x).1 y]
      simp only [ContinuousLinearMap.coe_smul', Pi.smul_apply, smul_eq_mul]
    rw [e2]
    exact ih (fun p => dG G p y) ((contDiff_dG hG).clm_apply contDiff_const)
      ((hasCompactSupport_dG hGc).comp_left (g := fun L : E →L[ℝ] ℂ => L y) (by simp))

end L1C9

theorem solution
    {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {β : Type} [NormedAddCommGroup β] [NormedSpace ℝ β] [FiniteDimensional ℝ β]
    [MeasurableSpace β] [BorelSpace β]
    {α : Type} [MeasurableSpace α] (μ : Measure α)
    (G : E × β → ℂ) (hG : ContDiff ℝ (⊤ : ℕ∞) G) (hGc : HasCompactSupport G)
    (π : α → β) (hπ : Measurable π)
    (h : α → ℂ) (hh : AEStronglyMeasurable h μ)
    (A : Set α) (hA : MeasurableSet A) (hμA : μ A < ⊤)
    (C : ℝ) (hhA : ∀ a ∈ A, ‖h a‖ ≤ C) (hh0 : ∀ a, a ∉ A → h a = 0) :
    ContDiff ℝ (⊤ : ℕ∞) (fun x : E => ∫ a, h a * G (x, π a) ∂μ) ∧
    HasCompactSupport (fun x : E => ∫ a, h a * G (x, π a) ∂μ) ∧
    ∀ x : E, x ∉ Prod.fst '' tsupport G → (∫ a, h a * G (x, π a) ∂μ) = 0  := by
  have hcd : ContDiff ℝ (⊤ : ℕ∞) (fun x : E => ∫ a, h a * G (x, π a) ∂μ) :=
    contDiff_infty.2 fun n => L1C9.contDiff_nat μ π hπ h hh A hA hμA C hhA hh0 n G hG hGc
  have hzero : ∀ x : E, x ∉ Prod.fst '' tsupport G → (∫ a, h a * G (x, π a) ∂μ) = 0 := by
    intro x hx
    have h0 : ∀ b : β, G (x, b) = 0 := fun b =>
      image_eq_zero_of_notMem_tsupport fun hm => hx ⟨(x, b), hm, rfl⟩
    simp only [h0, mul_zero, integral_zero]
  refine ⟨hcd, ?_, hzero⟩
  exact HasCompactSupport.intro (hGc.image continuous_fst) hzero

end S_MeasureTheory_contDiff_and_hasCompactSupport_integral_mul_comp_of_contDiff_of_hasCompactSupport
end P2MW

-- merged from Theorems/Thm_MeasureTheory_contDiff_and_hasCompactSupport_integral_mul_comp_of_contDiff_of_hasCompactSupport.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.contDiff_and_hasCompactSupport_integral_mul_comp_of_contDiff_of_hasCompactSupport
    {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {β : Type} [NormedAddCommGroup β] [NormedSpace ℝ β] [FiniteDimensional ℝ β]
    [MeasurableSpace β] [BorelSpace β]
    {α : Type} [MeasurableSpace α] (μ : Measure α)
    (G : E × β → ℂ) (hG : ContDiff ℝ (⊤ : ℕ∞) G) (hGc : HasCompactSupport G)
    (π : α → β) (hπ : Measurable π)
    (h : α → ℂ) (hh : AEStronglyMeasurable h μ)
    (A : Set α) (hA : MeasurableSet A) (hμA : μ A < ⊤)
    (C : ℝ) (hhA : ∀ a ∈ A, ‖h a‖ ≤ C) (hh0 : ∀ a, a ∉ A → h a = 0) :
    ContDiff ℝ (⊤ : ℕ∞) (fun x : E => ∫ a, h a * G (x, π a) ∂μ) ∧
    HasCompactSupport (fun x : E => ∫ a, h a * G (x, π a) ∂μ) ∧
    ∀ x : E, x ∉ Prod.fst '' tsupport G → (∫ a, h a * G (x, π a) ∂μ) = 0 := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_contDiff_and_hasCompactSupport_integral_mul_comp_of_contDiff_of_hasCompactSupport.solution

end
