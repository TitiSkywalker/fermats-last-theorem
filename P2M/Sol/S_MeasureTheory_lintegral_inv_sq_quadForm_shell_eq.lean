import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Integral.Gamma
import Mathlib.MeasureTheory.Integral.Pi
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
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
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_lintegral_inv_sq_quadForm_shell_eq

set_option autoImplicit false

open MeasureTheory

noncomputable section

namespace ShellIntegral

open Real Set

def F (v : ℝ) : ENNReal := (Set.Icc (1 : ℝ) (Real.exp 2)).indicator (fun v => (ENNReal.ofReal (v ^ 2))⁻¹) v

theorem measurable_F : Measurable F := by
  unfold F
  exact (Measurable.ennreal_ofReal (measurable_id.pow_const 2)).inv.indicator measurableSet_Icc

def f (v : ℝ) : ℝ := (Set.Icc (1 : ℝ) (Real.exp 2)).indicator (fun v => (v ^ 2)⁻¹) v

theorem F_eq_ofReal_f (v : ℝ) : F v = ENNReal.ofReal (f v) := by
  unfold F f
  by_cases hv : v ∈ Set.Icc (1 : ℝ) (Real.exp 2)
  · rw [Set.indicator_of_mem hv, Set.indicator_of_mem hv, ENNReal.ofReal_inv_of_pos]
    exact pow_pos (lt_of_lt_of_le one_pos hv.1) 2
  · rw [Set.indicator_of_notMem hv, Set.indicator_of_notMem hv, ENNReal.ofReal_zero]

theorem f_nonneg (v : ℝ) : 0 ≤ f v := by
  unfold f
  exact Set.indicator_nonneg (fun _ _ => inv_nonneg.2 (sq_nonneg _)) v

theorem exp_two_eq_sq : Real.exp 2 = Real.exp 1 ^ 2 := by
  rw [← Real.exp_nat_mul]; norm_num

abbrev E4 : Type := EuclideanSpace ℝ (Fin 4)

theorem volume_ball_E4 : (volume (Metric.ball (0 : E4) 1)).toReal = Real.pi ^ 2 / 2 := by
  rw [EuclideanSpace.volume_ball]
  simp only [Fintype.card_fin, ENNReal.ofReal_one, one_pow, one_mul]
  have hG : Real.Gamma ((4 : ℕ) / 2 + 1 : ℝ) = 2 := by
    rw [show ((4 : ℕ) / 2 + 1 : ℝ) = (2 : ℕ) + 1 by norm_num, Real.Gamma_nat_eq_factorial]
    norm_num
  rw [hG, show Real.sqrt Real.pi ^ 4 = Real.pi ^ 2 by
    rw [show (4 : ℕ) = 2 * 2 by norm_num, pow_mul, Real.sq_sqrt Real.pi_pos.le]]
  rw [ENNReal.toReal_ofReal (by positivity)]

theorem profile_eqOn : Set.EqOn (fun y : ℝ => y ^ (4 - 1) • f (y ^ 2))
    (fun y => (Set.Icc (1 : ℝ) (Real.exp 1)).indicator (fun y => y⁻¹) y) (Set.Ioi 0) := by
  intro y hy
  have hy0 : 0 < y := hy
  simp only [f, smul_eq_mul]
  by_cases hmem : y ∈ Set.Icc (1 : ℝ) (Real.exp 1)
  · have h2 : y ^ 2 ∈ Set.Icc (1 : ℝ) (Real.exp 2) := by
      rw [exp_two_eq_sq]
      exact ⟨by nlinarith [hmem.1], pow_le_pow_left₀ hy0.le hmem.2 2⟩
    rw [Set.indicator_of_mem h2, Set.indicator_of_mem hmem]
    field_simp
  · have h2 : y ^ 2 ∉ Set.Icc (1 : ℝ) (Real.exp 2) := by
      intro h2
      apply hmem
      rw [exp_two_eq_sq] at h2
      refine ⟨?_, ?_⟩
      · exact (pow_le_pow_iff_left₀ zero_le_one hy0.le two_ne_zero).1 (by simpa using h2.1)
      · exact (pow_le_pow_iff_left₀ hy0.le (Real.exp_pos 1).le two_ne_zero).1 h2.2
    rw [Set.indicator_of_notMem h2, Set.indicator_of_notMem hmem, mul_zero]

