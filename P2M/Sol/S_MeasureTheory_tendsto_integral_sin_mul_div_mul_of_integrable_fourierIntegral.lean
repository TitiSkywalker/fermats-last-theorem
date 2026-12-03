import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.Inversion
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Hom
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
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
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.PeakFunction
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_tendsto_integral_sin_mul_div_mul_of_integrable_fourierIntegral

set_option autoImplicit false

open MeasureTheory Real Filter Topology FourierTransform Complex

namespace R1Dirichlet

theorem setIntegral_fourierChar_Icc (a t : ℝ) (ha : 0 ≤ a) (ht : t ≠ 0) :
    ∫ u in Set.Icc (-a) a, ((𝐞 (-(t * u)) : Circle) : ℂ) =
      ((Real.sin (2 * π * a * t) / (π * t) : ℝ) : ℂ) := by
  have hle : -a ≤ a := by linarith
  rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hle]
  have hc : (-(2 * π * t) * I : ℂ) ≠ 0 := by
    apply mul_ne_zero _ I_ne_zero
    simp only [neg_ne_zero, ne_eq, mul_eq_zero, OfNat.ofNat_ne_zero, ofReal_eq_zero, false_or,
      not_or]
    exact ⟨Real.pi_ne_zero, ht⟩
  have hfun : (fun u : ℝ => ((𝐞 (-(t * u)) : Circle) : ℂ)) =
      fun u : ℝ => Complex.exp ((-(2 * π * t) * I) * (u : ℂ)) := by
    funext u
    rw [Real.fourierChar_apply]
    congr 1
    push_cast
    ring
  rw [hfun, integral_exp_mul_complex hc]
  have h1 : (-(2 * ↑π * ↑t) * I) * (a : ℂ) = -((2 * π * a * t : ℝ) : ℂ) * I := by push_cast; ring
  have h2 : (-(2 * ↑π * ↑t) * I) * ((-a : ℝ) : ℂ) = ((2 * π * a * t : ℝ) : ℂ) * I := by
    push_cast; ring
  rw [h1, h2]
  set θ : ℝ := 2 * π * a * t with hθ
  have hnum : Complex.exp (-(θ : ℂ) * I) - Complex.exp ((θ : ℂ) * I) =
      -2 * Complex.sin θ * I := by
    rw [show (-(θ : ℂ) * I) = ((-θ : ℝ) : ℂ) * I by push_cast; ring, exp_mul_I, exp_mul_I]
    push_cast
    rw [Complex.cos_neg, Complex.sin_neg]
    ring
  rw [hnum]
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
  have ht' : (t : ℂ) ≠ 0 := ofReal_ne_zero.mpr ht
  push_cast
  field_simp

theorem setIntegral_fourier_Icc_eq (h : ℝ → ℂ) (hh : Integrable h) (a : ℝ) :
    ∫ u in Set.Icc (-a) a, 𝓕 h u =
      ∫ t, h t * ∫ u in Set.Icc (-a) a, ((𝐞 (-(t * u)) : Circle) : ℂ) := by
  set g : ℝ → ℂ := (Set.Icc (-a) a).indicator (fun _ => (1 : ℂ)) with hg
  have hgi : Integrable g := by
    rw [hg, integrable_indicator_iff measurableSet_Icc]
    exact integrableOn_const measure_Icc_lt_top.ne
  have hF : (𝓕 h) = VectorFourier.fourierIntegral 𝐞 volume (innerₗ ℝ) h := rfl
  have hflip := VectorFourier.integral_fourierIntegral_smul_eq_flip (μ := volume) (ν := volume)
    (L := innerₗ ℝ) (f := h) (g := g) Real.continuous_fourierChar continuous_inner hh hgi

  have hL : ∫ u, (VectorFourier.fourierIntegral 𝐞 volume (innerₗ ℝ) h u) • g u =
      ∫ u in Set.Icc (-a) a, 𝓕 h u := by
    rw [← integral_indicator measurableSet_Icc]
    congr 1
    funext u
    rw [hg, ← hF]
    by_cases hu : u ∈ Set.Icc (-a) a
    · simp [Set.indicator_of_mem hu]
    · simp [Set.indicator_of_notMem hu]

  have hR : ∀ t : ℝ, VectorFourier.fourierIntegral 𝐞 volume (innerₗ ℝ).flip g t =
      ∫ u in Set.Icc (-a) a, ((𝐞 (-(t * u)) : Circle) : ℂ) := by
    intro t
    rw [VectorFourier.fourierIntegral, ← integral_indicator measurableSet_Icc]
    congr 1
    funext u
    rw [LinearMap.flip_apply, innerₗ_apply_apply, RCLike.inner_apply, RCLike.conj_to_real,
      mul_comm u t, hg]
    by_cases hu : u ∈ Set.Icc (-a) a
    · simp [Set.indicator_of_mem hu, Circle.smul_def, mul_comm]
    · simp [Set.indicator_of_notMem hu]
  rw [← hL, hflip]
  congr 1
  funext t
  rw [hR t, smul_eq_mul]

