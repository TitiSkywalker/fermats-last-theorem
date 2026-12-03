import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Fourier.FourierTransformDeriv
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import P2M.Sol.S_LanglandsTunnell_integral_ofReal_pow_mul_exp_neg_pi_mul_sq_mul_cexp_eq_iteratedDeriv

namespace P2MW.S_LanglandsTunnell_CubicInduction_integral_colHarmonic_pow_mul_gaussian_mul_fourierChar_fin_two

set_option autoImplicit false

open MeasureTheory

namespace Ws23HB2D

open Real Complex in

noncomputable def Gc (x : ℝ) : ℂ := (Real.exp (-(Real.pi * x ^ 2)) : ℂ)

theorem Gc_def : Gc = fun η : ℝ => (Real.exp (-(Real.pi * η ^ 2)) : ℂ) := rfl

noncomputable def D (k : ℕ) (x : ℝ) : ℂ := iteratedDeriv k Gc x

theorem contDiff_Gc : ContDiff ℝ (⊤ : ℕ∞) Gc := by
  have h1 : ContDiff ℝ (⊤ : ℕ∞) (fun x : ℝ => (x : ℂ)) := Complex.ofRealCLM.contDiff
  have : Gc = fun x : ℝ => Complex.exp (-((Real.pi : ℂ) * (x : ℂ) ^ 2)) := by
    funext x; simp [Gc, Complex.ofReal_exp]
  rw [this]
  exact Complex.contDiff_exp.comp ((contDiff_const.mul (h1.pow 2)).neg)

theorem hasDerivAt_Gc (x : ℝ) : HasDerivAt Gc (-(2 * Real.pi * x) * Gc x) x := by
  have h1 : HasDerivAt (fun y : ℝ => -(Real.pi * y ^ 2)) (-(Real.pi * (2 * x))) x := by
    have := ((hasDerivAt_pow 2 x).const_mul Real.pi).neg
    simp [pow_one] at this
    exact this
  have h2 := (Real.hasDerivAt_exp _).comp x h1
  have h3 := h2.ofReal_comp
  refine h3.congr_deriv ?_
  simp only [Gc]
  push_cast
  ring

theorem hasDerivAt_D (k : ℕ) (x : ℝ) : HasDerivAt (D k) (D (k + 1) x) x := by
  have hd : Differentiable ℝ (iteratedDeriv k Gc) :=
    contDiff_Gc.differentiable_iteratedDeriv k (by exact_mod_cast (WithTop.coe_lt_top (k : ℕ)))
  have := (hd x).hasDerivAt
  rw [D, iteratedDeriv_succ]
  exact this

theorem D_zero (x : ℝ) : D 0 x = Gc x := by simp [D]

