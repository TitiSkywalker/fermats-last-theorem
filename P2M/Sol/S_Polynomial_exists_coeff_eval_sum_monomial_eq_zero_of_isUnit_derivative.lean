import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Polynomial_exists_coeff_eval_sum_monomial_eq_zero_of_isUnit_derivative
set_option autoImplicit false

namespace NewtonJet

open Polynomial

variable {A : Type*} [CommRing A]

theorem ringHom_eval {R S : Type*} [CommRing R] [CommRing S] (g : R →+* S) (p : R[X]) (x : R) :
    g (p.eval x) = (p.map g).eval (g x) := by
  rw [Polynomial.eval_map, Polynomial.eval₂_at_apply]

theorem coeff_zero_eval_eq (H : Polynomial (Polynomial A)) (W W' : Polynomial A) (h : W.coeff 0 = W'.coeff 0) :
    (H.eval W).coeff 0 = (H.eval W').coeff 0 := by
  rw [← Polynomial.constantCoeff_apply, ← Polynomial.constantCoeff_apply, ringHom_eval, ringHom_eval,
    Polynomial.constantCoeff_apply, Polynomial.constantCoeff_apply W', h]

theorem eval_add_eq (H : Polynomial (Polynomial A)) (W y : Polynomial A) :
    ∃ Q : Polynomial A, H.eval (W + y) = H.eval W + H.derivative.eval W * y + y ^ 2 * Q := by
  set G := taylor W H with hG
  refine ⟨(G.divX.divX).eval y, ?_⟩
  have hexp : G = C (G.coeff 0) + C (G.coeff 1) * X + X ^ 2 * G.divX.divX := by
    have h1 := divX_mul_X_add G
    have h2 := divX_mul_X_add G.divX
    rw [coeff_divX, zero_add] at h2
    calc G = G.divX * X + C (G.coeff 0) := h1.symm
      _ = (G.divX.divX * X + C (G.coeff 1)) * X + C (G.coeff 0) := by rw [h2]
      _ = C (G.coeff 0) + C (G.coeff 1) * X + X ^ 2 * G.divX.divX := by ring
  have hev : H.eval (W + y) = G.eval y := by
    rw [hG, taylor_eval, add_comm y W]
  rw [hev]
  conv_lhs => rw [hexp]
  rw [hG, taylor_coeff_zero, taylor_coeff_one]
  simp only [eval_add, eval_mul, eval_C, eval_X, eval_pow]

theorem coeff_eval_add_C_mul_X_pow (H : Polynomial (Polynomial A)) (W : Polynomial A) (c : A) (n : ℕ)
    (hn : 0 < n) (r : ℕ) (hr : r ≤ n) :
    (H.eval (W + C c * X ^ n)).coeff r =
      (H.eval W).coeff r + (if r = n then (H.derivative.eval W).coeff 0 * c else 0) := by
  obtain ⟨Q, hQ⟩ := eval_add_eq H W (C c * X ^ n)
  rw [hQ, coeff_add, coeff_add]
  have h2 : ((C c * X ^ n) ^ 2 * Q).coeff r = 0 := by
    rw [show (C c * X ^ n) ^ 2 * Q = X ^ (2 * n) * (C (c ^ 2) * Q) by rw [C_pow]; ring, coeff_X_pow_mul']
    rw [if_neg (by omega)]
  have h1 : (H.derivative.eval W * (C c * X ^ n)).coeff r =
      if r = n then (H.derivative.eval W).coeff 0 * c else 0 := by
    rw [show H.derivative.eval W * (C c * X ^ n) = X ^ n * (H.derivative.eval W * C c) by ring, coeff_X_pow_mul']
    by_cases hrn : r = n
    · subst hrn
      simp
    · rw [if_neg (by omega), if_neg hrn]
  rw [h2, add_zero, h1]

theorem exists_jet (F : Polynomial (Polynomial A)) (w₀ : A)
    (h0 : (F.eval (C w₀)).coeff 0 = 0) (hder : IsUnit ((F.derivative.eval (C w₀)).coeff 0)) (m : ℕ) :
    ∃ W : Polynomial A, W.coeff 0 = w₀ ∧ W.natDegree ≤ m ∧ ∀ r, r ≤ m → (F.eval W).coeff r = 0 := by
  induction m with
  | zero =>
    refine ⟨C w₀, coeff_C_zero, (natDegree_C w₀).le, fun r hr => ?_⟩
    obtain rfl : r = 0 := Nat.le_zero.mp hr
    exact h0
  | succ m ih =>
    obtain ⟨W, hW0, hWdeg, hWr⟩ := ih
    obtain ⟨d, hd⟩ := hder
    have hdW : (F.derivative.eval W).coeff 0 = (F.derivative.eval (C w₀)).coeff 0 :=
      coeff_zero_eval_eq _ _ _ (by rw [hW0, coeff_C_zero])
    refine ⟨W + C (-((F.eval W).coeff (m + 1) * ↑d⁻¹)) * X ^ (m + 1), ?_, ?_, fun r hr => ?_⟩
    · rw [coeff_add, coeff_C_mul_X_pow, if_neg (by omega), add_zero, hW0]
    · refine (natDegree_add_le _ _).trans (max_le (hWdeg.trans (Nat.le_succ m)) ?_)
      exact natDegree_C_mul_X_pow_le _ _
    · rw [coeff_eval_add_C_mul_X_pow F W _ (m + 1) (Nat.succ_pos m) r hr]
      by_cases hrm : r = m + 1
      · subst hrm
        rw [if_pos rfl, hdW, ← hd, mul_neg, mul_left_comm, Units.mul_inv, mul_one, add_neg_cancel]
      · rw [if_neg hrm, add_zero]
        exact hWr r (by omega)

theorem exists_jet_vec (F : Polynomial (Polynomial A)) (w₀ : A)
    (h0 : (F.eval (C w₀)).coeff 0 = 0) (hder : IsUnit ((F.derivative.eval (C w₀)).coeff 0)) (m : ℕ) :
    ∃ w : Fin (m + 1) → A, w 0 = w₀ ∧
      ∀ r : Fin (m + 1), (F.eval (∑ r' : Fin (m + 1), monomial (r' : ℕ) (w r'))).coeff r = 0 := by
  obtain ⟨W, hW0, hWdeg, hWr⟩ := exists_jet F w₀ h0 hder m
  refine ⟨fun r => W.coeff r, hW0, fun r => ?_⟩
  have hW : (∑ r' : Fin (m + 1), monomial (r' : ℕ) (W.coeff r')) = W := by
    conv_rhs => rw [W.as_sum_range' (m + 1) (Nat.lt_succ_of_le hWdeg)]
    rw [Finset.sum_range (fun i => monomial i (W.coeff i))]
  rw [hW]
  exact hWr r (Nat.le_of_lt_succ r.2)

end NewtonJet

theorem solution
    {A : Type*} [CommRing A] (F : Polynomial (Polynomial A)) (w₀ : A)
    (h0 : (F.eval (Polynomial.C w₀)).coeff 0 = 0)
    (hder : IsUnit ((F.derivative.eval (Polynomial.C w₀)).coeff 0)) (m : ℕ) :
    ∃ w : Fin (m + 1) → A, w 0 = w₀ ∧
      ∀ r : Fin (m + 1), (F.eval (∑ r' : Fin (m + 1), Polynomial.monomial (r' : ℕ) (w r'))).coeff r = 0 :=
  NewtonJet.exists_jet_vec F w₀ h0 hder m

end S_Polynomial_exists_coeff_eval_sum_monomial_eq_zero_of_isUnit_derivative
end P2MW

-- merged from Theorems/Thm_Polynomial_exists_coeff_eval_sum_monomial_eq_zero_of_isUnit_derivative.lean
section
set_option autoImplicit false

theorem Polynomial.exists_coeff_eval_sum_monomial_eq_zero_of_isUnit_derivative
    {A : Type*} [CommRing A] (F : Polynomial (Polynomial A)) (w₀ : A)
    (h0 : (F.eval (Polynomial.C w₀)).coeff 0 = 0)
    (hder : IsUnit ((F.derivative.eval (Polynomial.C w₀)).coeff 0)) (m : ℕ) :
    ∃ w : Fin (m + 1) → A, w 0 = w₀ ∧
      ∀ r : Fin (m + 1), (F.eval (∑ r' : Fin (m + 1), Polynomial.monomial (r' : ℕ) (w r'))).coeff r = 0 := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_exists_coeff_eval_sum_monomial_eq_zero_of_isUnit_derivative.solution

end
