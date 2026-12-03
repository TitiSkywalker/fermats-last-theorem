import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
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
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LanglandsTunnell_CubicInduction_eval_inducedPicture_act_eq_zero_of_forall_eval_orthogonal_eq_zero

set_option autoImplicit false

namespace WsC
namespace O6

open MvPolynomial

noncomputable section

abbrev R9 := MvPolynomial (Fin 3 × Fin 3) ℂ

def orth (o : Fin 3 → Fin 3 → ℝ) : Prop := ∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0
def pt (o : Fin 3 → Fin 3 → ℝ) : Fin 3 × Fin 3 → ℂ := fun ij => ((o ij.1 ij.2 : ℝ) : ℂ)

def act (ν : Fin 3 → ℂ) (c d : Fin 3) (p : R9) : R9 :=
  (∑ a : Fin 3, MvPolynomial.C (ν a + (![1, 0, -1] : Fin 3 → ℂ) a) *
      (MvPolynomial.X (a, c) * MvPolynomial.X (a, d))) * p +
  ∑ i : Fin 3, ∑ j : Fin 3,
    (∑ m : Fin 3,
      (if m < i then MvPolynomial.X (i, c) * MvPolynomial.X (m, d)
        else if i < m then -(MvPolynomial.X (m, c) * MvPolynomial.X (i, d))
        else (0 : MvPolynomial (Fin 3 × Fin 3) ℂ)) * MvPolynomial.X (m, j)) *
      MvPolynomial.pderiv (i, j) p