theorem appell (a : ℂ) (ha : a ^ 2 = -1) (m : ℕ) (x y : ℝ) :
    ∑ i ∈ Finset.range (m + 1), (m.choose i : ℂ) * (a ^ (m - i) * D i x * D (m - i) y) =
      (-(2 * Real.pi) : ℂ) ^ m * ((x : ℂ) + a * (y : ℂ)) ^ m * Gc x * Gc y := by
  induction m generalizing x y with
  | zero => simp [D_zero]
  | succ m ih =>

    have hX : HasDerivAt (fun x : ℝ => ∑ i ∈ Finset.range (m + 1), (m.choose i : ℂ) * (a ^ (m - i) * D i x * D (m - i) y))
        (∑ i ∈ Finset.range (m + 1), (m.choose i : ℂ) * (a ^ (m - i) * D (i + 1) x * D (m - i) y)) x := by
      refine HasDerivAt.fun_sum fun i _ => ?_
      exact (((hasDerivAt_D i x).const_mul (a ^ (m - i))).mul_const (D (m - i) y)).const_mul _
    have hY : HasDerivAt (fun y : ℝ => ∑ i ∈ Finset.range (m + 1), (m.choose i : ℂ) * (a ^ (m - i) * D i x * D (m - i) y))
        (∑ i ∈ Finset.range (m + 1), (m.choose i : ℂ) * (a ^ (m - i) * D i x * D (m - i + 1) y)) y := by
      refine HasDerivAt.fun_sum fun i _ => ?_
      exact ((hasDerivAt_D (m - i) y).const_mul (a ^ (m - i) * D i x)).const_mul _
    have hlin : ∀ z : ℝ, HasDerivAt (fun t : ℝ => (t : ℂ)) 1 z := fun z => by
      simpa using (hasDerivAt_id z).ofReal_comp
    have hX' : HasDerivAt (fun x : ℝ => (-(2 * Real.pi) : ℂ) ^ m * ((x : ℂ) + a * (y : ℂ)) ^ m * Gc x * Gc y)
        ((-(2 * Real.pi) : ℂ) ^ m * ((m : ℂ) * ((x : ℂ) + a * (y : ℂ)) ^ (m - 1) * 1) * Gc x * Gc y +
          (-(2 * Real.pi) : ℂ) ^ m * ((x : ℂ) + a * (y : ℂ)) ^ m * (-(2 * Real.pi * x) * Gc x) * Gc y) x := by
      have hp : HasDerivAt (fun x : ℝ => ((x : ℂ) + a * (y : ℂ)) ^ m) ((m : ℂ) * ((x : ℂ) + a * (y : ℂ)) ^ (m - 1) * 1) x :=
        ((hlin x).add_const (a * (y : ℂ))).pow m
      have := (((hp.const_mul ((-(2 * Real.pi) : ℂ) ^ m)).mul (hasDerivAt_Gc x)).mul_const (Gc y))
      convert this using 1; rfl; rfl; ring
    have hY' : HasDerivAt (fun y : ℝ => (-(2 * Real.pi) : ℂ) ^ m * ((x : ℂ) + a * (y : ℂ)) ^ m * Gc x * Gc y)
        ((-(2 * Real.pi) : ℂ) ^ m * ((m : ℂ) * ((x : ℂ) + a * (y : ℂ)) ^ (m - 1) * (a * 1)) * Gc x * Gc y +
          (-(2 * Real.pi) : ℂ) ^ m * ((x : ℂ) + a * (y : ℂ)) ^ m * Gc x * (-(2 * Real.pi * y) * Gc y)) y := by
      have hp : HasDerivAt (fun y : ℝ => ((x : ℂ) + a * (y : ℂ)) ^ m) ((m : ℂ) * ((x : ℂ) + a * (y : ℂ)) ^ (m - 1) * (a * 1)) y :=
        (((hlin y).const_mul a).const_add (x : ℂ)).pow m
      have := (((hp.const_mul ((-(2 * Real.pi) : ℂ) ^ m)).mul_const (Gc x)).mul (hasDerivAt_Gc y))
      convert this using 1
      rfl
      rfl

    have hfx : (fun x : ℝ => ∑ i ∈ Finset.range (m + 1), (m.choose i : ℂ) * (a ^ (m - i) * D i x * D (m - i) y)) =
        fun x : ℝ => (-(2 * Real.pi) : ℂ) ^ m * ((x : ℂ) + a * (y : ℂ)) ^ m * Gc x * Gc y := funext fun x => ih x y
    have hfy : (fun y : ℝ => ∑ i ∈ Finset.range (m + 1), (m.choose i : ℂ) * (a ^ (m - i) * D i x * D (m - i) y)) =
        fun y : ℝ => (-(2 * Real.pi) : ℂ) ^ m * ((x : ℂ) + a * (y : ℂ)) ^ m * Gc x * Gc y := funext fun y => ih x y
    rw [hfx] at hX
    rw [hfy] at hY
    have eX := hX.unique hX'
    have eY := hY.unique hY'

    rw [Finset.sum_choose_succ_mul (fun i j => a ^ j * D i x * D j y) m]
    have h1 : ∑ i ∈ Finset.range (m + 1), (m.choose i : ℂ) * (a ^ (m + 1 - i) * D i x * D (m + 1 - i) y) =
        a * ∑ i ∈ Finset.range (m + 1), (m.choose i : ℂ) * (a ^ (m - i) * D i x * D (m - i + 1) y) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun i hi => ?_
      have hi' : i ≤ m := Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
      rw [show m + 1 - i = m - i + 1 by omega, pow_succ]
      ring
    rw [h1, eX, eY]

    have hm : ((x : ℂ) + a * (y : ℂ)) ^ m = ((x : ℂ) + a * (y : ℂ)) ^ (m - 1) * ((x : ℂ) + a * (y : ℂ)) ∨ m = 0 := by
      rcases Nat.eq_zero_or_pos m with h | h
      · exact Or.inr h
      · left; rw [← pow_succ, Nat.sub_add_cancel h]
    rcases hm with hm | hm
    · rw [pow_succ, pow_succ, hm]
      linear_combination ((-(2 * Real.pi) : ℂ) ^ m * (m : ℂ) * ((x : ℂ) + a * (y : ℂ)) ^ (m - 1) * Gc x * Gc y) * ha
    · subst hm
      simp
      ring