theorem setIntegral_fourier_Icc_eq_integral_sin (h : ℝ → ℂ) (hh : Integrable h) (a : ℝ)
    (ha : 0 ≤ a) :
    ∫ u in Set.Icc (-a) a, 𝓕 h u =
      ∫ t, h t * ((Real.sin (2 * π * a * t) / (π * t) : ℝ) : ℂ) := by
  rw [setIntegral_fourier_Icc_eq h hh a]
  apply integral_congr_ae
  have h0 : ({0} : Set ℝ)ᶜ ∈ ae (volume : Measure ℝ) := by
    rw [compl_mem_ae_iff]
    exact measure_singleton 0
  filter_upwards [h0] with t ht
  have ht' : t ≠ 0 := ht
  rw [setIntegral_fourierChar_Icc a t ha ht']

theorem integral_fourier_eq (h : ℝ → ℂ) (hh : Integrable h) (hFh : Integrable (𝓕 h))
    (h0 : ContinuousAt h 0) : ∫ u, 𝓕 h u = h 0 := by
  have := hh.fourierInv_fourier_eq hFh h0
  rw [Real.fourierInv_eq] at this
  simpa using this

theorem main (h : ℝ → ℂ) (hh : Integrable h) (hFh : Integrable (𝓕 h)) (h0 : ContinuousAt h 0) :
    Tendsto (fun R : ℝ => ∫ t : ℝ, ((Real.sin (R * t) / t : ℝ) : ℂ) * h t) atTop
      (𝓝 ((π : ℂ) * h 0)) := by

  have hT : Tendsto (fun a : ℝ => ∫ u in (-a)..a, 𝓕 h u) atTop (𝓝 (h 0)) := by
    rw [← integral_fourier_eq h hh hFh h0]
    exact intervalIntegral_tendsto_integral hFh tendsto_neg_atTop_atBot tendsto_id

  have hT2 : Tendsto (fun a : ℝ => ∫ t, h t * ((Real.sin (2 * π * a * t) / (π * t) : ℝ) : ℂ))
      atTop (𝓝 (h 0)) := by
    refine hT.congr' ?_
    filter_upwards [eventually_ge_atTop (0 : ℝ)] with a ha
    rw [intervalIntegral.integral_of_le (by linarith), ← integral_Icc_eq_integral_Ioc,
      setIntegral_fourier_Icc_eq_integral_sin h hh a ha]

  have hsub : Tendsto (fun R : ℝ => R / (2 * π)) atTop atTop :=
    tendsto_id.atTop_div_const (by positivity)
  have hT3 := hT2.comp hsub
  have hT4 : Tendsto (fun R : ℝ => ∫ t, h t * ((Real.sin (R * t) / (π * t) : ℝ) : ℂ))
      atTop (𝓝 (h 0)) := by
    refine hT3.congr ?_
    intro R
    simp only [Function.comp_apply]
    congr 1
    funext t
    congr 3
    field_simp

  have hT5 := hT4.const_mul (π : ℂ)
  refine hT5.congr ?_
  intro R
  rw [← integral_const_mul]
  congr 1
  funext t
  by_cases ht : t = 0
  · subst ht
    simp
  · have hπ : (π : ℝ) ≠ 0 := Real.pi_ne_zero
    push_cast
    field_simp

end R1Dirichlet

theorem solution
    (h : ℝ → ℂ) (hh : MeasureTheory.Integrable h)
    (hFh : MeasureTheory.Integrable (𝓕 h)) (h0 : ContinuousAt h 0) :
    Filter.Tendsto (fun R : ℝ => ∫ t : ℝ, ((Real.sin (R * t) / t : ℝ) : ℂ) * h t)
      Filter.atTop (nhds ((Real.pi : ℂ) * h 0)) :=
  R1Dirichlet.main h hh hFh h0

end S_MeasureTheory_tendsto_integral_sin_mul_div_mul_of_integrable_fourierIntegral
end P2MW

-- merged from Theorems/Thm_MeasureTheory_tendsto_integral_sin_mul_div_mul_of_integrable_fourierIntegral.lean
section
set_option autoImplicit false

open scoped FourierTransform

theorem MeasureTheory.tendsto_integral_sin_mul_div_mul_of_integrable_fourierIntegral
    (h : ℝ → ℂ) (hh : MeasureTheory.Integrable h)
    (hFh : MeasureTheory.Integrable (𝓕 h)) (h0 : ContinuousAt h 0) :
    Filter.Tendsto (fun R : ℝ => ∫ t : ℝ, ((Real.sin (R * t) / t : ℝ) : ℂ) * h t)
      Filter.atTop (nhds ((Real.pi : ℂ) * h 0)) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_tendsto_integral_sin_mul_div_mul_of_integrable_fourierIntegral.solution

end