theorem hasDerivAt_eval {σ : Type} [Fintype σ] [DecidableEq σ] (P : MvPolynomial σ ℂ)
    (x : ℝ → σ → ℂ) (x' : σ → ℂ) (t₀ : ℝ) (hx : ∀ k, HasDerivAt (fun t => x t k) (x' k) t₀) :
    HasDerivAt (fun t => eval (x t) P) (∑ k, eval (x t₀) (pderiv k P) * x' k) t₀ := by
  induction P using MvPolynomial.induction_on with
  | C a =>
    simp only [eval_C, pderiv_C, map_zero, zero_mul, Finset.sum_const_zero]
    exact hasDerivAt_const t₀ a
  | add p q hp hq =>
    simp only [map_add]
    refine (hp.fun_add hq).congr_deriv ?_
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun k _ => ?_)
    ring
  | mul_X p k hp =>
    simp only [map_mul, eval_X]
    refine (hp.fun_mul (hx k)).congr_deriv ?_
    simp only [pderiv_mul, pderiv_X, map_add, map_mul, eval_X]
    have h1 : ∀ k' : σ, (eval (x t₀) (pderiv k' p) * x t₀ k +
        eval (x t₀) p * eval (x t₀) (Pi.single (M := fun _ => MvPolynomial σ ℂ) k' 1 k)) * x' k' =
        eval (x t₀) (pderiv k' p) * x' k' * x t₀ k + (if k = k' then eval (x t₀) p * x' k' else 0) := by
      intro k'
      rw [Pi.single_apply]
      split_ifs with h
      · rw [map_one]; ring
      · rw [map_zero]; ring
    rw [Finset.sum_congr rfl (fun k' _ => h1 k'), Finset.sum_add_distrib, Finset.sum_ite_eq,
      ← Finset.sum_mul]
    simp

def oR (i m : Fin 3) (o : Fin 3 → Fin 3 → ℝ) (t : ℝ) : Fin 3 → Fin 3 → ℝ :=
  fun a j => if a = i then Real.cos t * o i j + Real.sin t * o m j
    else if a = m then -Real.sin t * o i j + Real.cos t * o m j else o a j

theorem oR_zero (i m : Fin 3) (o : Fin 3 → Fin 3 → ℝ) : oR i m o 0 = o := by
  funext a j
  simp only [oR, Real.cos_zero, Real.sin_zero, one_mul, zero_mul, add_zero, neg_zero, zero_add]
  split_ifs with h1 h2
  · rw [h1]
  · rw [h2]
  · rfl

theorem oR_orth (i m : Fin 3) (him : i ≠ m) (o : Fin 3 → Fin 3 → ℝ) (ho : orth o) (t : ℝ) :
    orth (oR i m o t) := by
  intro p q
  rw [← ho p q, ← sub_eq_zero, ← Finset.sum_sub_distrib]
  have hpt : ∀ a, oR i m o t a p * oR i m o t a q - o a p * o a q =
      (if a = i then (Real.cos t * o i p + Real.sin t * o m p) * (Real.cos t * o i q + Real.sin t * o m q)
        - o i p * o i q else 0) +
      (if a = m then (-Real.sin t * o i p + Real.cos t * o m p) * (-Real.sin t * o i q + Real.cos t * o m q)
        - o m p * o m q else 0) := by
    intro a
    simp only [oR]
    by_cases hai : a = i
    · have ham : a ≠ m := hai ▸ (hai.symm ▸ him)
      simp [hai, him]
    · by_cases ham : a = m
      · simp [ham, him.symm]
      · simp [hai, ham]
  rw [Finset.sum_congr rfl (fun a _ => hpt a), Finset.sum_add_distrib, Finset.sum_ite_eq',
    Finset.sum_ite_eq']
  simp only [Finset.mem_univ, if_true]
  linear_combination (o i p * o i q + o m p * o m q) * Real.cos_sq_add_sin_sq t

theorem hasDerivAt_oR (i m : Fin 3) (o : Fin 3 → Fin 3 → ℝ) (a j : Fin 3) :
    HasDerivAt (fun t => ((oR i m o t a j : ℝ) : ℂ))
      (((if a = i then o m j else if a = m then -o i j else 0 : ℝ) : ℂ)) 0 := by
  apply HasDerivAt.ofReal_comp
  simp only [oR]
  split_ifs with h1 h2
  · have := ((Real.hasDerivAt_cos 0).mul_const (o i j)).fun_add ((Real.hasDerivAt_sin 0).mul_const (o m j))
    simpa using this
  · have := ((Real.hasDerivAt_sin 0).fun_neg.mul_const (o i j)).fun_add ((Real.hasDerivAt_cos 0).mul_const (o m j))
    simpa [neg_mul] using this
  · exact hasDerivAt_const 0 (o a j)

theorem tangential (P : R9)
    (hP : ∀ o : Fin 3 → Fin 3 → ℝ, orth o → eval (pt o) P = 0)
    (o : Fin 3 → Fin 3 → ℝ) (ho : orth o) (i m : Fin 3) (him : i ≠ m) :
    ∑ j : Fin 3, (((o m j : ℝ) : ℂ) * eval (pt o) (pderiv (i, j) P) -
      ((o i j : ℝ) : ℂ) * eval (pt o) (pderiv (m, j) P)) = 0 := by
  classical
  set x : ℝ → Fin 3 × Fin 3 → ℂ := fun t => pt (oR i m o t) with hx
  set x' : Fin 3 × Fin 3 → ℂ := fun aj => ((if aj.1 = i then o m aj.2 else if aj.1 = m then -o i aj.2 else 0 : ℝ) : ℂ)
    with hx'
  have hxd : ∀ k, HasDerivAt (fun t => x t k) (x' k) 0 := fun k => hasDerivAt_oR i m o k.1 k.2
  have hD := hasDerivAt_eval P x x' 0 hxd
  have hzero : (fun t => eval (x t) P) = fun _ => 0 := by
    funext t; exact hP _ (oR_orth i m him o ho t)
  rw [hzero] at hD
  have h0 := (hasDerivAt_const (0 : ℝ) (0 : ℂ)).unique hD
  have hx0 : x 0 = pt o := by simp only [hx, oR_zero]
  rw [hx0, Fintype.sum_prod_type] at h0
  have hpt : ∀ a : Fin 3, ∑ j : Fin 3, eval (pt o) (pderiv (a, j) P) * x' (a, j) =
      (if a = i then ∑ j : Fin 3, ((o m j : ℝ) : ℂ) * eval (pt o) (pderiv (i, j) P) else 0) +
      (if a = m then ∑ j : Fin 3, -(((o i j : ℝ) : ℂ) * eval (pt o) (pderiv (m, j) P)) else 0) := by
    intro a
    by_cases hai : a = i
    · rw [if_pos hai, if_neg (fun h => him (hai.symm.trans h)), add_zero, hai]
      refine Finset.sum_congr rfl (fun j _ => ?_)
      simp [hx', mul_comm]
    · by_cases ham : a = m
      · rw [if_neg hai, if_pos ham, zero_add, ham]
        refine Finset.sum_congr rfl (fun j _ => ?_)
        simp [hx', him.symm, mul_comm]
      · rw [if_neg hai, if_neg ham, add_zero]
        refine Finset.sum_eq_zero (fun j _ => ?_)
        simp [hx', hai, ham]
  rw [Finset.sum_congr rfl (fun a _ => hpt a), Finset.sum_add_distrib, Finset.sum_ite_eq',
    Finset.sum_ite_eq'] at h0
  simp only [Finset.mem_univ, if_true, ← Finset.sum_add_distrib] at h0
  rw [h0]
  refine Finset.sum_congr rfl (fun j _ => by ring)

theorem lt01 : (0 : Fin 3) < 1 := by decide
theorem lt02 : (0 : Fin 3) < 2 := by decide
theorem lt12 : (1 : Fin 3) < 2 := by decide
theorem nlt10 : ¬ (1 : Fin 3) < 0 := by decide
theorem nlt20 : ¬ (2 : Fin 3) < 0 := by decide
theorem nlt21 : ¬ (2 : Fin 3) < 1 := by decide

theorem main
    (ν : Fin 3 → ℂ) (c d : Fin 3) (P : MvPolynomial (Fin 3 × Fin 3) ℂ)
    (hP : ∀ o : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) → MvPolynomial.eval (fun ij : Fin 3 × Fin 3 => ((o ij.1 ij.2 : ℝ) : ℂ)) P = 0)
    (o : Fin 3 → Fin 3 → ℝ) (ho : (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0)) :
    let act : (Fin 3 → ℂ) → Fin 3 → Fin 3 →
        MvPolynomial (Fin 3 × Fin 3) ℂ → MvPolynomial (Fin 3 × Fin 3) ℂ :=
      fun ν c d p =>
        (∑ a : Fin 3, MvPolynomial.C (ν a + (![1, 0, -1] : Fin 3 → ℂ) a) *
            (MvPolynomial.X (a, c) * MvPolynomial.X (a, d))) * p +
        ∑ i : Fin 3, ∑ j : Fin 3,
          (∑ m : Fin 3,
            (if m < i then MvPolynomial.X (i, c) * MvPolynomial.X (m, d)
              else if i < m then -(MvPolynomial.X (m, c) * MvPolynomial.X (i, d))
              else (0 : MvPolynomial (Fin 3 × Fin 3) ℂ)) * MvPolynomial.X (m, j)) *
            MvPolynomial.pderiv (i, j) p
    MvPolynomial.eval (fun ij : Fin 3 × Fin 3 => ((o ij.1 ij.2 : ℝ) : ℂ)) (act ν c d P) = 0 := by
  intro act'
  show eval (pt o) (act ν c d P) = 0
  have h0 : eval (pt o) P = 0 := hP o ho
  have D10 := tangential P hP o ho 1 0 (by decide)
  have D20 := tangential P hP o ho 2 0 (by decide)
  have D21 := tangential P hP o ho 2 1 (by decide)
  simp only [Fin.sum_univ_three] at D10 D20 D21
  simp only [act, Fin.sum_univ_three, map_add, map_mul, map_sum, map_neg, map_zero, eval_X, eval_C,
    lt01, lt02, lt12, nlt10, nlt20, nlt21, lt_self_iff_false, if_true, if_false, h0, mul_zero, zero_add,
    zero_mul, add_zero]
  simp only [pt] at D10 D20 D21 ⊢
  linear_combination (((o 1 c : ℝ) : ℂ) * ((o 0 d : ℝ) : ℂ)) * D10 + (((o 2 c : ℝ) : ℂ) * ((o 0 d : ℝ) : ℂ)) * D20 +
    (((o 2 c : ℝ) : ℂ) * ((o 1 d : ℝ) : ℂ)) * D21

end

end WsC.O6

theorem solution
    (ν : Fin 3 → ℂ) (c d : Fin 3) (P : MvPolynomial (Fin 3 × Fin 3) ℂ)
    (hP : ∀ o : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) → MvPolynomial.eval (fun ij : Fin 3 × Fin 3 => ((o ij.1 ij.2 : ℝ) : ℂ)) P = 0)
    (o : Fin 3 → Fin 3 → ℝ) (ho : (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0)) :
    let act : (Fin 3 → ℂ) → Fin 3 → Fin 3 →
        MvPolynomial (Fin 3 × Fin 3) ℂ → MvPolynomial (Fin 3 × Fin 3) ℂ :=
      fun ν c d p =>
        (∑ a : Fin 3, MvPolynomial.C (ν a + (![1, 0, -1] : Fin 3 → ℂ) a) *
            (MvPolynomial.X (a, c) * MvPolynomial.X (a, d))) * p +
        ∑ i : Fin 3, ∑ j : Fin 3,
          (∑ m : Fin 3,
            (if m < i then MvPolynomial.X (i, c) * MvPolynomial.X (m, d)
              else if i < m then -(MvPolynomial.X (m, c) * MvPolynomial.X (i, d))
              else (0 : MvPolynomial (Fin 3 × Fin 3) ℂ)) * MvPolynomial.X (m, j)) *
            MvPolynomial.pderiv (i, j) p
    MvPolynomial.eval (fun ij : Fin 3 × Fin 3 => ((o ij.1 ij.2 : ℝ) : ℂ)) (act ν c d P) = 0 := by
  exact WsC.O6.main ν c d P hP o ho

end S_LanglandsTunnell_CubicInduction_eval_inducedPicture_act_eq_zero_of_forall_eval_orthogonal_eq_zero
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_CubicInduction_eval_inducedPicture_act_eq_zero_of_forall_eval_orthogonal_eq_zero.lean
section
set_option autoImplicit false

theorem LanglandsTunnell.CubicInduction.eval_inducedPicture_act_eq_zero_of_forall_eval_orthogonal_eq_zero
    (ν : Fin 3 → ℂ) (c d : Fin 3) (P : MvPolynomial (Fin 3 × Fin 3) ℂ)
    (hP : ∀ o : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) → MvPolynomial.eval (fun ij : Fin 3 × Fin 3 => ((o ij.1 ij.2 : ℝ) : ℂ)) P = 0)
    (o : Fin 3 → Fin 3 → ℝ) (ho : (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0)) :
    let act : (Fin 3 → ℂ) → Fin 3 → Fin 3 →
        MvPolynomial (Fin 3 × Fin 3) ℂ → MvPolynomial (Fin 3 × Fin 3) ℂ :=
      fun ν c d p =>
        (∑ a : Fin 3, MvPolynomial.C (ν a + (![1, 0, -1] : Fin 3 → ℂ) a) *
            (MvPolynomial.X (a, c) * MvPolynomial.X (a, d))) * p +
        ∑ i : Fin 3, ∑ j : Fin 3,
          (∑ m : Fin 3,
            (if m < i then MvPolynomial.X (i, c) * MvPolynomial.X (m, d)
              else if i < m then -(MvPolynomial.X (m, c) * MvPolynomial.X (i, d))
              else (0 : MvPolynomial (Fin 3 × Fin 3) ℂ)) * MvPolynomial.X (m, j)) *
            MvPolynomial.pderiv (i, j) p
    MvPolynomial.eval (fun ij : Fin 3 × Fin 3 => ((o ij.1 ij.2 : ℝ) : ℂ)) (act ν c d P) = 0 := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_eval_inducedPicture_act_eq_zero_of_forall_eval_orthogonal_eq_zero.solution

end
