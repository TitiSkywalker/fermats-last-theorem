import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Galois.IsFundamentalgroup
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Galois.Topology
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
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
import Mathlib.Order.Completion
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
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
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_contDiffOn_one_of_differentiableOn_pi

set_option autoImplicit false

open Complex Metric Topology Filter Set

namespace BenchNOsgood

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]
variable {f : (Fin n → ℂ) → E} {U : Set (Fin n → ℂ)}

def ev (n : ℕ) (i : Fin n) : Fin n → ℂ := Pi.single i 1

theorem norm_smul_ev (t : ℂ) (i : Fin n) : ‖t • ev n i‖ = ‖t‖ := by
  rw [norm_smul, ev, Pi.norm_single, norm_one, mul_one]

theorem add_smul_ev_mem_ball {z₀ z : Fin n → ℂ} {R r : ℝ} (hrR : 2 * r ≤ R) (hz : z ∈ ball z₀ r)
    {t : ℂ} (ht : ‖t‖ ≤ r) (i : Fin n) : z + t • ev n i ∈ ball z₀ R := by
  rw [mem_ball] at hz ⊢
  calc dist (z + t • ev n i) z₀ ≤ dist (z + t • ev n i) z + dist z z₀ := dist_triangle _ _ _
    _ = ‖t • ev n i‖ + dist z z₀ := by rw [dist_eq_norm, add_sub_cancel_left]
    _ = ‖t‖ + dist z z₀ := by rw [norm_smul_ev]
    _ < R := by linarith

theorem differentiableOn_slice (hU : IsOpen U) (hf : DifferentiableOn ℂ f U) {z : Fin n → ℂ} (i : Fin n)
    {s : Set ℂ} (hs : ∀ t ∈ s, z + t • ev n i ∈ U) :
    DifferentiableOn ℂ (fun t : ℂ => f (z + t • ev n i)) s := by
  intro t ht
  have h1 : DifferentiableAt ℂ f (z + t • ev n i) := hf.differentiableAt (hU.mem_nhds (hs t ht))
  have h2 : DifferentiableAt ℂ (fun t : ℂ => z + t • ev n i) t :=
    (differentiableAt_const z).add (differentiableAt_id.smul_const (ev n i))
  exact (h1.comp t h2).differentiableWithinAt

theorem deriv_slice (hU : IsOpen U) (hf : DifferentiableOn ℂ f U) {z : Fin n → ℂ} (hz : z ∈ U) (i : Fin n) :
    deriv (fun t : ℂ => f (z + t • ev n i)) 0 = fderiv ℂ f z (ev n i) := by
  have h1 : HasFDerivAt f (fderiv ℂ f z) (z + (0 : ℂ) • ev n i) := by
    rw [zero_smul, add_zero]
    exact (hf.differentiableAt (hU.mem_nhds hz)).hasFDerivAt
  have h2 : HasDerivAt (fun t : ℂ => z + t • ev n i) (ev n i) 0 := by
    simpa using ((hasDerivAt_id (0 : ℂ)).smul_const (ev n i)).const_add z
  exact (h1.comp_hasDerivAt (0 : ℂ) h2).deriv

theorem fderiv_apply_ev_eq_circleIntegral (hU : IsOpen U) (hf : DifferentiableOn ℂ f U)
    {z₀ z : Fin n → ℂ} {R r : ℝ} (hr0 : 0 < r) (hRU : ball z₀ R ⊆ U) (hrR : 2 * r ≤ R)
    (hz : z ∈ ball z₀ r) (i : Fin n) :
    fderiv ℂ f z (ev n i) =
      (2 * Real.pi * I)⁻¹ • ∮ ζ in C(0, r), (1 / (ζ - 0) ^ 2) • f (z + ζ • ev n i) := by
  have hmaps : ∀ t ∈ closedBall (0 : ℂ) r, z + t • ev n i ∈ U := fun t ht =>
    hRU (add_smul_ev_mem_ball hrR hz (by simpa [mem_closedBall, dist_zero_right] using ht) i)
  have hzU : z ∈ U := by
    have := hmaps 0 (mem_closedBall_self hr0.le)
    rwa [zero_smul, add_zero] at this
  have key := (differentiableOn_slice hU hf i hmaps).deriv_eq_smul_circleIntegral hr0
  rw [deriv_slice hU hf hzU i] at key
  rw [key, smul_smul, inv_mul_cancel₀ two_pi_I_ne_zero, one_smul]