theorem one_le_exp_one : (1 : ℝ) ≤ Real.exp 1 := by
  have := Real.add_one_le_exp (1 : ℝ); linarith

theorem integral_profile : ∫ y in Set.Ioi (0 : ℝ), y ^ (4 - 1) • f (y ^ 2) = 1 := by
  rw [setIntegral_congr_fun measurableSet_Ioi profile_eqOn, setIntegral_indicator measurableSet_Icc,
    show Set.Ioi (0 : ℝ) ∩ Set.Icc 1 (Real.exp 1) = Set.Icc 1 (Real.exp 1) from
      Set.inter_eq_right.2 fun y hy => lt_of_lt_of_le one_pos hy.1,
    integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le one_le_exp_one,
    integral_inv_of_pos one_pos (Real.exp_pos 1), div_one, Real.log_exp]

theorem integrableOn_profile : IntegrableOn (fun y : ℝ => y ^ (4 - 1) • f (y ^ 2)) (Set.Ioi 0) := by
  refine IntegrableOn.congr_fun ?_ profile_eqOn.symm measurableSet_Ioi
  refine Integrable.integrableOn ?_
  rw [integrable_indicator_iff measurableSet_Icc]
  exact (continuousOn_inv₀.mono fun y hy => (lt_of_lt_of_le one_pos hy.1).ne').integrableOn_Icc

theorem integral_radial : ∫ x : E4, f (‖x‖ ^ 2) = 2 * Real.pi ^ 2 := by
  have h := MeasureTheory.integral_fun_norm_addHaar (volume : Measure E4) (fun r => f (r ^ 2))
  rw [h, finrank_euclideanSpace, Fintype.card_fin, integral_profile, Measure.real, volume_ball_E4]
  simp only [smul_eq_mul, nsmul_eq_mul]
  ring

theorem integrable_radial : Integrable (fun x : E4 => f (‖x‖ ^ 2)) := by
  have h := (MeasureTheory.integrable_fun_norm_addHaar (volume : Measure E4) (f := fun r => f (r ^ 2))).2
  exact h (by rw [finrank_euclideanSpace, Fintype.card_fin]; exact integrableOn_profile)

theorem lintegral_radial : ∫⁻ x : E4, F (‖x‖ ^ 2) = ENNReal.ofReal (2 * Real.pi ^ 2) := by
  have : (fun x : E4 => F (‖x‖ ^ 2)) = fun x => ENNReal.ofReal (f (‖x‖ ^ 2)) := by
    funext x; exact F_eq_ofReal_f _
  rw [this, ← ofReal_integral_eq_lintegral_ofReal integrable_radial (ae_of_all _ fun x => f_nonneg _),
    integral_radial]

def H (b : Fin 4 → ℝ) : ENNReal := F (∑ i, b i ^ 2)

theorem measurable_H : Measurable H :=
  measurable_F.comp (by fun_prop)

theorem lintegral_H : ∫⁻ b : Fin 4 → ℝ, H b = ENNReal.ofReal (2 * Real.pi ^ 2) := by
  have hmp := PiLp.volume_preserving_ofLp (Fin 4)
  rw [← hmp.lintegral_comp measurable_H, ← lintegral_radial]
  refine lintegral_congr fun x => ?_
  simp only [H]
  congr 1
  rw [EuclideanSpace.norm_sq_eq]
  simp [Real.norm_eq_abs, sq_abs]

end ShellIntegral

end

open ShellIntegral in
theorem solution
    (c : ℝ) (hc : c < 0) :
    ∫⁻ a in {a : Fin 4 → ℝ | a 0 ^ 2 + a 1 ^ 2 - c * (a 2 ^ 2 + a 3 ^ 2) ∈ Set.Icc (1 : ℝ) (Real.exp 2)},
        (ENNReal.ofReal ((a 0 ^ 2 + a 1 ^ 2 - c * (a 2 ^ 2 + a 3 ^ 2)) ^ 2))⁻¹ =
      ENNReal.ofReal (2 * Real.pi ^ 2 / |c|) := by
  classical

  set k : ℝ := Real.sqrt (-c) with hk
  have hkpos : 0 < k := Real.sqrt_pos.2 (by linarith)
  have hk2 : k ^ 2 = -c := Real.sq_sqrt (by linarith)
  set d : Fin 4 → ℝ := ![1, 1, k, k] with hd
  set L : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal d with hL
  have hdetL : L.det = -c := by
    rw [hL, Matrix.det_diagonal, hd]
    simp [Fin.prod_univ_four]
    rw [← sq, hk2]
  have hdetL0 : L.det ≠ 0 := by rw [hdetL]; linarith

  have hν : ∀ a : Fin 4 → ℝ, ∑ i, (Matrix.toLin' L a) i ^ 2 = a 0 ^ 2 + a 1 ^ 2 - c * (a 2 ^ 2 + a 3 ^ 2) := by
    intro a
    simp only [Matrix.toLin'_apply, hL, Matrix.mulVec_diagonal, hd, Fin.sum_univ_four]
    simp
    rw [show k * a 2 = k * a 2 from rfl]
    nlinarith [hk2]
  have hint : (fun a : Fin 4 → ℝ => {a : Fin 4 → ℝ | a 0 ^ 2 + a 1 ^ 2 - c * (a 2 ^ 2 + a 3 ^ 2) ∈
        Set.Icc (1 : ℝ) (Real.exp 2)}.indicator
        (fun a => (ENNReal.ofReal ((a 0 ^ 2 + a 1 ^ 2 - c * (a 2 ^ 2 + a 3 ^ 2)) ^ 2))⁻¹) a) =
      fun a => H (Matrix.toLin' L a) := by
    funext a
    simp only [H, F, hν a, Set.indicator_apply, Set.mem_setOf_eq]
  have hSm : MeasurableSet {a : Fin 4 → ℝ | a 0 ^ 2 + a 1 ^ 2 - c * (a 2 ^ 2 + a 3 ^ 2) ∈ Set.Icc (1 : ℝ) (Real.exp 2)} :=
    measurableSet_Icc.preimage (by fun_prop)
  rw [← lintegral_indicator hSm, hint,
    ← lintegral_map measurable_H (Matrix.toLin' L).continuous_of_finiteDimensional.measurable,
    Real.map_matrix_volume_pi_eq_smul_volume_pi hdetL0, lintegral_smul_measure, lintegral_H, hdetL,
    abs_inv, abs_neg, smul_eq_mul, ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  field_simp

end S_MeasureTheory_lintegral_inv_sq_quadForm_shell_eq
end P2MW

-- merged from Theorems/Thm_MeasureTheory_lintegral_inv_sq_quadForm_shell_eq.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.lintegral_inv_sq_quadForm_shell_eq
    (c : ℝ) (hc : c < 0) :
    ∫⁻ a in {a : Fin 4 → ℝ | a 0 ^ 2 + a 1 ^ 2 - c * (a 2 ^ 2 + a 3 ^ 2) ∈ Set.Icc (1 : ℝ) (Real.exp 2)},
        (ENNReal.ofReal ((a 0 ^ 2 + a 1 ^ 2 - c * (a 2 ^ 2 + a 3 ^ 2)) ^ 2))⁻¹ =
      ENNReal.ofReal (2 * Real.pi ^ 2 / |c|) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_lintegral_inv_sq_quadForm_shell_eq.solution

end