noncomputable def ech (ξ x : ℝ) : ℂ := Complex.exp (-(2 * Real.pi * Complex.I * (ξ : ℂ) * (x : ℂ)))

theorem norm_ech (ξ x : ℝ) : ‖ech ξ x‖ = 1 := by
  rw [ech, Complex.norm_exp]
  have : (-(2 * Real.pi * Complex.I * (ξ : ℂ) * (x : ℂ))).re = 0 := by
    simp [Complex.mul_re, Complex.mul_im]
  rw [this, Real.exp_zero]

theorem continuous_ech (ξ : ℝ) : Continuous (ech ξ) := by
  unfold ech; fun_prop

noncomputable def term (k : ℕ) (ξ : ℝ) (x : ℝ) : ℂ := ((x : ℂ) ^ k * Gc x) * ech ξ x

theorem integrable_pow_mul_Gc (k : ℕ) : Integrable (fun x : ℝ => (x : ℂ) ^ k * Gc x) := by
  have h0 := (integrable_rpow_mul_exp_neg_mul_sq Real.pi_pos (s := k)
    (by have := k.cast_nonneg (α := ℝ); linarith)).ofReal (𝕜 := ℂ)
  have h : Integrable (fun x : ℝ => (((x ^ (k : ℝ) * Real.exp (-Real.pi * x ^ 2) : ℝ)) : ℂ)) := h0
  refine h.congr (ae_of_all _ fun x => ?_)
  simp only [Gc, Real.rpow_natCast, Complex.ofReal_mul, Complex.ofReal_pow, neg_mul]

theorem integrable_term (k : ℕ) (ξ : ℝ) : Integrable (term k ξ) := by
  unfold term
  exact (integrable_pow_mul_Gc k).mul_bdd (c := 1) (continuous_ech ξ).aestronglyMeasurable (ae_of_all _ fun x => (norm_ech ξ x).le)

noncomputable def cst : ℂ := (-(2 * Real.pi * Complex.I))⁻¹

theorem integral_term (k : ℕ) (ξ : ℝ) : ∫ x, term k ξ x = cst ^ k * D k ξ := by
  have h := LanglandsTunnell.integral_ofReal_pow_mul_exp_neg_pi_mul_sq_mul_cexp_eq_iteratedDeriv k (-ξ)
  have hfun : (fun x : ℝ => ((x : ℝ) : ℂ) ^ k * (Real.exp (-(Real.pi * x ^ 2)) : ℂ) *
      Complex.exp (2 * Real.pi * Complex.I * ((-ξ : ℝ) : ℂ) * (x : ℂ))) = term k ξ := by
    funext x
    simp only [term, Gc, ech]
    congr 1
    push_cast
    ring_nf
  rw [hfun] at h
  rw [h, ← Gc_def]

  have hev : (fun x : ℝ => Gc (-x)) = Gc := by funext x; simp [Gc]
  have h2 := iteratedDeriv_comp_neg k Gc ξ
  rw [hev] at h2

  have h3 : iteratedDeriv k Gc (-ξ) = (-1 : ℂ) ^ k * iteratedDeriv k Gc ξ := by
    rw [h2, Complex.real_smul]
    push_cast
    rw [← mul_assoc, ← mul_pow, neg_mul_neg, one_mul, one_pow, one_mul]
  rw [h3, D, ← mul_assoc, ← mul_pow]
  congr 2
  rw [cst, show (-(2 * (Real.pi : ℂ) * Complex.I)) = -(2 * Real.pi * Complex.I) by ring, inv_neg]
  ring

theorem cst_mul : cst * (-(2 * Real.pi) : ℂ) = -Complex.I := by
  rw [cst]
  have hπ : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  field_simp
  rw [Complex.I_sq]
  ring

end Ws23HB2D