theorem continuousOn_fderiv_apply_ev (hU : IsOpen U) (hf : DifferentiableOn ℂ f U) (i : Fin n) :
    ContinuousOn (fun z => fderiv ℂ f z (ev n i)) U := by
  intro z₀ hz₀
  apply ContinuousAt.continuousWithinAt
  obtain ⟨R, hR0, hRU⟩ := Metric.isOpen_iff.mp hU z₀ hz₀
  set r : ℝ := R / 2 with hr
  have hr0 : 0 < r := by rw [hr]; linarith
  have hrR : 2 * r ≤ R := by rw [hr]; linarith

  have hF : Continuous (fun p : ↥(ball z₀ r) × ℝ =>
      deriv (circleMap 0 r) p.2 • ((1 / (circleMap 0 r p.2 - 0) ^ 2) • f ((p.1 : Fin n → ℂ) + circleMap 0 r p.2 • ev n i))) := by
    have h1 : Continuous (fun p : ↥(ball z₀ r) × ℝ => deriv (circleMap 0 r) p.2) := by
      simp_rw [deriv_circleMap]
      exact ((continuous_circleMap 0 r).comp continuous_snd).mul continuous_const
    have h2 : Continuous (fun p : ↥(ball z₀ r) × ℝ => (1 / (circleMap 0 r p.2 - 0) ^ 2)) := by
      refine continuous_const.div ((((continuous_circleMap 0 r).comp continuous_snd).sub continuous_const).pow 2)
        (fun p => ?_)
      exact pow_ne_zero _ (sub_ne_zero.mpr (circleMap_ne_center hr0.ne'))
    have h3 : Continuous (fun p : ↥(ball z₀ r) × ℝ => f ((p.1 : Fin n → ℂ) + circleMap 0 r p.2 • ev n i)) := by
      refine hf.continuousOn.comp_continuous
        ((continuous_subtype_val.comp continuous_fst).add (((continuous_circleMap 0 r).comp continuous_snd).smul
          continuous_const)) (fun p => ?_)
      refine hRU (add_smul_ev_mem_ball hrR p.1.2 ?_ i)
      rw [norm_circleMap_zero]
      exact le_of_eq (abs_of_pos hr0)
    exact h1.smul (h2.smul h3)
  have hI : Continuous (fun x : ↥(ball z₀ r) =>
      (2 * Real.pi * I)⁻¹ • ∮ ζ in C(0, r), (1 / (ζ - 0) ^ 2) • f ((x : Fin n → ℂ) + ζ • ev n i)) := by
    have := intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (μ := MeasureTheory.volume)
      (f := fun (x : ↥(ball z₀ r)) (θ : ℝ) =>
        deriv (circleMap 0 r) θ • ((1 / (circleMap 0 r θ - 0) ^ 2) • f ((x : Fin n → ℂ) + circleMap 0 r θ • ev n i)))
      hF 0 (2 * Real.pi)
    exact this.const_smul _
  have hcont : ContinuousOn (fun z : Fin n → ℂ =>
      (2 * Real.pi * I)⁻¹ • ∮ ζ in C(0, r), (1 / (ζ - 0) ^ 2) • f (z + ζ • ev n i)) (ball z₀ r) := by
    rw [continuousOn_iff_continuous_restrict]
    exact hI
  have heq : EqOn (fun z => fderiv ℂ f z (ev n i))
      (fun z : Fin n → ℂ => (2 * Real.pi * I)⁻¹ • ∮ ζ in C(0, r), (1 / (ζ - 0) ^ 2) • f (z + ζ • ev n i)) (ball z₀ r) :=
    fun z hz => fderiv_apply_ev_eq_circleIntegral hU hf hr0 hRU hrR hz i
  exact (hcont.congr heq).continuousAt (isOpen_ball.mem_nhds (mem_ball_self hr0))

theorem fderiv_eq_sum (z : Fin n → ℂ) :
    fderiv ℂ f z = ∑ i, ContinuousLinearMap.smulRightL ℂ (Fin n → ℂ) E (ContinuousLinearMap.proj i)
      (fderiv ℂ f z (ev n i)) := by
  ext v
  rw [ContinuousLinearMap.sum_apply]
  conv_lhs => rw [pi_eq_sum_univ' v]
  rw [map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [ContinuousLinearMap.smulRight_apply, map_smul, ev]

theorem main (hU : IsOpen U) (hf : DifferentiableOn ℂ f U) : ContDiffOn ℂ 1 f U := by
  have hcont : ContinuousOn (fderiv ℂ f) U := by
    have h : ContinuousOn (fun z => ∑ i, ContinuousLinearMap.smulRightL ℂ (Fin n → ℂ) E
        (ContinuousLinearMap.proj i) (fderiv ℂ f z (ev n i))) U :=
      continuousOn_finsetSum _ fun i _ =>
        (ContinuousLinearMap.smulRightL ℂ (Fin n → ℂ) E (ContinuousLinearMap.proj i)).continuous.comp_continuousOn
          (continuousOn_fderiv_apply_ev hU hf i)
    exact h.congr fun z _ => fderiv_eq_sum z
  rw [show (1 : WithTop ℕ∞) = 0 + 1 from (zero_add 1).symm, contDiffOn_succ_iff_fderiv_of_isOpen hU]
  exact ⟨hf, fun h => absurd h (by simp), contDiffOn_zero.mpr hcont⟩

end BenchNOsgood

theorem solution {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    [CompleteSpace E] {f : (Fin n → ℂ) → E} {U : Set (Fin n → ℂ)} (hU : IsOpen U)
    (hf : DifferentiableOn ℂ f U) : ContDiffOn ℂ 1 f U :=
  BenchNOsgood.main hU hf

end S_Complex_contDiffOn_one_of_differentiableOn_pi
end P2MW

-- merged from Theorems/Thm_Complex_contDiffOn_one_of_differentiableOn_pi.lean
section
set_option autoImplicit false

theorem Complex.contDiffOn_one_of_differentiableOn_pi {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    [CompleteSpace E] {f : (Fin n → ℂ) → E} {U : Set (Fin n → ℂ)} (hU : IsOpen U)
    (hf : DifferentiableOn ℂ f U) : ContDiffOn ℂ 1 f U := by p2m_exact_reverting @_root_.P2MW.S_Complex_contDiffOn_one_of_differentiableOn_pi.solution

end
