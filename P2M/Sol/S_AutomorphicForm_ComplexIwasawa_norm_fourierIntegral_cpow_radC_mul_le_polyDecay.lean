import Definitions.Def_AutomorphicForm_ComplexIwasawa
import Mathlib.Analysis.Fourier.FourierTransformDeriv
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Order
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.Category.PartOrdEmb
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.ProperAction.Basic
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
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Matrix.DMatrix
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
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
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util
namespace P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay

set_option autoImplicit false

set_option autoImplicit false

noncomputable section

open ComplexConjugate
open scoped ContDiff

namespace M4aP3C
namespace CplxIwasawa

variable (g : Matrix (Fin 2) (Fin 2) ℂ)

def botP (z : ℂ) : ℂ := g 0 0 + z * g 1 0

def botQ (z : ℂ) : ℂ := g 0 1 + z * g 1 1

def botNormSqC : ℝ := Complex.normSq (g 1 0) + Complex.normSq (g 1 1)

def centerC : ℂ := -(conj (g 1 0) * g 0 0 + conj (g 1 1) * g 0 1) / (botNormSqC g : ℂ)

def radC (z : ℂ) : ℝ := Real.sqrt (Complex.normSq (botP g z) + Complex.normSq (botQ g z))

def kC (z : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![conj (botQ g z) / (radC g z : ℂ), -conj (botP g z) / (radC g z : ℂ);
     botP g z / (radC g z : ℂ), botQ g z / (radC g z : ℂ)]

def borelC (z : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![-g.det / (radC g z : ℂ),
     (g 1 0 * conj (botP g z) + g 1 1 * conj (botQ g z)) / (radC g z : ℂ);
     0, (radC g z : ℂ)]

variable {g}

theorem radC_sq (g : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) :
    radC g z ^ 2 = Complex.normSq (botP g z) + Complex.normSq (botQ g z) := by
  rw [radC, Real.sq_sqrt (add_nonneg (Complex.normSq_nonneg _) (Complex.normSq_nonneg _))]

theorem botNormSqC_pos (hg : g.det ≠ 0) : 0 < botNormSqC g := by
  rw [botNormSqC]
  rcases (add_nonneg (Complex.normSq_nonneg (g 1 0)) (Complex.normSq_nonneg (g 1 1))).lt_or_eq
    with h | h
  · exact h
  · exfalso
    have hc : Complex.normSq (g 1 0) = 0 := by
      nlinarith [Complex.normSq_nonneg (g 1 0), Complex.normSq_nonneg (g 1 1)]
    have hd : Complex.normSq (g 1 1) = 0 := by
      nlinarith [Complex.normSq_nonneg (g 1 0), Complex.normSq_nonneg (g 1 1)]
    apply hg
    rw [Matrix.det_fin_two, Complex.normSq_eq_zero.1 hc, Complex.normSq_eq_zero.1 hd,
      mul_zero, mul_zero, sub_zero]

theorem radC_sq_eq (hg : g.det ≠ 0) (z : ℂ) :
    radC g z ^ 2 = botNormSqC g * Complex.normSq (z - centerC g)
      + Complex.normSq g.det / botNormSqC g := by
  have hA : botNormSqC g ≠ 0 := (botNormSqC_pos hg).ne'
  have hAc : (botNormSqC g : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hA
  have hz : z - centerC g = ((botNormSqC g : ℂ) * z + ((starRingEnd ℂ) (g 1 0) * g 0 0
      + (starRingEnd ℂ) (g 1 1) * g 0 1)) / (botNormSqC g : ℂ) := by
    rw [centerC]
    field_simp
    try ring
  rw [radC_sq, hz, Complex.normSq_div, Complex.normSq_ofReal, Matrix.det_fin_two]
  field_simp
  simp only [botP, botQ, botNormSqC, Complex.normSq_apply, Complex.add_re, Complex.add_im,
    Complex.mul_re, Complex.mul_im, Complex.sub_re, Complex.sub_im, Complex.ofReal_re,
    Complex.ofReal_im, Complex.conj_re, Complex.conj_im]
  ring

theorem radC_pos (hg : g.det ≠ 0) (z : ℂ) : 0 < radC g z := by
  rw [radC]
  apply Real.sqrt_pos.2
  rcases (add_nonneg (Complex.normSq_nonneg (botP g z)) (Complex.normSq_nonneg (botQ g z))).lt_or_eq
    with h | h
  · exact h
  · exfalso
    have hP : Complex.normSq (botP g z) = 0 := by
      nlinarith [Complex.normSq_nonneg (botP g z), Complex.normSq_nonneg (botQ g z)]
    have hQ : Complex.normSq (botQ g z) = 0 := by
      nlinarith [Complex.normSq_nonneg (botP g z), Complex.normSq_nonneg (botQ g z)]
    have hP0 := Complex.normSq_eq_zero.1 hP
    have hQ0 := Complex.normSq_eq_zero.1 hQ
    rw [botP] at hP0
    rw [botQ] at hQ0
    apply hg
    rw [Matrix.det_fin_two]
    have ha : g 0 0 = -(z * g 1 0) := by linear_combination hP0
    have hb : g 0 1 = -(z * g 1 1) := by linear_combination hQ0
    rw [ha, hb]
    ring

theorem norm_det_div_sqrt_le_radC (hg : g.det ≠ 0) (z : ℂ) :
    ‖g.det‖ / Real.sqrt (botNormSqC g) ≤ radC g z := by
  have hA := botNormSqC_pos hg
  have hd : 0 ≤ ‖g.det‖ / Real.sqrt (botNormSqC g) := by positivity
  have hsq : (‖g.det‖ / Real.sqrt (botNormSqC g)) ^ 2 ≤ radC g z ^ 2 := by
    rw [div_pow, Real.sq_sqrt hA.le, Complex.sq_norm, radC_sq_eq hg z]
    have h2 : 0 ≤ botNormSqC g * Complex.normSq (z - centerC g) :=
      mul_nonneg (botNormSqC_pos hg).le (Complex.normSq_nonneg _)
    linarith
  calc ‖g.det‖ / Real.sqrt (botNormSqC g)
      = Real.sqrt ((‖g.det‖ / Real.sqrt (botNormSqC g)) ^ 2) := (Real.sqrt_sq hd).symm
    _ ≤ Real.sqrt (radC g z ^ 2) := Real.sqrt_le_sqrt hsq
    _ = radC g z := Real.sqrt_sq (radC_pos hg z).le

theorem kC_mul_conjTranspose (hg : g.det ≠ 0) (z : ℂ) :
    kC g z * (kC g z).conjTranspose = 1 := by
  have hr : (radC g z : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (radC_pos hg z).ne'
  have key : botP g z * (starRingEnd ℂ) (botP g z) + botQ g z * (starRingEnd ℂ) (botQ g z)
      = (radC g z : ℂ) * (radC g z : ℂ) := by
    rw [Complex.mul_conj, Complex.mul_conj, ← Complex.ofReal_add, ← Complex.ofReal_mul]
    norm_cast
    rw [← pow_two]
    linarith [radC_sq g z]
  rw [kC, Matrix.one_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Matrix.conjTranspose_apply, Fin.sum_univ_two, map_div₀, map_neg,
      Complex.conj_ofReal] <;>
    (try field_simp) <;>
    first
    | linear_combination key
    | ring

theorem conjTranspose_mul_kC (hg : g.det ≠ 0) (z : ℂ) :
    (kC g z).conjTranspose * kC g z = 1 := by
  have hr : (radC g z : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (radC_pos hg z).ne'
  have key : botP g z * (starRingEnd ℂ) (botP g z) + botQ g z * (starRingEnd ℂ) (botQ g z)
      = (radC g z : ℂ) * (radC g z : ℂ) := by
    rw [Complex.mul_conj, Complex.mul_conj, ← Complex.ofReal_add, ← Complex.ofReal_mul]
    norm_cast
    rw [← pow_two]
    linarith [radC_sq g z]
  rw [kC, Matrix.one_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Matrix.conjTranspose_apply, Fin.sum_univ_two, map_div₀, map_neg,
      Complex.conj_ofReal] <;>
    (try field_simp) <;>
    first
    | linear_combination key
    | ring

theorem det_borelC (hg : g.det ≠ 0) (z : ℂ) : (borelC g z).det = -g.det := by
  have hr : (radC g z : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (radC_pos hg z).ne'
  rw [borelC, Matrix.det_fin_two_of, mul_zero, sub_zero, div_mul_cancel₀ _ hr]

theorem contDiff_radC (hg : g.det ≠ 0) : ContDiff ℝ ∞ (radC g) := by
  have hnormSq : ContDiff ℝ ∞ Complex.normSq := by
    have h : (Complex.normSq : ℂ → ℝ) = fun z => z.re * z.re + z.im * z.im := by
      funext w
      exact Complex.normSq_apply w
    rw [h]
    exact (Complex.reCLM.contDiff.mul Complex.reCLM.contDiff).add
      (Complex.imCLM.contDiff.mul Complex.imCLM.contDiff)
  have hP : ContDiff ℝ ∞ (botP g) := by
    unfold botP
    exact contDiff_const.add (contDiff_id.mul contDiff_const)
  have hQ : ContDiff ℝ ∞ (botQ g) := by
    unfold botQ
    exact contDiff_const.add (contDiff_id.mul contDiff_const)
  have hinner : ContDiff ℝ ∞ (fun z => Complex.normSq (botP g z) + Complex.normSq (botQ g z)) :=
    (hnormSq.comp hP).add (hnormSq.comp hQ)
  rw [contDiff_iff_contDiffAt]
  intro z
  have hpos : Complex.normSq (botP g z) + Complex.normSq (botQ g z) ≠ 0 := by
    rw [← radC_sq g z]
    exact (pow_pos (radC_pos hg z) 2).ne'
  have h := (Real.contDiffAt_sqrt hpos).comp z hinner.contDiffAt
  simp [radC, Function.comp_def] at h
  exact h

def kCGL (hg : g.det ≠ 0) (z : ℂ) : GL (Fin 2) ℂ :=
  ⟨kC g z, (kC g z).conjTranspose, kC_mul_conjTranspose hg z, conjTranspose_mul_kC hg z⟩

@[scoped simp] theorem coe_kCGL (hg : g.det ≠ 0) (z : ℂ) :
    ((kCGL hg z : GL (Fin 2) ℂ) : Matrix (Fin 2) (Fin 2) ℂ) = kC g z := rfl

def borelCGL (hg : g.det ≠ 0) (z : ℂ) : GL (Fin 2) ℂ :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero (borelC g z)
    (by rw [det_borelC hg z]; exact neg_ne_zero.2 hg)

@[scoped simp] theorem coe_borelCGL (hg : g.det ≠ 0) (z : ℂ) :
    ((borelCGL hg z : GL (Fin 2) ℂ) : Matrix (Fin 2) (Fin 2) ℂ) = borelC g z := rfl

end M4aP3C.CplxIwasawa
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxIwasawa"
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C"

end
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxIwasawa"

noncomputable section

namespace M4aP3C
namespace CplxSmooth

open scoped ContDiff Nat

open M4aP3C.CplxIwasawa

variable {g : Matrix (Fin 2) (Fin 2) ℂ}

theorem iteratedDerivWithin_rpow_const {c : ℝ} (hc : 0 < c) (r : ℝ) (k : ℕ) :
    Set.EqOn (iteratedDerivWithin k (fun v : ℝ => v ^ r) (Set.Ioi c))
      (fun v => (∏ i ∈ Finset.range k, (r - i)) * v ^ (r - k)) (Set.Ioi c) := by
  induction k with
  | zero =>
    intro v hv
    simp [iteratedDerivWithin_zero]
  | succ k ih =>
    intro v hv
    have hvpos : 0 < v := hc.trans hv
    have hopen : IsOpen (Set.Ioi c) := isOpen_Ioi
    rw [iteratedDerivWithin_succ, derivWithin_of_isOpen hopen hv]
    have hev : iteratedDerivWithin k (fun v : ℝ => v ^ r) (Set.Ioi c)
        =ᶠ[nhds v] fun v => (∏ i ∈ Finset.range k, (r - i)) * v ^ (r - k) := by
      filter_upwards [hopen.mem_nhds hv] with w hw
      exact ih hw
    rw [hev.deriv_eq]
    have hd : HasDerivAt (fun v : ℝ => v ^ (r - k))
        ((r - k) * v ^ (r - k - 1)) v :=
      Real.hasDerivAt_rpow_const (Or.inl hvpos.ne')
    rw [deriv_const_mul _ hd.differentiableAt, hd.deriv]
    rw [Finset.prod_range_succ]
    push_cast
    ring_nf

theorem norm_iteratedDerivWithin_rpow_neg_half_le {c : ℝ} (hc : 0 < c) (k : ℕ) {v : ℝ}
    (hv : v ∈ Set.Ioi c) :
    ‖iteratedDerivWithin k (fun v : ℝ => v ^ (-(1 : ℝ) / 2)) (Set.Ioi c) v‖
      ≤ k ! * c ^ (-(1 : ℝ) / 2 - k) := by
  have hvpos : (0 : ℝ) < v := hc.trans hv
  rw [iteratedDerivWithin_rpow_const hc (-(1 : ℝ) / 2) k hv]
  rw [Real.norm_eq_abs, abs_mul]
  have h1 : |∏ i ∈ Finset.range k, (-(1 : ℝ) / 2 - i)| ≤ (k ! : ℝ) := by
    rw [Finset.abs_prod]
    have hfac : (k ! : ℝ) = ∏ i ∈ Finset.range k, ((i : ℝ) + 1) := by
      induction k with
      | zero => simp
      | succ n ih => rw [Finset.prod_range_succ, ← ih, Nat.factorial_succ]; push_cast; ring
    rw [hfac]
    refine Finset.prod_le_prod (fun i _ => abs_nonneg _) (fun i _ => ?_)
    have hi : (0 : ℝ) ≤ i := Nat.cast_nonneg i
    have hneg : (-(1 : ℝ) / 2 - i) < 0 := by linarith
    rw [abs_of_neg hneg]
    linarith
  have h2 : |v ^ (-(1 : ℝ) / 2 - (k : ℝ))| ≤ c ^ (-(1 : ℝ) / 2 - k) := by
    rw [abs_of_nonneg (Real.rpow_nonneg hvpos.le _)]
    have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    exact Real.antitoneOn_rpow_Ioi_of_exponent_nonpos (by linarith)
      (Set.mem_Ioi.2 hc) (Set.mem_Ioi.2 hvpos) hv.le
  calc |∏ i ∈ Finset.range k, (-(1 : ℝ) / 2 - i)| * |v ^ (-(1 : ℝ) / 2 - (k : ℝ))|
      ≤ (k ! : ℝ) * c ^ (-(1 : ℝ) / 2 - k) :=
        mul_le_mul h1 h2 (abs_nonneg _) (by positivity)

def uQuad (g : Matrix (Fin 2) (Fin 2) ℂ) : ℂ → ℝ := fun w =>
  botNormSqC g * Complex.normSq (w - centerC g) + Complex.normSq g.det / botNormSqC g

theorem uQuad_eq_radC_sq (hg : g.det ≠ 0) (w : ℂ) : uQuad g w = radC g w ^ 2 :=
  (radC_sq_eq hg w).symm

theorem uQuad_ge (hg : g.det ≠ 0) (w : ℂ) :
    Complex.normSq g.det / botNormSqC g ≤ uQuad g w := by
  have h : 0 ≤ botNormSqC g * Complex.normSq (w - centerC g) :=
    mul_nonneg (botNormSqC_pos hg).le (Complex.normSq_nonneg _)
  unfold uQuad
  linarith

theorem uQuad_eq_coords (w : ℂ) :
    uQuad g w = botNormSqC g * ((w.re - (centerC g).re) ^ 2 + (w.im - (centerC g).im) ^ 2)
      + Complex.normSq g.det / botNormSqC g := by
  unfold uQuad
  rw [Complex.normSq_apply, Complex.sub_re, Complex.sub_im]
  ring

theorem hasFDerivAt_uQuad (g : Matrix (Fin 2) (Fin 2) ℂ) (w : ℂ) :
    HasFDerivAt (uQuad g)
      ((2 * botNormSqC g * (w - centerC g).re) • Complex.reCLM
        + (2 * botNormSqC g * (w - centerC g).im) • Complex.imCLM) w := by
  have hre : HasFDerivAt (fun v : ℂ => (v.re - (centerC g).re) ^ 2)
      ((2 * (w.re - (centerC g).re)) • (Complex.reCLM : ℂ →L[ℝ] ℝ)) w := by
    have h1 : HasFDerivAt (fun v : ℂ => v.re - (centerC g).re)
        (Complex.reCLM : ℂ →L[ℝ] ℝ) w :=
      (Complex.reCLM.hasFDerivAt).sub_const _
    simpa [pow_one, mul_comm, mul_assoc, smul_smul] using h1.pow 2
  have him : HasFDerivAt (fun v : ℂ => (v.im - (centerC g).im) ^ 2)
      ((2 * (w.im - (centerC g).im)) • (Complex.imCLM : ℂ →L[ℝ] ℝ)) w := by
    have h1 : HasFDerivAt (fun v : ℂ => v.im - (centerC g).im)
        (Complex.imCLM : ℂ →L[ℝ] ℝ) w :=
      (Complex.imCLM.hasFDerivAt).sub_const _
    simpa [pow_one, mul_comm, mul_assoc, smul_smul] using h1.pow 2
  have hsum := ((hre.add him).const_mul (botNormSqC g)).add_const
    (Complex.normSq g.det / botNormSqC g)
  have huq : HasFDerivAt (uQuad g)
      (botNormSqC g • ((2 * (w.re - (centerC g).re)) • (Complex.reCLM : ℂ →L[ℝ] ℝ)
        + (2 * (w.im - (centerC g).im)) • (Complex.imCLM : ℂ →L[ℝ] ℝ))) w := by
    apply hsum.congr_of_eventuallyEq
    filter_upwards with v
    rw [uQuad_eq_coords]
    simp only [Pi.add_apply]
  convert huq using 1
  ext v
  simp [ContinuousLinearMap.smul_apply, Complex.reCLM_apply, Complex.imCLM_apply,
    Complex.sub_re, Complex.sub_im]
  ring

def lamQuad (g : Matrix (Fin 2) (Fin 2) ℂ) : ℂ →L[ℝ] ℂ →L[ℝ] ℝ :=
  Complex.reCLM.smulRight ((2 * botNormSqC g) • (Complex.reCLM : ℂ →L[ℝ] ℝ))
    + Complex.imCLM.smulRight ((2 * botNormSqC g) • (Complex.imCLM : ℂ →L[ℝ] ℝ))

@[scoped simp] theorem lamQuad_apply_apply (g : Matrix (Fin 2) (Fin 2) ℂ) (v w : ℂ) :
    lamQuad g v w = 2 * botNormSqC g * v.re * w.re + 2 * botNormSqC g * v.im * w.im := by
  simp [lamQuad, ContinuousLinearMap.smulRight_apply]
  ring

theorem norm_lamQuad_apply_le (g : Matrix (Fin 2) (Fin 2) ℂ) (v : ℂ) :
    ‖lamQuad g v‖ ≤ 4 * botNormSqC g * ‖v‖ := by
  have hA : 0 ≤ botNormSqC g := by
    unfold botNormSqC
    exact add_nonneg (Complex.normSq_nonneg _) (Complex.normSq_nonneg _)
  refine ContinuousLinearMap.opNorm_le_bound _
    (mul_nonneg (mul_nonneg (by norm_num) hA) (norm_nonneg v)) fun w => ?_
  rw [lamQuad_apply_apply, Real.norm_eq_abs]
  have hre : |v.re * w.re| ≤ ‖v‖ * ‖w‖ := by
    rw [abs_mul]
    exact mul_le_mul (Complex.abs_re_le_norm v) (Complex.abs_re_le_norm w)
      (abs_nonneg _) (norm_nonneg _)
  have him : |v.im * w.im| ≤ ‖v‖ * ‖w‖ := by
    rw [abs_mul]
    exact mul_le_mul (Complex.abs_im_le_norm v) (Complex.abs_im_le_norm w)
      (abs_nonneg _) (norm_nonneg _)
  have hre' := abs_le.1 hre
  have him' := abs_le.1 him
  refine abs_le.2 ⟨?_, ?_⟩ <;>
    nlinarith [mul_le_mul_of_nonneg_left hre'.2 hA, mul_le_mul_of_nonneg_left hre'.1 hA,
      mul_le_mul_of_nonneg_left him'.2 hA, mul_le_mul_of_nonneg_left him'.1 hA]

theorem norm_lamQuad_le (g : Matrix (Fin 2) (Fin 2) ℂ) : ‖lamQuad g‖ ≤ 4 * botNormSqC g := by
  have hA : 0 ≤ botNormSqC g := by
    unfold botNormSqC
    exact add_nonneg (Complex.normSq_nonneg _) (Complex.normSq_nonneg _)
  exact ContinuousLinearMap.opNorm_le_bound _ (mul_nonneg (by norm_num) hA)
    fun v => norm_lamQuad_apply_le g v

theorem fderiv_uQuad (g : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) :
    fderiv ℝ (uQuad g) z = lamQuad g (z - centerC g) := by
  rw [(hasFDerivAt_uQuad g z).fderiv]
  ext w
  simp [ContinuousLinearMap.smul_apply, Complex.reCLM_apply, Complex.imCLM_apply,
    Complex.sub_re, Complex.sub_im]
  ring

theorem hasFDerivAt_fderiv_uQuad (g : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) :
    HasFDerivAt (fderiv ℝ (uQuad g)) (lamQuad g) z := by
  have heq : fderiv ℝ (uQuad g) = fun w => lamQuad g (w - centerC g) :=
    funext (fderiv_uQuad g)
  rw [heq]
  have hcomp := (lamQuad g).hasFDerivAt.comp z ((hasFDerivAt_id z).sub_const (centerC g))
  exact hcomp

theorem norm_iteratedFDeriv_uQuad_one (g : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) :
    ‖iteratedFDeriv ℝ 1 (uQuad g) z‖ ≤ 4 * botNormSqC g * ‖z - centerC g‖ := by
  have h1 : ‖iteratedFDeriv ℝ 1 (uQuad g) z‖
      = ‖iteratedFDeriv ℝ 0 (fderiv ℝ (uQuad g)) z‖ :=
    (norm_iteratedFDeriv_fderiv (n := 0)).symm
  rw [h1, norm_iteratedFDeriv_zero, fderiv_uQuad]
  exact norm_lamQuad_apply_le g _

theorem norm_iteratedFDeriv_uQuad_two (g : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) :
    ‖iteratedFDeriv ℝ 2 (uQuad g) z‖ ≤ 4 * botNormSqC g := by
  have h2 : ‖iteratedFDeriv ℝ 2 (uQuad g) z‖
      = ‖iteratedFDeriv ℝ 1 (fderiv ℝ (uQuad g)) z‖ :=
    (norm_iteratedFDeriv_fderiv (n := 1)).symm
  have h1 : ‖iteratedFDeriv ℝ 1 (fderiv ℝ (uQuad g)) z‖
      = ‖iteratedFDeriv ℝ 0 (fderiv ℝ (fderiv ℝ (uQuad g))) z‖ :=
    (norm_iteratedFDeriv_fderiv (n := 0)).symm
  have hfd : fderiv ℝ (fderiv ℝ (uQuad g)) z = lamQuad g :=
    (hasFDerivAt_fderiv_uQuad g z).fderiv
  rw [h2, h1, norm_iteratedFDeriv_zero, hfd]
  exact norm_lamQuad_le g

theorem norm_iteratedFDeriv_uQuad_ge_three (g : Matrix (Fin 2) (Fin 2) ℂ) {i : ℕ}
    (hi : 3 ≤ i) (z : ℂ) : ‖iteratedFDeriv ℝ i (uQuad g) z‖ = 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, i = k + 3 := ⟨i - 3, by omega⟩
  have hfd2 : fderiv ℝ (fderiv ℝ (uQuad g)) = fun _ => lamQuad g :=
    funext fun w => (hasFDerivAt_fderiv_uQuad g w).fderiv
  have h3 : ‖iteratedFDeriv ℝ (k + 3) (uQuad g) z‖
      = ‖iteratedFDeriv ℝ (k + 2) (fderiv ℝ (uQuad g)) z‖ :=
    (norm_iteratedFDeriv_fderiv (n := k + 2)).symm
  have h4 : ‖iteratedFDeriv ℝ (k + 2) (fderiv ℝ (uQuad g)) z‖
      = ‖iteratedFDeriv ℝ (k + 1) (fderiv ℝ (fderiv ℝ (uQuad g))) z‖ :=
    (norm_iteratedFDeriv_fderiv (n := k + 1)).symm
  rw [h3, h4, hfd2, iteratedFDeriv_const_of_ne (by omega : k + 1 ≠ 0)]
  simp

theorem contDiff_uQuad (g : Matrix (Fin 2) (Fin 2) ℂ) : ContDiff ℝ ∞ (uQuad g) := by
  have h : uQuad g = fun w =>
      botNormSqC g * ((w.re - (centerC g).re) ^ 2 + (w.im - (centerC g).im) ^ 2)
        + Complex.normSq g.det / botNormSqC g :=
    funext fun w => uQuad_eq_coords w
  rw [h]
  exact (contDiff_const.mul (((Complex.reCLM.contDiff.sub contDiff_const).pow 2).add
    ((Complex.imCLM.contDiff.sub contDiff_const).pow 2))).add contDiff_const

theorem contDiff_inv_radC (hg : g.det ≠ 0) : ContDiff ℝ ∞ fun w => (radC g w)⁻¹ :=
  (contDiff_radC hg).inv fun z => (radC_pos hg z).ne'

theorem rpow_neg_half_eq_inv_sqrt {x : ℝ} (hx : 0 ≤ x) :
    x ^ (-(1:ℝ)/2) = (Real.sqrt x)⁻¹ := by
  rw [Real.sqrt_eq_rpow, ← Real.rpow_neg hx]
  norm_num

theorem uQuad_le (hg : g.det ≠ 0) (w : ℂ) :
    uQuad g w ≤ (botNormSqC g + Complex.normSq g.det / botNormSqC g)
      * (1 + ‖w - centerC g‖) ^ 2 := by
  have hA : (0:ℝ) < botNormSqC g := botNormSqC_pos hg
  have hM : (0:ℝ) ≤ Complex.normSq g.det / botNormSqC g :=
    div_nonneg (Complex.normSq_nonneg _) hA.le
  have hd : (0:ℝ) ≤ ‖w - centerC g‖ := norm_nonneg _
  have h1 : Complex.normSq (w - centerC g) = ‖w - centerC g‖ ^ 2 := by
    rw [Complex.sq_norm]
  unfold uQuad
  rw [h1]
  nlinarith [sq_nonneg (‖w - centerC g‖)]

theorem norm_iteratedFDeriv_uQuad_one_le (g : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) :
    ‖iteratedFDeriv ℝ 1 (uQuad g) z‖ ≤ 4 * botNormSqC g * (1 + ‖z - centerC g‖) := by
  refine (norm_iteratedFDeriv_uQuad_one g z).trans ?_
  have hA : (0:ℝ) ≤ botNormSqC g := by
    unfold botNormSqC
    exact add_nonneg (Complex.normSq_nonneg _) (Complex.normSq_nonneg _)
  exact mul_le_mul_of_nonneg_left (by linarith [norm_nonneg (z - centerC g)]) (by linarith)

def floorK (g : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  min (botNormSqC g) (Complex.normSq g.det / botNormSqC g) / 18

theorem floorK_pos (hg : g.det ≠ 0) : 0 < floorK g := by
  have hA : (0:ℝ) < botNormSqC g := botNormSqC_pos hg
  have hM : (0:ℝ) < Complex.normSq g.det / botNormSqC g :=
    div_pos (Complex.normSq_pos.2 hg) hA
  exact div_pos (lt_min hA hM) (by norm_num)

theorem floorK_mul_lt_uQuad (hg : g.det ≠ 0) (z : ℂ) {v : ℂ} (hv : v ∈ Metric.ball z 1) :
    floorK g * (1 + ‖z - centerC g‖) ^ 2 < uQuad g v := by
  have hA : (0:ℝ) < botNormSqC g := botNormSqC_pos hg
  have hM : (0:ℝ) < Complex.normSq g.det / botNormSqC g :=
    div_pos (Complex.normSq_pos.2 hg) hA
  have hmin : (0:ℝ) < min (botNormSqC g) (Complex.normSq g.det / botNormSqC g) := lt_min hA hM
  have hminA : min (botNormSqC g) (Complex.normSq g.det / botNormSqC g) ≤ botNormSqC g :=
    min_le_left _ _
  have hminM : min (botNormSqC g) (Complex.normSq g.det / botNormSqC g)
      ≤ Complex.normSq g.det / botNormSqC g := min_le_right _ _
  have hvz : ‖v - z‖ < 1 := by
    rw [← dist_eq_norm]
    exact Metric.mem_ball.1 hv
  have hnv : Complex.normSq (v - centerC g) = ‖v - centerC g‖ ^ 2 := by
    rw [Complex.sq_norm]
  have huv : uQuad g v
      = botNormSqC g * ‖v - centerC g‖ ^ 2 + Complex.normSq g.det / botNormSqC g := by
    unfold uQuad
    rw [hnv]
  have hd0 : (0:ℝ) ≤ ‖z - centerC g‖ := norm_nonneg _
  have hvc0 : (0:ℝ) ≤ ‖v - centerC g‖ := norm_nonneg _
  unfold floorK
  rcases le_total (‖z - centerC g‖) 2 with hcase | hcase
  · have h1 : (1 + ‖z - centerC g‖) ^ 2 ≤ 9 := by nlinarith
    have h2 := mul_le_mul_of_nonneg_left h1
      (le_of_lt (div_pos hmin (by norm_num : (0:ℝ) < 18)))
    have h4 : (0:ℝ) ≤ botNormSqC g * ‖v - centerC g‖ ^ 2 :=
      mul_nonneg hA.le (sq_nonneg _)
    rw [huv]
    linarith
  · have hvc : ‖z - centerC g‖ - 1 < ‖v - centerC g‖ := by
      have htri : ‖z - centerC g‖ ≤ ‖z - v‖ + ‖v - centerC g‖ := by
        calc ‖z - centerC g‖ = ‖z - v + (v - centerC g)‖ := by
              rw [show z - v + (v - centerC g) = z - centerC g from by ring]
          _ ≤ ‖z - v‖ + ‖v - centerC g‖ := norm_add_le _ _
      have hzv : ‖z - v‖ < 1 := by rwa [norm_sub_rev]
      linarith
    have hd1 : (0:ℝ) ≤ ‖z - centerC g‖ - 1 := by linarith
    have h1 : 1 + ‖z - centerC g‖ ≤ 3 * (‖z - centerC g‖ - 1) := by linarith
    have h2 : (1 + ‖z - centerC g‖) ^ 2 ≤ 9 * (‖z - centerC g‖ - 1) ^ 2 := by nlinarith
    have h4 : (‖z - centerC g‖ - 1) ^ 2 < ‖v - centerC g‖ ^ 2 := by nlinarith
    have h5 := mul_lt_mul_of_pos_left h4 hA
    rw [huv]
    nlinarith [sq_nonneg (‖z - centerC g‖ - 1), hmin.le, hM.le]

theorem exists_decay_bound_iteratedFDeriv_inv_radC (hg : g.det ≠ 0) (n : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ,
      ‖iteratedFDeriv ℝ n (fun w => (radC g w)⁻¹) z‖
        ≤ C / (1 + ‖z - centerC g‖) ^ (n + 1) := by
  have hA : (0:ℝ) < botNormSqC g := botNormSqC_pos hg
  have hK : (0:ℝ) < floorK g := floorK_pos hg
  have hM0 : (0:ℝ) < Complex.normSq g.det / botNormSqC g :=
    div_pos (Complex.normSq_pos.2 hg) hA
  have hupos : ∀ w : ℂ, (0:ℝ) < uQuad g w := fun w => lt_of_lt_of_le hM0 (uQuad_ge hg w)
  have hfac : (0:ℝ) < (n ! : ℝ) := by exact_mod_cast Nat.factorial_pos n
  have hc2 : (0:ℝ) < 4 * botNormSqC g / floorK g + 1 := by
    have h0 : (0:ℝ) ≤ 4 * botNormSqC g / floorK g := div_nonneg (by linarith) hK.le
    linarith
  have hsK : (0:ℝ) < (Real.sqrt (floorK g))⁻¹ := inv_pos.2 (Real.sqrt_pos.2 hK)
  refine ⟨(n ! : ℝ) * n ! * (4 * botNormSqC g / floorK g + 1) ^ n * (Real.sqrt (floorK g))⁻¹,
    mul_pos (mul_pos (mul_pos hfac hfac) (pow_pos hc2 n)) hsK, fun z => ?_⟩
  have hW1 : (1:ℝ) ≤ 1 + ‖z - centerC g‖ := by linarith [norm_nonneg (z - centerC g)]
  have hW0 : (0:ℝ) < 1 + ‖z - centerC g‖ := by linarith
  have hcz : (0:ℝ) < floorK g * (1 + ‖z - centerC g‖) ^ 2 := mul_pos hK (pow_pos hW0 2)
  have hball : z ∈ Metric.ball z 1 := Metric.mem_ball_self one_pos
  have hmaps : Set.MapsTo (fun w => uQuad g w / (floorK g * (1 + ‖z - centerC g‖) ^ 2))
      (Metric.ball z 1) (Set.Ioi (1:ℝ)) := fun v hv =>
    Set.mem_Ioi.2 ((one_lt_div hcz).2 (floorK_mul_lt_uQuad hg z hv))
  have hrw : (fun w => (radC g w)⁻¹)
      = fun w => (floorK g * (1 + ‖z - centerC g‖) ^ 2) ^ (-(1:ℝ)/2)
          • ((fun y : ℝ => y ^ (-(1 : ℝ) / 2)) ∘
             fun w => uQuad g w / (floorK g * (1 + ‖z - centerC g‖) ^ 2)) w := by
    funext w
    have hu := hupos w
    have h1 : radC g w = Real.sqrt (uQuad g w) := by
      rw [uQuad_eq_radC_sq hg w, Real.sqrt_sq (radC_pos hg w).le]
    have hL : (Real.sqrt (uQuad g w))⁻¹ = uQuad g w ^ (-(1:ℝ)/2) :=
      (rpow_neg_half_eq_inv_sqrt hu.le).symm
    have hne : (floorK g * (1 + ‖z - centerC g‖) ^ 2) ^ (-(1:ℝ)/2) ≠ 0 :=
      (Real.rpow_pos_of_pos hcz _).ne'
    have hR : (floorK g * (1 + ‖z - centerC g‖) ^ 2) ^ (-(1:ℝ)/2)
        * (uQuad g w / (floorK g * (1 + ‖z - centerC g‖) ^ 2)) ^ (-(1:ℝ)/2)
        = uQuad g w ^ (-(1:ℝ)/2) := by
      rw [show uQuad g w / (floorK g * (1 + ‖z - centerC g‖) ^ 2)
          = uQuad g w * (floorK g * (1 + ‖z - centerC g‖) ^ 2)⁻¹ from div_eq_mul_inv _ _,
        Real.mul_rpow hu.le (inv_nonneg.2 hcz.le), Real.inv_rpow hcz.le,
        mul_comm (uQuad g w ^ (-(1:ℝ)/2)), ← mul_assoc, mul_inv_cancel₀ hne, one_mul]
    rw [h1, hL, smul_eq_mul, Function.comp_apply, hR]
  rw [hrw]
  have hũ : ContDiff ℝ ∞ fun w => uQuad g w / (floorK g * (1 + ‖z - centerC g‖) ^ 2) :=
    (contDiff_uQuad g).div_const _
  have hũz : (1:ℝ) < uQuad g z / (floorK g * (1 + ‖z - centerC g‖) ^ 2) :=
    (one_lt_div hcz).2 (floorK_mul_lt_uQuad hg z hball)
  have hcomp_cd : ContDiffAt ℝ ∞ ((fun y : ℝ => y ^ (-(1 : ℝ) / 2)) ∘
      fun w => uQuad g w / (floorK g * (1 + ‖z - centerC g‖) ^ 2)) z :=
    (Real.contDiffAt_rpow_const_of_ne (by linarith : uQuad g z
      / (floorK g * (1 + ‖z - centerC g‖) ^ 2) ≠ 0)).comp z hũ.contDiffAt
  rw [iteratedFDeriv_const_smul_apply' (hcomp_cd.of_le (mod_cast le_top))]
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos (Real.rpow_pos_of_pos hcz _)]
  have hgOn : ContDiffOn ℝ ∞ (fun y : ℝ => y ^ (-(1 : ℝ) / 2)) (Set.Ioi (1:ℝ)) :=
    fun y hy => (Real.contDiffAt_rpow_const_of_ne
      (ne_of_gt (lt_trans one_pos (Set.mem_Ioi.1 hy)))).contDiffWithinAt
  have hC : ∀ i, i ≤ n →
      ‖iteratedFDerivWithin ℝ i (fun y : ℝ => y ^ (-(1 : ℝ) / 2)) (Set.Ioi (1:ℝ))
        ((fun w => uQuad g w / (floorK g * (1 + ‖z - centerC g‖) ^ 2)) z)‖ ≤ (n ! : ℝ) := by
    intro i hi
    rw [norm_iteratedFDerivWithin_eq_norm_iteratedDerivWithin]
    calc ‖iteratedDerivWithin i (fun y : ℝ => y ^ (-(1 : ℝ) / 2)) (Set.Ioi 1)
          ((fun w => uQuad g w / (floorK g * (1 + ‖z - centerC g‖) ^ 2)) z)‖
        ≤ i ! * (1:ℝ) ^ (-(1 : ℝ) / 2 - i) :=
          norm_iteratedDerivWithin_rpow_neg_half_le one_pos i (hmaps hball)
      _ = (i ! : ℝ) := by rw [Real.one_rpow, mul_one]
      _ ≤ (n ! : ℝ) := by exact_mod_cast Nat.factorial_le hi
  have hD : ∀ i, 1 ≤ i → i ≤ n →
      ‖iteratedFDerivWithin ℝ i
          (fun w => uQuad g w / (floorK g * (1 + ‖z - centerC g‖) ^ 2)) (Metric.ball z 1) z‖
        ≤ ((4 * botNormSqC g / floorK g + 1) / (1 + ‖z - centerC g‖)) ^ i := by
    intro i hi1 hin
    rw [iteratedFDerivWithin_of_isOpen i Metric.isOpen_ball hball]
    have hsm : (fun w => uQuad g w / (floorK g * (1 + ‖z - centerC g‖) ^ 2))
        = fun w => (floorK g * (1 + ‖z - centerC g‖) ^ 2)⁻¹ • uQuad g w := by
      funext w
      rw [smul_eq_mul, div_eq_inv_mul]
    rw [hsm, iteratedFDeriv_const_smul_apply'
      ((contDiff_uQuad g).contDiffAt.of_le (mod_cast le_top))]
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.2 hcz)]
    rcases Nat.lt_or_ge i 3 with h3 | h3
    · interval_cases i
      · have hb := norm_iteratedFDeriv_uQuad_one_le g z
        have heq : (floorK g * (1 + ‖z - centerC g‖) ^ 2)⁻¹
            * (4 * botNormSqC g * (1 + ‖z - centerC g‖))
            = 4 * botNormSqC g / floorK g * (1 + ‖z - centerC g‖)⁻¹ := by
          field_simp
        calc (floorK g * (1 + ‖z - centerC g‖) ^ 2)⁻¹ * ‖iteratedFDeriv ℝ 1 (uQuad g) z‖
            ≤ (floorK g * (1 + ‖z - centerC g‖) ^ 2)⁻¹
              * (4 * botNormSqC g * (1 + ‖z - centerC g‖)) :=
              mul_le_mul_of_nonneg_left hb (inv_pos.2 hcz).le
          _ = 4 * botNormSqC g / floorK g * (1 + ‖z - centerC g‖)⁻¹ := heq
          _ ≤ (4 * botNormSqC g / floorK g + 1) * (1 + ‖z - centerC g‖)⁻¹ :=
              mul_le_mul_of_nonneg_right (by linarith) (inv_nonneg.2 hW0.le)
          _ = ((4 * botNormSqC g / floorK g + 1) / (1 + ‖z - centerC g‖)) ^ 1 := by
              rw [pow_one, ← div_eq_mul_inv]
      · have hb := norm_iteratedFDeriv_uQuad_two g z
        have heq : (floorK g * (1 + ‖z - centerC g‖) ^ 2)⁻¹ * (4 * botNormSqC g)
            = 4 * botNormSqC g / floorK g * ((1 + ‖z - centerC g‖)⁻¹) ^ 2 := by
          field_simp
        have hX0 : (0:ℝ) ≤ 4 * botNormSqC g / floorK g := div_nonneg (by linarith) hK.le
        have hX1 : 4 * botNormSqC g / floorK g ≤ (4 * botNormSqC g / floorK g + 1) ^ 2 := by
          nlinarith
        calc (floorK g * (1 + ‖z - centerC g‖) ^ 2)⁻¹ * ‖iteratedFDeriv ℝ 2 (uQuad g) z‖
            ≤ (floorK g * (1 + ‖z - centerC g‖) ^ 2)⁻¹ * (4 * botNormSqC g) :=
              mul_le_mul_of_nonneg_left hb (inv_pos.2 hcz).le
          _ = 4 * botNormSqC g / floorK g * ((1 + ‖z - centerC g‖)⁻¹) ^ 2 := heq
          _ ≤ (4 * botNormSqC g / floorK g + 1) ^ 2 * ((1 + ‖z - centerC g‖)⁻¹) ^ 2 :=
              mul_le_mul_of_nonneg_right hX1 (sq_nonneg _)
          _ = ((4 * botNormSqC g / floorK g + 1) / (1 + ‖z - centerC g‖)) ^ 2 := by
              rw [div_pow, inv_pow, ← div_eq_mul_inv]
    · rw [norm_iteratedFDeriv_uQuad_ge_three g h3 z, mul_zero]
      exact pow_nonneg (div_nonneg hc2.le hW0.le) i
  have hcomp := norm_iteratedFDerivWithin_comp_le (𝕜 := ℝ) hgOn hũ.contDiffOn
    (mod_cast le_top) isOpen_Ioi.uniqueDiffOn Metric.isOpen_ball.uniqueDiffOn
    hmaps hball hC hD
  rw [← iteratedFDerivWithin_of_isOpen n Metric.isOpen_ball hball]
  have hczhalf : (floorK g * (1 + ‖z - centerC g‖) ^ 2) ^ (-(1:ℝ)/2)
      = (Real.sqrt (floorK g))⁻¹ * (1 + ‖z - centerC g‖)⁻¹ := by
    have h1 : floorK g * (1 + ‖z - centerC g‖) ^ 2
        = (Real.sqrt (floorK g) * (1 + ‖z - centerC g‖)) ^ 2 := by
      rw [mul_pow, Real.sq_sqrt hK.le]
    have hb0 : (0:ℝ) ≤ Real.sqrt (floorK g) * (1 + ‖z - centerC g‖) :=
      mul_nonneg (Real.sqrt_nonneg _) hW0.le
    rw [h1, rpow_neg_half_eq_inv_sqrt (sq_nonneg _), Real.sqrt_sq hb0, mul_inv]
  calc (floorK g * (1 + ‖z - centerC g‖) ^ 2) ^ (-(1:ℝ)/2)
        * ‖iteratedFDerivWithin ℝ n ((fun y : ℝ => y ^ (-(1 : ℝ) / 2)) ∘
            fun w => uQuad g w / (floorK g * (1 + ‖z - centerC g‖) ^ 2)) (Metric.ball z 1) z‖
      ≤ (floorK g * (1 + ‖z - centerC g‖) ^ 2) ^ (-(1:ℝ)/2)
        * ((n ! : ℝ) * n !
          * ((4 * botNormSqC g / floorK g + 1) / (1 + ‖z - centerC g‖)) ^ n) :=
        mul_le_mul_of_nonneg_left hcomp (Real.rpow_pos_of_pos hcz _).le
    _ = (n ! : ℝ) * n ! * (4 * botNormSqC g / floorK g + 1) ^ n * (Real.sqrt (floorK g))⁻¹
        / (1 + ‖z - centerC g‖) ^ (n + 1) := by
        rw [hczhalf, div_pow, pow_succ]
        have hsne : Real.sqrt (floorK g) ≠ 0 := (Real.sqrt_pos.2 hK).ne'
        field_simp

theorem exists_decay_bound_iteratedFDeriv_radC (hg : g.det ≠ 0) (n : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ,
      ‖iteratedFDeriv ℝ n (radC g) z‖
        ≤ C * (1 + ‖z - centerC g‖) / (1 + ‖z - centerC g‖) ^ n := by
  obtain ⟨C0, hC0, hB0⟩ := exists_decay_bound_iteratedFDeriv_inv_radC hg n
  obtain ⟨C1, hC1, hB1⟩ := exists_decay_bound_iteratedFDeriv_inv_radC hg (n - 1)
  obtain ⟨C2, hC2, hB2⟩ := exists_decay_bound_iteratedFDeriv_inv_radC hg (n - 2)
  have hA : (0:ℝ) < botNormSqC g := botNormSqC_pos hg
  have hM : (0:ℝ) ≤ Complex.normSq g.det / botNormSqC g :=
    div_nonneg (Complex.normSq_nonneg _) hA.le
  have h1p : (0:ℝ) < (botNormSqC g + Complex.normSq g.det / botNormSqC g) * C0 :=
    mul_pos (by linarith) hC0
  have h2p : (0:ℝ) < 4 * botNormSqC g * C1 := mul_pos (by linarith) hC1
  have h3p : (0:ℝ) < 4 * botNormSqC g * C2 := mul_pos (by linarith) hC2
  refine ⟨2 ^ n * ((botNormSqC g + Complex.normSq g.det / botNormSqC g) * C0
      + 4 * botNormSqC g * C1 + 4 * botNormSqC g * C2),
    mul_pos (pow_pos (by norm_num : (0:ℝ) < 2) n) (by linarith), fun z => ?_⟩
  have hW1 : (1:ℝ) ≤ 1 + ‖z - centerC g‖ := by linarith [norm_nonneg (z - centerC g)]
  have hW0 : (0:ℝ) < 1 + ‖z - centerC g‖ := by linarith
  have hrw : radC g = fun w => uQuad g w * (radC g w)⁻¹ := by
    funext w
    rw [uQuad_eq_radC_sq hg w, pow_two, mul_assoc, mul_inv_cancel₀ (radC_pos hg w).ne',
      mul_one]
  rw [hrw]
  refine (norm_iteratedFDeriv_mul_le (𝕜 := ℝ) (contDiff_uQuad g) (contDiff_inv_radC hg) z
    (mod_cast le_top)).trans ?_
  have hterm : ∀ i ∈ Finset.range (n + 1),
      (n.choose i : ℝ) * ‖iteratedFDeriv ℝ i (uQuad g) z‖
          * ‖iteratedFDeriv ℝ (n - i) (fun w => (radC g w)⁻¹) z‖
        ≤ (n.choose i : ℝ) * (((botNormSqC g + Complex.normSq g.det / botNormSqC g) * C0
            + 4 * botNormSqC g * C1 + 4 * botNormSqC g * C2)
            * (1 + ‖z - centerC g‖) / (1 + ‖z - centerC g‖) ^ n) := by
    intro i hi
    have hin : i ≤ n := Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
    have hbin : (0:ℝ) ≤ (n.choose i : ℝ) := Nat.cast_nonneg _
    rw [mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ hbin
    rcases Nat.lt_or_ge i 3 with h3 | h3
    · interval_cases i
      · have hu0 : ‖iteratedFDeriv ℝ 0 (uQuad g) z‖
            ≤ (botNormSqC g + Complex.normSq g.det / botNormSqC g)
              * (1 + ‖z - centerC g‖) ^ 2 := by
          rw [norm_iteratedFDeriv_zero, Real.norm_eq_abs,
            abs_of_pos (lt_of_lt_of_le (div_pos (Complex.normSq_pos.2 hg) hA)
              (uQuad_ge hg z))]
          exact uQuad_le hg z
        calc ‖iteratedFDeriv ℝ 0 (uQuad g) z‖
              * ‖iteratedFDeriv ℝ (n - 0) (fun w => (radC g w)⁻¹) z‖
            ≤ ((botNormSqC g + Complex.normSq g.det / botNormSqC g)
                * (1 + ‖z - centerC g‖) ^ 2) * (C0 / (1 + ‖z - centerC g‖) ^ (n + 1)) := by
              rw [Nat.sub_zero]
              exact mul_le_mul hu0 (hB0 z) (norm_nonneg _)
                (mul_nonneg (by linarith) (sq_nonneg _))
          _ = (botNormSqC g + Complex.normSq g.det / botNormSqC g) * C0
                * (1 + ‖z - centerC g‖) / (1 + ‖z - centerC g‖) ^ n := by
              rw [pow_two, pow_succ]
              field_simp
          _ ≤ ((botNormSqC g + Complex.normSq g.det / botNormSqC g) * C0
                + 4 * botNormSqC g * C1 + 4 * botNormSqC g * C2)
                * (1 + ‖z - centerC g‖) / (1 + ‖z - centerC g‖) ^ n := by
              gcongr
              linarith [h2p, h3p]
      · have hu1 := norm_iteratedFDeriv_uQuad_one_le g z
        have hn1 : 1 ≤ n := hin
        have hsub : n - 1 + 1 = n := Nat.sub_add_cancel hn1
        calc ‖iteratedFDeriv ℝ 1 (uQuad g) z‖
              * ‖iteratedFDeriv ℝ (n - 1) (fun w => (radC g w)⁻¹) z‖
            ≤ (4 * botNormSqC g * (1 + ‖z - centerC g‖))
                * (C1 / (1 + ‖z - centerC g‖) ^ (n - 1 + 1)) :=
              mul_le_mul hu1 (hB1 z) (norm_nonneg _)
                (mul_nonneg (by linarith) hW0.le)
          _ = 4 * botNormSqC g * C1
                * (1 + ‖z - centerC g‖) / (1 + ‖z - centerC g‖) ^ n := by
              rw [hsub]
              field_simp
          _ ≤ ((botNormSqC g + Complex.normSq g.det / botNormSqC g) * C0
                + 4 * botNormSqC g * C1 + 4 * botNormSqC g * C2)
                * (1 + ‖z - centerC g‖) / (1 + ‖z - centerC g‖) ^ n := by
              gcongr
              linarith [h1p, h3p]
      · have hu2 := norm_iteratedFDeriv_uQuad_two g z
        have hn2 : 2 ≤ n := hin
        have hsub : n - 2 + 1 = n - 1 := by omega
        have hsub2 : n - 1 + 1 = n := by omega
        calc ‖iteratedFDeriv ℝ 2 (uQuad g) z‖
              * ‖iteratedFDeriv ℝ (n - 2) (fun w => (radC g w)⁻¹) z‖
            ≤ (4 * botNormSqC g) * (C2 / (1 + ‖z - centerC g‖) ^ (n - 2 + 1)) :=
              mul_le_mul hu2 (hB2 z) (norm_nonneg _) (by linarith)
          _ = 4 * botNormSqC g * C2
                * (1 + ‖z - centerC g‖) / (1 + ‖z - centerC g‖) ^ n := by
              rw [hsub, show (1 + ‖z - centerC g‖) ^ n
                  = (1 + ‖z - centerC g‖) ^ (n - 1) * (1 + ‖z - centerC g‖) from by
                rw [← pow_succ, hsub2]]
              field_simp
          _ ≤ ((botNormSqC g + Complex.normSq g.det / botNormSqC g) * C0
                + 4 * botNormSqC g * C1 + 4 * botNormSqC g * C2)
                * (1 + ‖z - centerC g‖) / (1 + ‖z - centerC g‖) ^ n := by
              gcongr
              linarith [h1p, h2p]
    · rw [norm_iteratedFDeriv_uQuad_ge_three g h3 z, zero_mul]
      positivity
  calc ∑ i ∈ Finset.range (n + 1), (n.choose i : ℝ) * ‖iteratedFDeriv ℝ i (uQuad g) z‖
        * ‖iteratedFDeriv ℝ (n - i) (fun w => (radC g w)⁻¹) z‖
      ≤ ∑ i ∈ Finset.range (n + 1), (n.choose i : ℝ)
          * (((botNormSqC g + Complex.normSq g.det / botNormSqC g) * C0
            + 4 * botNormSqC g * C1 + 4 * botNormSqC g * C2)
            * (1 + ‖z - centerC g‖) / (1 + ‖z - centerC g‖) ^ n) :=
        Finset.sum_le_sum hterm
    _ = (2:ℝ) ^ n * (((botNormSqC g + Complex.normSq g.det / botNormSqC g) * C0
          + 4 * botNormSqC g * C1 + 4 * botNormSqC g * C2)
          * (1 + ‖z - centerC g‖) / (1 + ‖z - centerC g‖) ^ n) := by
        rw [← Finset.sum_mul, ← Nat.cast_sum, Nat.sum_range_choose]
        push_cast
        ring
    _ = 2 ^ n * ((botNormSqC g + Complex.normSq g.det / botNormSqC g) * C0
          + 4 * botNormSqC g * C1 + 4 * botNormSqC g * C2)
          * (1 + ‖z - centerC g‖) / (1 + ‖z - centerC g‖) ^ n := by
        ring

def conjCLM : ℂ →L[ℝ] ℂ := Complex.conjCLE.toContinuousLinearMap

@[scoped simp] theorem conjCLM_apply (w : ℂ) : conjCLM w = (starRingEnd ℂ) w := rfl

end M4aP3C.CplxSmooth
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxIwasawa P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxSmooth"
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxIwasawa"

end
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxIwasawa P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxSmooth"

set_option pp.funBinderTypes true in

noncomputable section

open MeasureTheory Real VectorFourier
open scoped FourierTransform

namespace M4aP3B
namespace FourierDecay

variable {E V W : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
  [NormedAddCommGroup W] [NormedSpace ℝ W]

theorem pow_mul_norm_fourierIntegral_le_of_coercive (L : V →L[ℝ] W →L[ℝ] ℝ)
    {μ : Measure V} [μ.IsAddHaarMeasure] {f : V → E} {n : ℕ} (hf : ContDiff ℝ n f)
    (h'f : ∀ j : ℕ, j ≤ n → Integrable (fun v => ‖iteratedFDeriv ℝ j f v‖) μ)
    {c : ℝ} (hc : 0 ≤ c) (hL : ∀ w : W, ∃ v : V, ‖v‖ ≤ 1 ∧ c * ‖w‖ ≤ ‖L v w‖) (w : W) :
    (c * ‖w‖) ^ n * ‖fourierIntegral 𝐞 μ L.toLinearMap₁₂ f w‖
      ≤ 2 ^ n * ∑ j ∈ Finset.range (n + 1), ∫ v, ‖iteratedFDeriv ℝ j f v‖ ∂μ := by
  obtain ⟨v, hv1, hvw⟩ := hL w
  have h'f' : ∀ (k j : ℕ), (k : ℕ∞) ≤ (0 : ℕ) → (j : ℕ∞) ≤ (n : ℕ) →
      Integrable (fun x => ‖x‖ ^ k * ‖iteratedFDeriv ℝ j f x‖) μ := by
    intro k j hk hj
    have hk0 : k = 0 := by exact_mod_cast (nonpos_iff_eq_zero.mp (by exact_mod_cast hk))
    subst hk0
    simpa using h'f j (by exact_mod_cast hj)
  have key := pow_mul_norm_iteratedFDeriv_fourierIntegral_le L (K := (0 : ℕ)) (N := (n : ℕ))
    (hf := hf) h'f' (k := 0) (n := n) le_rfl le_rfl v w
  rw [norm_iteratedFDeriv_zero, pow_zero, mul_one] at key
  have hsum : ∑ p ∈ Finset.range (0 + 1) ×ˢ Finset.range (n + 1),
        ∫ x, ‖x‖ ^ p.1 * ‖iteratedFDeriv ℝ p.2 f x‖ ∂μ
      = ∑ j ∈ Finset.range (n + 1), ∫ x, ‖iteratedFDeriv ℝ j f x‖ ∂μ := by
    rw [Finset.sum_product, zero_add, Finset.range_one, Finset.sum_singleton]
    simp
  rw [hsum] at key
  have hS : 0 ≤ ∑ j ∈ Finset.range (n + 1), ∫ x, ‖iteratedFDeriv ℝ j f x‖ ∂μ :=
    Finset.sum_nonneg fun j _ => integral_nonneg fun x => norm_nonneg _
  calc (c * ‖w‖) ^ n * ‖fourierIntegral 𝐞 μ L.toLinearMap₁₂ f w‖
      ≤ |L v w| ^ n * ‖fourierIntegral 𝐞 μ L.toLinearMap₁₂ f w‖ := by
        gcongr
        exact hvw.trans_eq (Real.norm_eq_abs _)
    _ ≤ ‖v‖ ^ n * (2 * 0 + 2) ^ n
          * ∑ j ∈ Finset.range (n + 1), ∫ x, ‖iteratedFDeriv ℝ j f x‖ ∂μ := by
        simpa using key
    _ ≤ 1 ^ n * (2 * 0 + 2) ^ n
          * ∑ j ∈ Finset.range (n + 1), ∫ x, ‖iteratedFDeriv ℝ j f x‖ ∂μ := by
        gcongr
    _ = 2 ^ n * ∑ j ∈ Finset.range (n + 1), ∫ v, ‖iteratedFDeriv ℝ j f v‖ ∂μ := by norm_num

end M4aP3B.FourierDecay
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxIwasawa P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxSmooth"
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxIwasawa P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxSmooth"

end
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxIwasawa P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxSmooth"

noncomputable section

open MeasureTheory AutomorphicForm.ComplexIwasawa M4aP3C.CplxSmooth Real VectorFourier Complex
open M4aP3C.CplxIwasawa (botNormSqC botNormSqC_pos centerC radC_pos radC_sq_eq
  norm_det_div_sqrt_le_radC contDiff_radC)
open scoped ContDiff FourierTransform

namespace M4aP3C
namespace CplxDecay

variable {g : Matrix (Fin 2) (Fin 2) ℂ}

private theorem radC_pos' (hg : g.det ≠ 0) (z : ℂ) : 0 < radC g z := radC_pos hg z

private theorem radC_sq_eq' (hg : g.det ≠ 0) (z : ℂ) :
    radC g z ^ 2 = botNormSqC g * Complex.normSq (z - centerC g)
      + Complex.normSq g.det / botNormSqC g := radC_sq_eq hg z

private theorem norm_det_div_sqrt_le_radC' (hg : g.det ≠ 0) (z : ℂ) :
    ‖g.det‖ / Real.sqrt (botNormSqC g) ≤ radC g z := norm_det_div_sqrt_le_radC hg z

private theorem contDiff_radC' (hg : g.det ≠ 0) : ContDiff ℝ ∞ (radC g) := contDiff_radC hg

private theorem exists_decay_bound_iteratedFDeriv_radC' (hg : g.det ≠ 0) (n : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ,
      ‖iteratedFDeriv ℝ n (radC g) z‖
        ≤ C * (1 + ‖z - centerC g‖) / (1 + ‖z - centerC g‖) ^ n :=
  exists_decay_bound_iteratedFDeriv_radC hg n

theorem iteratedDerivWithin_ofReal_cpow {c : ℝ} (hc : 0 < c) (u : ℂ) (k : ℕ) :
    Set.EqOn (iteratedDerivWithin k (fun y : ℝ => ((y : ℂ)) ^ u) (Set.Ioi c))
      (fun y => (∏ j ∈ Finset.range k, (u - (j : ℂ))) * ((y : ℂ)) ^ (u - (k : ℂ)))
      (Set.Ioi c) := by
  induction k with
  | zero => intro y hy; simp
  | succ k ih =>
    intro y hy
    rw [iteratedDerivWithin_succ, derivWithin_congr ih (ih hy),
      derivWithin_of_isOpen isOpen_Ioi hy]
    have hy0 : (y : ℝ) ≠ 0 := (lt_trans hc (Set.mem_Ioi.1 hy)).ne'
    have hd : HasDerivAt (fun t : ℝ => ((t : ℂ)) ^ (u - (k : ℂ)))
        ((u - (k : ℂ)) * ((y : ℂ)) ^ (u - (k : ℂ) - 1)) y := by
      rcases eq_or_ne (u - (k : ℂ)) 0 with hu0 | hu0
      · rw [hu0, zero_mul]
        exact (hasDerivAt_const y (1 : ℂ)).congr_of_eventuallyEq
          (Filter.Eventually.of_forall fun t => by simp only [Complex.cpow_zero])
      · exact hasDerivAt_ofReal_cpow_const hy0 hu0
    rw [(HasDerivAt.const_mul _ hd).deriv, Finset.prod_range_succ, Nat.cast_succ]
    ring_nf

theorem norm_iteratedDerivWithin_ofReal_cpow_le {c : ℝ} (hc : 0 < c) (u : ℂ) (k : ℕ)
    {y : ℝ} (hy : y ∈ Set.Ioi c) :
    ‖iteratedDerivWithin k (fun t : ℝ => ((t : ℂ)) ^ (-u)) (Set.Ioi c) y‖
      ≤ (∏ j ∈ Finset.range k, (‖u‖ + (j : ℝ))) * y ^ (-u.re - (k : ℝ)) := by
  have hy0 : 0 < y := lt_trans hc (Set.mem_Ioi.1 hy)
  rw [iteratedDerivWithin_ofReal_cpow hc (-u) k hy, norm_mul,
    Complex.norm_cpow_eq_rpow_re_of_pos hy0, Complex.sub_re, Complex.neg_re,
    show ((k : ℂ)).re = (k : ℝ) from by exact_mod_cast Complex.natCast_re k]
  refine mul_le_mul_of_nonneg_right ?_ (Real.rpow_nonneg hy0.le _)
  rw [show ‖∏ j ∈ Finset.range k, (-u - (j : ℂ))‖
        = ∏ j ∈ Finset.range k, ‖-u - (j : ℂ)‖ from norm_prod _ _]
  refine Finset.prod_le_prod (fun j _ => norm_nonneg _) (fun j _ => ?_)
  calc ‖-u - (j : ℂ)‖ ≤ ‖-u‖ + ‖(j : ℂ)‖ := norm_sub_le _ _
    _ = ‖u‖ + (j : ℝ) := by rw [norm_neg, Complex.norm_natCast]

theorem contDiffOn_ofReal_cpow_neg {c : ℝ} (hc : 0 < c) (u : ℂ) :
    ContDiffOn ℝ ∞ (fun y : ℝ => ((y : ℂ)) ^ (-u)) (Set.Ioi c) := by
  intro y hy
  have hy0 : (0:ℝ) < y := lt_trans hc (Set.mem_Ioi.1 hy)
  have hslit : ((y:ℝ):ℂ) ∈ Complex.slitPlane := Complex.ofReal_mem_slitPlane.2 hy0
  have hana : AnalyticAt ℂ (fun z : ℂ => z ^ (-u)) ↑y :=
    analyticAt_id.cpow analyticAt_const hslit
  exact ((hana.contDiffAt.restrict_scalars ℝ).comp y
    Complex.ofRealCLM.contDiff.contDiffAt).contDiffWithinAt

theorem exists_bound_iteratedFDeriv_cpow_neg_radC (hg : g.det ≠ 0) (u : ℂ) (n : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ,
      ‖iteratedFDeriv ℝ n (fun w => ((radC g w : ℂ)) ^ (-u)) z‖ ≤ C * radC g z ^ (-u.re) := by
  have hA : (0:ℝ) < botNormSqC g := botNormSqC_pos hg
  have hm : (0:ℝ) < ‖g.det‖ / Real.sqrt (botNormSqC g) :=
    div_pos (norm_pos_iff.2 hg) (Real.sqrt_pos.2 hA)
  have htow : ∀ k : ℕ, ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ,
      ‖iteratedFDeriv ℝ (k + 1) (radC g) z‖ ≤ C := by
    intro k
    obtain ⟨C, hC, hB⟩ := exists_decay_bound_iteratedFDeriv_radC' hg (k + 1)
    refine ⟨C, hC, fun z => (hB z).trans ?_⟩
    have hW1 : (1:ℝ) ≤ 1 + ‖z - centerC g‖ := by linarith [norm_nonneg (z - centerC g)]
    have hW0 : (0:ℝ) < 1 + ‖z - centerC g‖ := by linarith
    have h1 : (1:ℝ) ≤ (1 + ‖z - centerC g‖) ^ k := one_le_pow₀ hW1
    rw [pow_succ, div_le_iff₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_left h1 (mul_nonneg hC.le hW0.le)]
  choose CR hCR using htow
  have hfac : (0:ℝ) < (n.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos n
  have hP : (0:ℝ) < (‖u‖ + n + 1) ^ n := pow_pos (by positivity) n
  have hMx : (0:ℝ) < max 1 (2 / (‖g.det‖ / Real.sqrt (botNormSqC g))) :=
    lt_of_lt_of_le one_pos (le_max_left _ _)
  have hDsum : (0:ℝ) ≤ ∑ k ∈ Finset.range n, CR k :=
    Finset.sum_nonneg fun k _ => (hCR k).1.le
  have hD1 : (1:ℝ) ≤ 1 + ∑ k ∈ Finset.range n, CR k := by linarith
  refine ⟨(n.factorial : ℝ) * (((‖u‖ + n + 1) ^ n)
      * (max 1 (2 / (‖g.det‖ / Real.sqrt (botNormSqC g)))) ^ n)
      * (1 + ∑ k ∈ Finset.range n, CR k) ^ n,
    mul_pos (mul_pos hfac (mul_pos hP (pow_pos hMx n))) (pow_pos (by linarith) n),
    fun z => ?_⟩
  have hrad := radC_pos' hg z
  have hradm := norm_det_div_sqrt_le_radC' hg z
  have hm2 : ‖g.det‖ / Real.sqrt (botNormSqC g) / 2 < radC g z := by nlinarith
  have hrange : Set.range (radC g)
      ⊆ Set.Ioi (‖g.det‖ / Real.sqrt (botNormSqC g) / 2) := by
    rintro y ⟨w, rfl⟩
    have h1 := norm_det_div_sqrt_le_radC' hg w
    exact Set.mem_Ioi.2 (by nlinarith [radC_pos' hg w])
  have hgOn : ContDiffOn ℝ ∞ (fun y : ℝ => ((y : ℂ)) ^ (-u))
      (Set.Ioi (‖g.det‖ / Real.sqrt (botNormSqC g) / 2)) :=
    contDiffOn_ofReal_cpow_neg (by linarith) u
  have hC : ∀ i, i ≤ n →
      ‖iteratedFDerivWithin ℝ i (fun y : ℝ => ((y : ℂ)) ^ (-u))
          (Set.Ioi (‖g.det‖ / Real.sqrt (botNormSqC g) / 2)) (radC g z)‖
        ≤ ((‖u‖ + n + 1) ^ n)
          * (max 1 (2 / (‖g.det‖ / Real.sqrt (botNormSqC g)))) ^ n * radC g z ^ (-u.re) := by
    intro i hi
    rw [norm_iteratedFDerivWithin_eq_norm_iteratedDerivWithin]
    refine (norm_iteratedDerivWithin_ofReal_cpow_le (by linarith) u i
      (Set.mem_Ioi.2 hm2)).trans ?_
    have hsplit : radC g z ^ (-u.re - (i:ℝ))
        = radC g z ^ (-u.re) * (radC g z ^ ((i:ℝ)))⁻¹ := by
      rw [show -u.re - (i:ℝ) = -u.re + -(i:ℝ) from by ring, Real.rpow_add hrad,
        Real.rpow_neg hrad.le ((i:ℝ))]
    have hpowinv : (radC g z ^ ((i:ℝ)))⁻¹
        ≤ (max 1 (2 / (‖g.det‖ / Real.sqrt (botNormSqC g)))) ^ n := by
      rw [Real.rpow_natCast]
      have hmh : (0:ℝ) < (‖g.det‖ / Real.sqrt (botNormSqC g) / 2) ^ i :=
        pow_pos (by linarith) i
      have h1 : (‖g.det‖ / Real.sqrt (botNormSqC g) / 2) ^ i ≤ radC g z ^ i :=
        pow_le_pow_left₀ (by linarith) (by linarith) i
      have h2 := one_div_le_one_div_of_le hmh h1
      rw [one_div, one_div] at h2
      refine h2.trans ?_
      rw [← inv_pow, inv_div]
      exact (pow_le_pow_left₀ (by positivity) (le_max_right _ _) i).trans
        (pow_le_pow_right₀ (le_max_left _ _) hi)
    have hprod : (∏ j ∈ Finset.range i, (‖u‖ + (j:ℝ)))
        ≤ (‖u‖ + n + 1) ^ n := by
      have hstep1 : (∏ j ∈ Finset.range i, (‖u‖ + (j:ℝ)))
          ≤ ∏ _j ∈ Finset.range i, (‖u‖ + (n:ℝ) + 1) := by
        refine Finset.prod_le_prod (fun j _ => by positivity) (fun j hj => ?_)
        have hjn : (j:ℝ) ≤ (n:ℝ) := by
          exact_mod_cast le_of_lt (lt_of_lt_of_le (Finset.mem_range.1 hj) hi)
        linarith [norm_nonneg u]
      refine hstep1.trans ?_
      rw [Finset.prod_const, Finset.card_range]
      exact pow_le_pow_right₀ (by linarith [norm_nonneg u]) hi
    rw [hsplit]
    have hr0 : (0:ℝ) ≤ radC g z ^ (-u.re) := Real.rpow_nonneg hrad.le _
    calc (∏ j ∈ Finset.range i, (‖u‖ + (j:ℝ)))
          * (radC g z ^ (-u.re) * (radC g z ^ ((i:ℝ)))⁻¹)
        ≤ ((‖u‖ + n + 1) ^ n)
          * (radC g z ^ (-u.re)
            * (max 1 (2 / (‖g.det‖ / Real.sqrt (botNormSqC g)))) ^ n) :=
          mul_le_mul hprod (mul_le_mul_of_nonneg_left hpowinv hr0)
            (mul_nonneg hr0 (inv_nonneg.2 (Real.rpow_nonneg hrad.le _))) hP.le
      _ = ((‖u‖ + n + 1) ^ n)
          * (max 1 (2 / (‖g.det‖ / Real.sqrt (botNormSqC g)))) ^ n
          * radC g z ^ (-u.re) := by ring
  have hD : ∀ i, 1 ≤ i → i ≤ n →
      ‖iteratedFDeriv ℝ i (radC g) z‖ ≤ (1 + ∑ k ∈ Finset.range n, CR k) ^ i := by
    intro i hi1 hin
    obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
    have hk : k < n := by omega
    refine ((hCR k).2 z).trans (le_trans ?_ (le_self_pow₀ hD1 (by omega)))
    linarith [Finset.single_le_sum (f := CR) (fun j _ => (hCR j).1.le) (Finset.mem_range.2 hk)]
  have hcomp := norm_iteratedFDeriv_comp_le' (𝕜 := ℝ) hrange isOpen_Ioi.uniqueDiffOn hgOn
    (contDiff_radC' hg) (mod_cast le_top) z hC hD
  have hfun : (fun w => ((radC g w : ℂ)) ^ (-u))
      = (fun y : ℝ => ((y : ℂ)) ^ (-u)) ∘ radC g := rfl
  rw [hfun]
  refine hcomp.trans (le_of_eq ?_)
  ring

theorem integrable_rpow_neg_radC (hg : g.det ≠ 0) {κ : ℝ} (hκ : 2 < κ) :
    Integrable (fun z => radC g z ^ (-κ)) (volume : Measure ℂ) := by
  have hA : (0:ℝ) < botNormSqC g := botNormSqC_pos hg
  have hB : (0:ℝ) < Complex.normSq g.det / botNormSqC g :=
    div_pos (Complex.normSq_pos.2 hg) hA
  set M : ℝ := min (botNormSqC g) (Complex.normSq g.det / botNormSqC g)
  have hM : (0:ℝ) < M := lt_min hA hB
  have hfinr : ((Module.finrank ℝ ℂ : ℕ) : ℝ) < κ := by
    rw [Complex.finrank_real_complex]; exact_mod_cast hκ
  have hcmp : ∀ z : ℂ, radC g z ^ (-κ)
      ≤ M ^ (-κ/2) * ((1 : ℝ) + ‖z - centerC g‖ ^ 2) ^ (-κ/2) := by
    intro z
    have hrad0 : 0 < radC g z := radC_pos' hg z
    have hlb : M * (1 + ‖z - centerC g‖ ^ 2) ≤ radC g z ^ 2 := by
      rw [radC_sq_eq' hg z, Complex.normSq_eq_norm_sq]
      nlinarith [mul_le_mul_of_nonneg_right (min_le_left (botNormSqC g)
          (Complex.normSq g.det / botNormSqC g)) (sq_nonneg ‖z - centerC g‖),
        min_le_right (botNormSqC g) (Complex.normSq g.det / botNormSqC g)]
    have hMn : 0 < M * (1 + ‖z - centerC g‖ ^ 2) := mul_pos hM (by positivity)
    calc radC g z ^ (-κ) = (radC g z ^ 2) ^ (-κ/2) := by
          rw [← Real.rpow_natCast (radC g z) 2, ← Real.rpow_mul hrad0.le]; ring_nf
      _ ≤ (M * (1 + ‖z - centerC g‖ ^ 2)) ^ (-κ/2) :=
          Real.rpow_le_rpow_of_nonpos hMn hlb (by linarith)
      _ = M ^ (-κ/2) * ((1 : ℝ) + ‖z - centerC g‖ ^ 2) ^ (-κ/2) := by
          rw [Real.mul_rpow hM.le (by positivity)]
  have hint : Integrable
      (fun z : ℂ => M ^ (-κ/2) * ((1 : ℝ) + ‖z - centerC g‖ ^ 2) ^ (-κ/2)) := by
    refine Integrable.const_mul ?_ _
    exact (integrable_rpow_neg_one_add_norm_sq (E := ℂ) (μ := volume) hfinr).comp_sub_right
      (centerC g)
  exact hint.mono'
    ((contDiff_radC' hg).continuous.rpow_const
      (fun z => Or.inl (radC_pos' hg z).ne')).aestronglyMeasurable
    (Filter.Eventually.of_forall fun z => by
      rw [Real.norm_of_nonneg (Real.rpow_nonneg (radC_pos' hg z).le _)]; exact hcmp z)

theorem contDiff_cpow_neg_radC (hg : g.det ≠ 0) (u : ℂ) :
    ContDiff ℝ ∞ (fun w => ((radC g w : ℂ)) ^ (-u)) := by
  have hm : (0:ℝ) < ‖g.det‖ / Real.sqrt (botNormSqC g) :=
    div_pos (norm_pos_iff.2 hg) (Real.sqrt_pos.2 (botNormSqC_pos hg))
  have hrange : ∀ w : ℂ, radC g w ∈ Set.Ioi (‖g.det‖ / Real.sqrt (botNormSqC g) / 2) := by
    intro w
    exact Set.mem_Ioi.2 (by nlinarith [norm_det_div_sqrt_le_radC' hg w, radC_pos' hg w])
  have hfun : (fun w => ((radC g w : ℂ)) ^ (-u))
      = (fun y : ℝ => ((y : ℂ)) ^ (-u)) ∘ radC g := rfl
  rw [hfun]
  exact (contDiffOn_ofReal_cpow_neg (by linarith) u).comp_contDiff (contDiff_radC' hg) hrange

theorem exists_bound_iteratedFDeriv_cpow_neg_radC_mul (hg : g.det ≠ 0) (u : ℂ)
    {P : ℂ → ℂ} (hPC : ContDiff ℝ ∞ P)
    (hPB : ∀ n : ℕ, ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ, ‖iteratedFDeriv ℝ n P z‖ ≤ C) :
    ∀ n : ℕ, ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ,
      ‖iteratedFDeriv ℝ n (fun w => ((radC g w : ℂ) ^ (-u)) * P w) z‖
        ≤ C * radC g z ^ (-u.re) := by
  intro n
  choose Cf hCf using fun i => exists_bound_iteratedFDeriv_cpow_neg_radC hg u i
  choose Ch hCh using hPB
  have hpos : (0:ℝ) < ∑ i ∈ Finset.range (n + 1), (n.choose i : ℝ) * Cf i * Ch (n - i) := by
    refine Finset.sum_pos (fun i hi => ?_) ⟨0, Finset.mem_range.2 (Nat.succ_pos n)⟩
    have h1 : (0:ℝ) < (n.choose i : ℝ) := by
      exact_mod_cast Nat.choose_pos (Nat.lt_succ_iff.1 (Finset.mem_range.1 hi))
    exact mul_pos (mul_pos h1 (hCf i).1) (hCh (n - i)).1
  refine ⟨_, hpos, fun z => ?_⟩
  have hrad := radC_pos' hg z
  refine (norm_iteratedFDeriv_mul_le (contDiff_cpow_neg_radC hg u) hPC z
    (mod_cast le_top)).trans ?_
  rw [Finset.sum_mul]
  refine Finset.sum_le_sum fun i hi => ?_
  calc (n.choose i : ℝ)
        * ‖iteratedFDeriv ℝ i (fun w => ((radC g w : ℂ)) ^ (-u)) z‖
        * ‖iteratedFDeriv ℝ (n - i) P z‖
      ≤ (n.choose i : ℝ) * (Cf i * radC g z ^ (-u.re)) * Ch (n - i) := by
        gcongr
        · exact mul_nonneg (Nat.cast_nonneg _)
            (mul_nonneg (hCf i).1.le (Real.rpow_nonneg hrad.le _))
        · exact (hCf i).2 z
        · exact (hCh (n - i)).2 z
    _ = (n.choose i : ℝ) * Cf i * Ch (n - i) * radC g z ^ (-u.re) := by ring

theorem norm_fourierIntegral_cpow_radC_mul_le_polyDecay
    (hg : g.det ≠ 0) {u : ℂ} (hu : 2 < u.re)
    {P : ℂ → ℂ} (hPC : ContDiff ℝ ∞ P)
    (hPB : ∀ n : ℕ, ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ, ‖iteratedFDeriv ℝ n P z‖ ≤ C)
    (L : ℂ →L[ℝ] ℂ →L[ℝ] ℝ) {c : ℝ} (hc : 0 < c)
    (hL : ∀ ξ : ℂ, ∃ v : ℂ, ‖v‖ ≤ 1 ∧ c * ‖ξ‖ ≤ ‖L v ξ‖)
    (N : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ ξ : ℂ,
      ‖VectorFourier.fourierIntegral 𝐞 volume L.toLinearMap₁₂
          (fun z => ((radC g z : ℂ) ^ (-u)) * P z) ξ‖
        ≤ C * (1 + ‖ξ‖) ^ (-(N : ℝ)) := by
  set f : ℂ → ℂ := fun z => ((radC g z : ℂ) ^ (-u)) * P z with hfdef

  obtain ⟨CB, hCB⟩ := Classical.axiom_of_choice
    (fun n => exists_bound_iteratedFDeriv_cpow_neg_radC_mul hg u hPC hPB n)
  have hintr : Integrable (fun z => radC g z ^ (-u.re)) volume :=
    integrable_rpow_neg_radC hg hu
  have hfC : ContDiff ℝ ∞ f := (contDiff_cpow_neg_radC hg u).mul hPC
  have hfCn : ContDiff ℝ (N : ℕ∞) f := hfC.of_le (mod_cast le_top)
  have h'f : ∀ j : ℕ, j ≤ N → Integrable (fun v => ‖iteratedFDeriv ℝ j f v‖) volume := by
    intro j _
    refine (hintr.const_mul (CB j)).mono' ?_ (Filter.Eventually.of_forall fun z => ?_)
    · exact (hfC.continuous_iteratedFDeriv (mod_cast le_top)).norm.aestronglyMeasurable
    · rw [Real.norm_of_nonneg (norm_nonneg _)]
      exact (hCB j).2 z

  have key := M4aP3B.FourierDecay.pow_mul_norm_fourierIntegral_le_of_coercive L
    (f := f) hfCn h'f hc.le hL
  set MN : ℝ := 2 ^ N * ∑ j ∈ Finset.range (N + 1), ∫ v, ‖iteratedFDeriv ℝ j f v‖ ∂volume
  have hMN0 : (0:ℝ) ≤ MN :=
    mul_nonneg (pow_nonneg (by norm_num) N)
      (Finset.sum_nonneg fun j _ => integral_nonneg fun v => norm_nonneg _)

  have hfint : Integrable f volume := by
    refine (hintr.const_mul (CB 0)).mono' hfC.continuous.aestronglyMeasurable
      (Filter.Eventually.of_forall fun z => ?_)
    have h0 := (hCB 0).2 z
    rwa [norm_iteratedFDeriv_zero] at h0
  set M0 : ℝ := ∫ v, ‖f v‖ ∂volume
  have hM00 : (0:ℝ) ≤ M0 := integral_nonneg fun v => norm_nonneg _
  refine ⟨(M0 * 2 ^ N + MN * (2 / c) ^ N) + 1, by positivity, fun ξ => ?_⟩
  have hξ0 : (0:ℝ) ≤ ‖ξ‖ := norm_nonneg _
  have h1ξ : (0:ℝ) < 1 + ‖ξ‖ := by linarith
  have hrpow0 : (0:ℝ) < (1 + ‖ξ‖) ^ (-(N:ℝ)) := Real.rpow_pos_of_pos h1ξ _
  rcases lt_or_ge ‖ξ‖ 1 with hlt | hge
  ·
    have hbd : (2:ℝ) ^ (-(N:ℝ)) ≤ (1 + ‖ξ‖) ^ (-(N:ℝ)) :=
      Real.rpow_le_rpow_of_nonpos h1ξ (by linarith)
        (neg_nonpos_of_nonneg (Nat.cast_nonneg N))
    have hstep1 : ‖VectorFourier.fourierIntegral 𝐞 volume L.toLinearMap₁₂ f ξ‖ ≤ M0 :=
      VectorFourier.norm_fourierIntegral_le_integral_norm _ _ _ _ _
    have hstep2 : (M0 : ℝ) = M0 * 2 ^ N * (2:ℝ) ^ (-(N:ℝ)) := by
      rw [mul_assoc, show ((2:ℝ)^N : ℝ) = (2:ℝ)^(N:ℝ) from (Real.rpow_natCast 2 N).symm,
        ← Real.rpow_add (by norm_num : (0:ℝ) < 2), add_neg_cancel, Real.rpow_zero, mul_one]
    have hstep3 : M0 * 2 ^ N * (2:ℝ) ^ (-(N:ℝ))
        ≤ M0 * 2 ^ N * (1 + ‖ξ‖) ^ (-(N:ℝ)) :=
      mul_le_mul_of_nonneg_left hbd
        (mul_nonneg hM00 (pow_nonneg (by norm_num) N))
    have hstep4 : (M0 * 2 ^ N : ℝ) ≤ M0 * 2 ^ N + MN * (2 / c) ^ N + 1 := by
      nlinarith [mul_nonneg hMN0
        (pow_nonneg (div_nonneg (by norm_num : (0:ℝ) ≤ 2) hc.le) N)]
    calc ‖VectorFourier.fourierIntegral 𝐞 volume L.toLinearMap₁₂ f ξ‖
        ≤ M0 := hstep1
      _ = M0 * 2 ^ N * (2:ℝ) ^ (-(N:ℝ)) := hstep2
      _ ≤ M0 * 2 ^ N * (1 + ‖ξ‖) ^ (-(N:ℝ)) := hstep3
      _ ≤ (M0 * 2 ^ N + MN * (2 / c) ^ N + 1) * (1 + ‖ξ‖) ^ (-(N:ℝ)) :=
          mul_le_mul_of_nonneg_right hstep4 hrpow0.le
  ·
    have hkey := key ξ
    have hcξ : (0:ℝ) < c * ‖ξ‖ := mul_pos hc (by linarith)
    have hdiv : ‖VectorFourier.fourierIntegral 𝐞 volume L.toLinearMap₁₂ f ξ‖
        ≤ MN * (c * ‖ξ‖) ^ (-(N:ℝ)) := by
      rw [Real.rpow_neg hcξ.le, Real.rpow_natCast, ← div_eq_mul_inv,
        le_div_iff₀ (pow_pos hcξ N), mul_comm]
      exact hkey
    have h2 : (1:ℝ) + ‖ξ‖ ≤ 2 * ‖ξ‖ := by linarith
    have hcmp : (c * ‖ξ‖) ^ (-(N:ℝ)) ≤ (2 / c) ^ N * (1 + ‖ξ‖) ^ (-(N:ℝ)) := by
      have hsplit : (c * ‖ξ‖ : ℝ) = (c / 2) * (2 * ‖ξ‖) := by ring
      rw [hsplit, Real.mul_rpow (div_nonneg hc.le (by norm_num)) (by linarith)]
      have hp1 : ((c / 2 : ℝ)) ^ (-(N:ℝ)) = (2 / c) ^ N := by
        rw [Real.rpow_neg (div_nonneg hc.le (by norm_num)), Real.rpow_natCast,
          ← inv_pow, inv_div]
      rw [hp1]
      refine mul_le_mul_of_nonneg_left ?_
        (pow_nonneg (div_nonneg (by norm_num : (0:ℝ) ≤ 2) hc.le) N)
      exact Real.rpow_le_rpow_of_nonpos h1ξ h2 (neg_nonpos_of_nonneg (Nat.cast_nonneg N))
    have hstep4 : (MN * (2 / c) ^ N : ℝ) ≤ M0 * 2 ^ N + MN * (2 / c) ^ N + 1 := by
      nlinarith [mul_nonneg hM00 (pow_nonneg (by norm_num : (0:ℝ) ≤ 2) N)]
    calc ‖VectorFourier.fourierIntegral 𝐞 volume L.toLinearMap₁₂ f ξ‖
        ≤ MN * (c * ‖ξ‖) ^ (-(N:ℝ)) := hdiv
      _ ≤ MN * ((2 / c) ^ N * (1 + ‖ξ‖) ^ (-(N:ℝ))) :=
          mul_le_mul_of_nonneg_left hcmp hMN0
      _ = MN * (2 / c) ^ N * (1 + ‖ξ‖) ^ (-(N:ℝ)) := by ring
      _ ≤ (M0 * 2 ^ N + MN * (2 / c) ^ N + 1) * (1 + ‖ξ‖) ^ (-(N:ℝ)) :=
          mul_le_mul_of_nonneg_right hstep4 hrpow0.le

end M4aP3C.CplxDecay
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxIwasawa P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxSmooth"
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxIwasawa P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxSmooth"

end
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxIwasawa P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxSmooth"

noncomputable section

open MeasureTheory AutomorphicForm.ComplexIwasawa
open scoped ContDiff FourierTransform

theorem solution
    {g : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det ≠ 0) {u : ℂ} (hu : 2 < u.re)
    {P : ℂ → ℂ} (hPC : ContDiff ℝ ∞ P)
    (hPB : ∀ n : ℕ, ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ, ‖iteratedFDeriv ℝ n P z‖ ≤ C)
    (L : ℂ →L[ℝ] ℂ →L[ℝ] ℝ) {c : ℝ} (hc : 0 < c)
    (hL : ∀ ξ : ℂ, ∃ v : ℂ, ‖v‖ ≤ 1 ∧ c * ‖ξ‖ ≤ ‖L v ξ‖)
    (N : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ ξ : ℂ,
      ‖VectorFourier.fourierIntegral 𝐞 volume L.toLinearMap₁₂
          (fun z => ((radC g z : ℂ) ^ (-u)) * P z) ξ‖
        ≤ C * (1 + ‖ξ‖) ^ (-(N : ℝ)) :=
  @M4aP3C.CplxDecay.norm_fourierIntegral_cpow_radC_mul_le_polyDecay g hg u hu P hPC hPB L c hc hL N

end
p2m_reactivate "P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxIwasawa P2MW.S_AutomorphicForm_ComplexIwasawa_norm_fourierIntegral_cpow_radC_mul_le_polyDecay.M4aP3C.CplxSmooth"

