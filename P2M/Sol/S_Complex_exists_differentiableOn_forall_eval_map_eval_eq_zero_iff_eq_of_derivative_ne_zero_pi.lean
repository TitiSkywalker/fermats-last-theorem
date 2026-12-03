import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Analytic.Polynomial
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Calculus.ImplicitContDiff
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.ImplicitFunction.ProdDomain
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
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
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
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

namespace P2MW.S_Complex_exists_differentiableOn_forall_eval_map_eval_eq_zero_iff_eq_of_derivative_ne_zero_pi

set_option autoImplicit false

open Topology Polynomial Filter

theorem solution
    {n : ℕ} (F : Polynomial (MvPolynomial (Fin n) ℂ)) (z₀ : Fin n → ℂ) (w₀ : ℂ)
    (h₀ : (F.map (MvPolynomial.eval z₀)).eval w₀ = 0)
    (hd : ((Polynomial.derivative F).map (MvPolynomial.eval z₀)).eval w₀ ≠ 0) :
    ∃ (r ρ : ℝ) (φ : (Fin n → ℂ) → ℂ), 0 < r ∧ 0 < ρ ∧ φ z₀ = w₀ ∧
      DifferentiableOn ℂ φ (Metric.ball z₀ r) ∧ ContDiffOn ℂ ⊤ φ (Metric.ball z₀ r) ∧
      (∀ z ∈ Metric.ball z₀ r, φ z ∈ Metric.ball w₀ ρ ∧ (F.map (MvPolynomial.eval z)).eval (φ z) = 0) ∧
      (∀ z ∈ Metric.ball z₀ r, ∀ w ∈ Metric.ball w₀ ρ, (F.map (MvPolynomial.eval z)).eval w = 0 → w = φ z) := by
  classical

  have hev : ∀ a : MvPolynomial (Fin n) ℂ, ContDiff ℂ ⊤ (fun z : Fin n → ℂ => MvPolynomial.eval z a) :=
    fun a => (AnalyticOnNhd.eval_mvPolynomial a).contDiff
  have hsm : ∀ q : Polynomial (MvPolynomial (Fin n) ℂ),
      ContDiff ℂ ⊤ (fun p : (Fin n → ℂ) × ℂ => (q.map (MvPolynomial.eval p.1)).eval p.2) := by
    intro q
    induction q using Polynomial.induction_on' with
    | add p q hp hq =>
      have : (fun v : (Fin n → ℂ) × ℂ => ((p + q).map (MvPolynomial.eval v.1)).eval v.2) =
          (fun v : (Fin n → ℂ) × ℂ => (p.map (MvPolynomial.eval v.1)).eval v.2) +
            fun v : (Fin n → ℂ) × ℂ => (q.map (MvPolynomial.eval v.1)).eval v.2 := by
        funext v; simp [Polynomial.map_add]
      rw [this]; exact hp.add hq
    | monomial m a =>
      have : (fun v : (Fin n → ℂ) × ℂ => ((monomial m a).map (MvPolynomial.eval v.1)).eval v.2) =
          fun v : (Fin n → ℂ) × ℂ => MvPolynomial.eval v.1 a * v.2 ^ m := by
        funext v
        rw [Polynomial.map_monomial, ← C_mul_X_pow_eq_monomial, eval_mul, eval_pow, eval_C, eval_X]
      rw [this]
      exact ((hev a).comp contDiff_fst).mul (contDiff_snd.pow m)
  set f : (Fin n → ℂ) × ℂ → ℂ := fun p => (F.map (MvPolynomial.eval p.1)).eval p.2 with hf
  have hcd : ContDiffAt ℂ ⊤ f (z₀, w₀) := (hsm F).contDiffAt
  have f00 : f (z₀, w₀) = 0 := h₀

  set c : ℂ := ((Polynomial.derivative F).map (MvPolynomial.eval z₀)).eval w₀ with hc
  have hderw : HasDerivAt (fun w : ℂ => f (z₀, w)) c w₀ := by
    have h := (F.map (MvPolynomial.eval z₀)).hasDerivAt w₀
    rw [derivative_map] at h
    exact h
  have hcomp : HasFDerivAt (fun w : ℂ => f (z₀, w))
      ((fderiv ℂ f (z₀, w₀)).comp (ContinuousLinearMap.inr ℂ (Fin n → ℂ) ℂ)) w₀ :=
    (hcd.differentiableAt (by simp)).hasFDerivAt.comp w₀ (hasFDerivAt_prodMk_right z₀ w₀)
  have heq : (fderiv ℂ f (z₀, w₀)).comp (ContinuousLinearMap.inr ℂ (Fin n → ℂ) ℂ) =
      ContinuousLinearMap.smulRight (1 : ℂ →L[ℂ] ℂ) c := hcomp.unique hderw.hasFDerivAt
  have hinv : ((fderiv ℂ f (z₀, w₀)).comp (ContinuousLinearMap.inr ℂ (Fin n → ℂ) ℂ)).IsInvertible := by
    rw [heq]
    refine ContinuousLinearMap.IsInvertible.of_inverse (g := ContinuousLinearMap.smulRight (1 : ℂ →L[ℂ] ℂ) c⁻¹) ?_ ?_
    · ext; simp [hd]
    · ext; simp [hd]

  have htop : (⊤ : WithTop ℕ∞) ≠ 0 := by simp
  set ψ : (Fin n → ℂ) → ℂ := hcd.implicitFunction htop hinv with hψ
  have hψ0 : ψ z₀ = w₀ := hcd.implicitFunction_apply_self htop hinv
  have hzero : ∀ᶠ z in 𝓝 z₀, f (z, ψ z) = f (z₀, w₀) := hcd.eventually_apply_implicitFunction htop hinv
  have huniq : ∀ᶠ v in 𝓝 (z₀, w₀), f v = f (z₀, w₀) ↔ ψ v.1 = v.2 :=
    hcd.eventually_apply_eq_iff_implicitFunction htop hinv
  have hψcd : ContDiffAt ℂ ⊤ ψ z₀ := hcd.contDiffAt_implicitFunction htop hinv
  obtain ⟨U, hU, hψU⟩ := hψcd.contDiffOn (m := ⊤) le_rfl (by simp)
  have hdiffU : DifferentiableOn ℂ ψ U := hψU.differentiableOn (by simp)
  have hψcont : ContinuousAt ψ z₀ := hψcd.continuousAt

  obtain ⟨ε, hε, hεsub⟩ := Metric.mem_nhds_iff.1 huniq
  have hball : ∀ᶠ z in 𝓝 z₀, ψ z ∈ Metric.ball w₀ ε := by
    have : Metric.ball w₀ ε ∈ 𝓝 (ψ z₀) := by rw [hψ0]; exact Metric.ball_mem_nhds _ hε
    exact hψcont.preimage_mem_nhds this
  have hall : ∀ᶠ z in 𝓝 z₀, z ∈ U ∧ f (z, ψ z) = f (z₀, w₀) ∧ ψ z ∈ Metric.ball w₀ ε ∧ z ∈ Metric.ball z₀ ε :=
    (show ∀ᶠ z in 𝓝 z₀, z ∈ U from hU).and (hzero.and (hball.and (Metric.ball_mem_nhds z₀ hε)))
  obtain ⟨r, hr, hrsub⟩ := Metric.mem_nhds_iff.1 hall
  refine ⟨r, ε, ψ, hr, hε, hψ0, hdiffU.mono (fun z hz => (hrsub hz).1), hψU.mono (fun z hz => (hrsub hz).1), ?_, ?_⟩
  · intro z hz
    obtain ⟨-, h1, h2, -⟩ := hrsub hz
    rw [f00] at h1
    exact ⟨h2, h1⟩
  · intro z hz w hw hw'
    obtain ⟨-, -, -, h4⟩ := hrsub hz
    have hv : (z, w) ∈ Metric.ball (z₀, w₀) ε := by
      rw [← ball_prod_same]; exact ⟨h4, hw⟩
    have h5 := hεsub hv
    simp only [Set.mem_setOf_eq] at h5
    rw [f00] at h5
    exact (h5.1 hw').symm

end S_Complex_exists_differentiableOn_forall_eval_map_eval_eq_zero_iff_eq_of_derivative_ne_zero_pi
end P2MW

-- merged from Theorems/Thm_Complex_exists_differentiableOn_forall_eval_map_eval_eq_zero_iff_eq_of_derivative_ne_zero_pi.lean
section
set_option autoImplicit false

open Topology Polynomial

theorem Complex.exists_differentiableOn_forall_eval_map_eval_eq_zero_iff_eq_of_derivative_ne_zero_pi
    {n : ℕ} (F : Polynomial (MvPolynomial (Fin n) ℂ)) (z₀ : Fin n → ℂ) (w₀ : ℂ)
    (h₀ : (F.map (MvPolynomial.eval z₀)).eval w₀ = 0)
    (hd : ((Polynomial.derivative F).map (MvPolynomial.eval z₀)).eval w₀ ≠ 0) :
    ∃ (r ρ : ℝ) (φ : (Fin n → ℂ) → ℂ), 0 < r ∧ 0 < ρ ∧ φ z₀ = w₀ ∧
      DifferentiableOn ℂ φ (Metric.ball z₀ r) ∧ ContDiffOn ℂ ⊤ φ (Metric.ball z₀ r) ∧
      (∀ z ∈ Metric.ball z₀ r, φ z ∈ Metric.ball w₀ ρ ∧ (F.map (MvPolynomial.eval z)).eval (φ z) = 0) ∧
      (∀ z ∈ Metric.ball z₀ r, ∀ w ∈ Metric.ball w₀ ρ, (F.map (MvPolynomial.eval z)).eval w = 0 → w = φ z) := by p2m_exact_reverting @_root_.P2MW.S_Complex_exists_differentiableOn_forall_eval_map_eval_eq_zero_iff_eq_of_derivative_ne_zero_pi.solution

end
