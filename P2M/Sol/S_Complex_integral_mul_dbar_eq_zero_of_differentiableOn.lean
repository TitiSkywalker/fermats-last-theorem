import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_integral_mul_dbar_eq_zero_of_differentiableOn

open MeasureTheory Filter Complex Metric Set
open scoped Topology

namespace HolomorphicStokes

theorem continuous_mul_of_tsupport_subset {V : Set ℂ} {f g : ℂ → ℂ} (hV : IsOpen V)
    (hf : ContinuousOn f V) (hg : Continuous g) (hgV : tsupport g ⊆ V) :
    Continuous fun z => f z * g z := by
  refine continuous_iff_continuousAt.2 fun z => ?_
  by_cases hz : z ∈ V
  · exact (hf.continuousAt (hV.mem_nhds hz)).mul hg.continuousAt
  · have hz' : z ∉ tsupport g := fun h' => hz (hgV h')
    have h0 : g =ᶠ[𝓝 z] 0 := notMem_tsupport_iff_eventuallyEq.1 hz'
    have : (fun w => f w * g w) =ᶠ[𝓝 z] fun _ => 0 := by
      filter_upwards [h0] with w hw
      simp [hw]
    exact (continuousAt_congr this).2 continuousAt_const

theorem integrable_mul_of_tsupport_subset {V : Set ℂ} {f g : ℂ → ℂ} (hV : IsOpen V)
    (hf : ContinuousOn f V) (hg : Continuous g) (hgs : HasCompactSupport g)
    (hgV : tsupport g ⊆ V) : Integrable fun z => f z * g z :=
  (continuous_mul_of_tsupport_subset hV hf hg hgV).integrable_of_hasCompactSupport hgs.mul_left

theorem main (V : Set ℂ) (hV : IsOpen V) (G : ℂ → ℂ) (hG : DifferentiableOn ℂ G V)
    (h : ℂ → ℂ) (hh : ContDiff ℝ 1 h) (hsupp : HasCompactSupport h) (hV' : tsupport h ⊆ V) :
    ∫ z, G z * ((fderiv ℝ h z 1 + I * fderiv ℝ h z I) / 2) = 0 := by

  have hGa : AnalyticOnNhd ℂ G V := hG.analyticOnNhd hV
  have hGcont : ContinuousOn G V := hG.continuousOn
  have hGc1 : ContDiffOn ℝ 1 G V := (hGa.contDiffOn (n := 1) hV.uniqueDiffOn).restrict_scalars ℝ
  have hdGcont : ∀ v : ℂ, ContinuousOn (fun z => fderiv ℝ G z v) V := fun v =>
    (hGc1.continuousOn_fderiv_of_isOpen hV le_rfl).clm_apply continuousOn_const
  have hhd : Differentiable ℝ h := hh.differentiable one_ne_zero
  have hdh : ∀ v : ℂ, Continuous fun z => fderiv ℝ h z v := fun v =>
    (hh.continuous_fderiv one_ne_zero).clm_apply continuous_const
  have hdh_supp : ∀ v : ℂ, HasCompactSupport fun z => fderiv ℝ h z v := fun v =>
    hsupp.fderiv_apply ℝ v
  have hdh_tsupp : ∀ v : ℂ, tsupport (fun z => fderiv ℝ h z v) ⊆ V := fun v =>
    (tsupport_fderiv_apply_subset ℝ v).trans hV'
  have hI2 : ∀ v : ℂ, Integrable fun z => G z * fderiv ℝ h z v := fun v =>
    integrable_mul_of_tsupport_subset hV hGcont (hdh v) (hdh_supp v) (hdh_tsupp v)

  have hibp : ∀ v : ℂ, ∫ z, G z * fderiv ℝ h z v = -∫ z, fderiv ℝ G z v * h z := by
    intro v
    apply integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable
    · exact integrable_mul_of_tsupport_subset hV (hdGcont v) hh.continuous hsupp hV'
    · exact hI2 v
    · exact integrable_mul_of_tsupport_subset hV hGcont hh.continuous hsupp hV'
    · intro x hx
      exact (hG.differentiableAt (hV.mem_nhds (hV' hx))).restrictScalars ℝ
    · intro x _
      exact hhd x

  have hCR : ∀ z ∈ V, fderiv ℝ G z 1 + I * fderiv ℝ G z I = 0 := by
    intro z hz
    have hd : DifferentiableAt ℂ G z := hG.differentiableAt (hV.mem_nhds hz)
    rw [hd.hasDerivAt.complexToReal_fderiv.fderiv]
    simp only [ContinuousLinearMap.smul_apply, ContinuousLinearMap.one_apply, smul_eq_mul]
    linear_combination deriv G z * I_mul_I
  have hA : ∫ z, fderiv ℝ G z 1 * h z = ∫ z, (-I) * (fderiv ℝ G z I * h z) := by
    refine integral_congr_ae (Eventually.of_forall fun z => ?_)
    by_cases hz : z ∈ tsupport h
    · have := hCR z (hV' hz)
      show fderiv ℝ G z 1 * h z = (-I) * (fderiv ℝ G z I * h z)
      linear_combination (h z) * this
    · simp [image_eq_zero_of_notMem_tsupport hz]
  calc ∫ z, G z * ((fderiv ℝ h z 1 + I * fderiv ℝ h z I) / 2)
      = ∫ z, ((1 / 2 : ℂ) * (G z * fderiv ℝ h z 1) + (I / 2) * (G z * fderiv ℝ h z I)) := by
        congr 1
        funext z
        ring
    _ = (1 / 2 : ℂ) * (∫ z, G z * fderiv ℝ h z 1) + (I / 2) * (∫ z, G z * fderiv ℝ h z I) := by
        rw [integral_add ((hI2 1).const_mul _) ((hI2 I).const_mul _), integral_const_mul,
          integral_const_mul]
    _ = 0 := by
        rw [hibp 1, hibp I, hA, integral_const_mul]
        ring

end HolomorphicStokes

open Complex MeasureTheory in
theorem solution
    (V : Set ℂ) (hV : IsOpen V) (G : ℂ → ℂ) (hG : DifferentiableOn ℂ G V)
    (h : ℂ → ℂ) (hh : ContDiff ℝ 1 h) (hsupp : HasCompactSupport h) (hV' : tsupport h ⊆ V) :
    ∫ z, G z * ((fderiv ℝ h z 1 + I * fderiv ℝ h z I) / 2) = 0 :=
  HolomorphicStokes.main V hV G hG h hh hsupp hV'

end S_Complex_integral_mul_dbar_eq_zero_of_differentiableOn
end P2MW

-- merged from Theorems/Thm_Complex_integral_mul_dbar_eq_zero_of_differentiableOn.lean
section
open Complex MeasureTheory

theorem Complex.integral_mul_dbar_eq_zero_of_differentiableOn
    (V : Set ℂ) (hV : IsOpen V) (G : ℂ → ℂ) (hG : DifferentiableOn ℂ G V)
    (h : ℂ → ℂ) (hh : ContDiff ℝ 1 h) (hsupp : HasCompactSupport h) (hV' : tsupport h ⊆ V) :
    ∫ z, G z * ((fderiv ℝ h z 1 + I * fderiv ℝ h z I) / 2) = 0 := by p2m_exact_reverting @_root_.P2MW.S_Complex_integral_mul_dbar_eq_zero_of_differentiableOn.solution

end