open Ws23HB2D in
theorem solution
    (m : ℕ) (ε : ℝ) (hε : ε = 1 ∨ ε = -1) (ξ : Fin 2 → ℝ) :
    Integrable (fun u : Fin 2 → ℝ =>
        (((u 0 : ℝ) : ℂ) + (ε : ℂ) * Complex.I * ((u 1 : ℝ) : ℂ)) ^ m *
          (Real.exp (-(Real.pi * ∑ i : Fin 2, u i ^ 2)) : ℂ) *
          Complex.exp (-(2 * Real.pi * Complex.I * ((∑ i : Fin 2, ξ i * u i : ℝ) : ℂ)))) ∧
    (∫ u : Fin 2 → ℝ,
        (((u 0 : ℝ) : ℂ) + (ε : ℂ) * Complex.I * ((u 1 : ℝ) : ℂ)) ^ m *
          (Real.exp (-(Real.pi * ∑ i : Fin 2, u i ^ 2)) : ℂ) *
          Complex.exp (-(2 * Real.pi * Complex.I * ((∑ i : Fin 2, ξ i * u i : ℝ) : ℂ))))
      = (-Complex.I) ^ m * (((ξ 0 : ℝ) : ℂ) + (ε : ℂ) * Complex.I * ((ξ 1 : ℝ) : ℂ)) ^ m *
          (Real.exp (-(Real.pi * ∑ i : Fin 2, ξ i ^ 2)) : ℂ) := by
  set a : ℂ := (ε : ℂ) * Complex.I with ha
  have ha2 : a ^ 2 = -1 := by
    rw [ha, mul_pow, Complex.I_sq]
    rcases hε with h | h <;> simp [h]

  set F : ℕ → Fin 2 → ℝ → ℂ := fun k => ![term k (ξ 0), term (m - k) (ξ 1)] with hF
  have hexpand : ∀ u : Fin 2 → ℝ,
      (((u 0 : ℝ) : ℂ) + (ε : ℂ) * Complex.I * ((u 1 : ℝ) : ℂ)) ^ m *
          (Real.exp (-(Real.pi * ∑ i : Fin 2, u i ^ 2)) : ℂ) *
          Complex.exp (-(2 * Real.pi * Complex.I * ((∑ i : Fin 2, ξ i * u i : ℝ) : ℂ))) =
        ∑ k ∈ Finset.range (m + 1), (m.choose k : ℂ) * a ^ (m - k) * ∏ i : Fin 2, F k i (u i) := by
    intro u
    have hG : (Real.exp (-(Real.pi * ∑ i : Fin 2, u i ^ 2)) : ℂ) = Gc (u 0) * Gc (u 1) := by
      simp only [Fin.sum_univ_two, Gc, ← Complex.ofReal_mul, ← Real.exp_add]
      congr 1; congr 1; ring
    have hE : Complex.exp (-(2 * Real.pi * Complex.I * ((∑ i : Fin 2, ξ i * u i : ℝ) : ℂ))) = ech (ξ 0) (u 0) * ech (ξ 1) (u 1) := by
      simp only [Fin.sum_univ_two, ech, ← Complex.exp_add]
      congr 1; push_cast; ring
    rw [show ((u 0 : ℝ) : ℂ) + (ε : ℂ) * Complex.I * ((u 1 : ℝ) : ℂ) = ((u 0 : ℝ) : ℂ) + a * ((u 1 : ℝ) : ℂ) by rw [ha, mul_assoc],
      add_pow, hG, hE, Finset.sum_mul, Finset.sum_mul]
    refine Finset.sum_congr rfl fun k hk => ?_
    simp only [hF, Fin.prod_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, term, mul_pow]
    ring
  have hint_k : ∀ k, Integrable (fun u : Fin 2 → ℝ => ∏ i : Fin 2, F k i (u i)) := by
    intro k
    refine Integrable.fintype_prod (f := F k) (μ := fun _ => volume) fun i => ?_
    fin_cases i
    · exact integrable_term k (ξ 0)
    · exact integrable_term (m - k) (ξ 1)
  have hfun : (fun u : Fin 2 → ℝ => (((u 0 : ℝ) : ℂ) + (ε : ℂ) * Complex.I * ((u 1 : ℝ) : ℂ)) ^ m *
          (Real.exp (-(Real.pi * ∑ i : Fin 2, u i ^ 2)) : ℂ) *
          Complex.exp (-(2 * Real.pi * Complex.I * ((∑ i : Fin 2, ξ i * u i : ℝ) : ℂ)))) =
      fun u => ∑ k ∈ Finset.range (m + 1), (m.choose k : ℂ) * a ^ (m - k) * ∏ i : Fin 2, F k i (u i) := funext hexpand
  refine ⟨?_, ?_⟩
  · rw [hfun]
    exact integrable_finsetSum _ fun k _ => (hint_k k).const_mul _
  · rw [hfun, integral_finsetSum _ fun k _ => (hint_k k).const_mul _]
    simp_rw [integral_const_mul]
    have hprod : ∀ k ∈ Finset.range (m + 1), (∫ u : Fin 2 → ℝ, ∏ i : Fin 2, F k i (u i)) = cst ^ m * (D k (ξ 0) * D (m - k) (ξ 1)) := by
      intro k hk
      have hk' : k ≤ m := Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)
      rw [integral_fintype_prod_volume_eq_prod, Fin.prod_univ_two]
      simp only [hF, Matrix.cons_val_zero, Matrix.cons_val_one]
      rw [integral_term, integral_term, show cst ^ m = cst ^ k * cst ^ (m - k) from (pow_mul_pow_sub cst hk').symm]
      ring
    rw [Finset.sum_congr rfl fun k hk => by rw [hprod k hk]]
    have happ := appell a ha2 m (ξ 0) (ξ 1)
    calc ∑ k ∈ Finset.range (m + 1), (m.choose k : ℂ) * a ^ (m - k) * (cst ^ m * (D k (ξ 0) * D (m - k) (ξ 1)))
        = cst ^ m * ∑ k ∈ Finset.range (m + 1), (m.choose k : ℂ) * (a ^ (m - k) * D k (ξ 0) * D (m - k) (ξ 1)) := by
          rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun k _ => ?_; ring
      _ = cst ^ m * ((-(2 * Real.pi) : ℂ) ^ m * (((ξ 0 : ℝ) : ℂ) + a * ((ξ 1 : ℝ) : ℂ)) ^ m * Gc (ξ 0) * Gc (ξ 1)) := by rw [happ]
      _ = (cst * (-(2 * Real.pi) : ℂ)) ^ m * (((ξ 0 : ℝ) : ℂ) + a * ((ξ 1 : ℝ) : ℂ)) ^ m * (Gc (ξ 0) * Gc (ξ 1)) := by
          rw [mul_pow]; ring
      _ = (-Complex.I) ^ m * (((ξ 0 : ℝ) : ℂ) + (ε : ℂ) * Complex.I * ((ξ 1 : ℝ) : ℂ)) ^ m *
            (Real.exp (-(Real.pi * ∑ i : Fin 2, ξ i ^ 2)) : ℂ) := by
          rw [cst_mul, ha, mul_assoc (ε : ℂ)]
          congr 1
          simp only [Fin.sum_univ_two, Gc, ← Complex.ofReal_mul, ← Real.exp_add]
          congr 1; congr 1; ring

end S_LanglandsTunnell_CubicInduction_integral_colHarmonic_pow_mul_gaussian_mul_fourierChar_fin_two
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_CubicInduction_integral_colHarmonic_pow_mul_gaussian_mul_fourierChar_fin_two.lean
section
set_option autoImplicit false

open MeasureTheory

theorem LanglandsTunnell.CubicInduction.integral_colHarmonic_pow_mul_gaussian_mul_fourierChar_fin_two
    (m : ℕ) (ε : ℝ) (hε : ε = 1 ∨ ε = -1) (ξ : Fin 2 → ℝ) :
    Integrable (fun u : Fin 2 → ℝ =>
        (((u 0 : ℝ) : ℂ) + (ε : ℂ) * Complex.I * ((u 1 : ℝ) : ℂ)) ^ m *
          (Real.exp (-(Real.pi * ∑ i : Fin 2, u i ^ 2)) : ℂ) *
          Complex.exp (-(2 * Real.pi * Complex.I * ((∑ i : Fin 2, ξ i * u i : ℝ) : ℂ)))) ∧
    (∫ u : Fin 2 → ℝ,
        (((u 0 : ℝ) : ℂ) + (ε : ℂ) * Complex.I * ((u 1 : ℝ) : ℂ)) ^ m *
          (Real.exp (-(Real.pi * ∑ i : Fin 2, u i ^ 2)) : ℂ) *
          Complex.exp (-(2 * Real.pi * Complex.I * ((∑ i : Fin 2, ξ i * u i : ℝ) : ℂ))))
      = (-Complex.I) ^ m * (((ξ 0 : ℝ) : ℂ) + (ε : ℂ) * Complex.I * ((ξ 1 : ℝ) : ℂ)) ^ m *
          (Real.exp (-(Real.pi * ∑ i : Fin 2, ξ i ^ 2)) : ℂ) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_integral_colHarmonic_pow_mul_gaussian_mul_fourierChar_fin_two.solution

end
