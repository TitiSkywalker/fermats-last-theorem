import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LanglandsTunnell_CubicInduction_inducedPicture_act_diag_row_eq_and_harmonic_split

set_option autoImplicit false

namespace WsC
namespace O4

open MvPolynomial

noncomputable section

abbrev R9 := MvPolynomial (Fin 3 × Fin 3) ℂ

def act (ν : Fin 3 → ℂ) (c d : Fin 3) (p : R9) : R9 :=
  (∑ a : Fin 3, MvPolynomial.C (ν a + (![1, 0, -1] : Fin 3 → ℂ) a) *
      (MvPolynomial.X (a, c) * MvPolynomial.X (a, d))) * p +
  ∑ i : Fin 3, ∑ j : Fin 3,
    (∑ m : Fin 3,
      (if m < i then MvPolynomial.X (i, c) * MvPolynomial.X (m, d)
        else if i < m then -(MvPolynomial.X (m, c) * MvPolynomial.X (i, d))
        else (0 : MvPolynomial (Fin 3 × Fin 3) ℂ)) * MvPolynomial.X (m, j)) *
      MvPolynomial.pderiv (i, j) p

def γ (ν : Fin 3 → ℂ) (m : Fin 3) (c : Fin 3) : ℂ :=
  ν c + (![1, 0, -1] : Fin 3 → ℂ) c + (if c < m then (1 : ℂ) else if m < c then (-1 : ℂ) else 0)

def lam (ν : Fin 3 → ℂ) (m : Fin 3) : ℂ := (ν 0 + ν 1 + ν 2 + 2 * ν m) / 5

def p₃ (ν : Fin 3 → ℂ) (m : Fin 3) : MvPolynomial (Fin 3) ℂ :=
  MvPolynomial.X m * ∑ c : Fin 3, MvPolynomial.C (γ ν m c - lam ν m) * MvPolynomial.X c ^ 2

theorem pdX (i j a b : Fin 3) :
    pderiv (i, j) (X (a, b) : R9) = if a = i ∧ b = j then 1 else 0 := by
  classical
  rw [pderiv_X, Pi.single_apply]
  simp only [Prod.mk.injEq]

theorem lt01 : (0 : Fin 3) < 1 := by decide
theorem lt02 : (0 : Fin 3) < 2 := by decide
theorem lt12 : (1 : Fin 3) < 2 := by decide
theorem nlt10 : ¬ (1 : Fin 3) < 0 := by decide
theorem nlt20 : ¬ (2 : Fin 3) < 0 := by decide
theorem nlt21 : ¬ (2 : Fin 3) < 1 := by decide
theorem ne01 : (0 : Fin 3) ≠ 1 := by decide
theorem ne10 : (1 : Fin 3) ≠ 0 := by decide
theorem ne02 : (0 : Fin 3) ≠ 2 := by decide
theorem ne20 : (2 : Fin 3) ≠ 0 := by decide
theorem ne12 : (1 : Fin 3) ≠ 2 := by decide
theorem ne21 : (2 : Fin 3) ≠ 1 := by decide
theorem rho0 : (![1, 0, -1] : Fin 3 → ℂ) 0 = 1 := rfl
theorem rho1 : (![1, 0, -1] : Fin 3 → ℂ) 1 = 0 := rfl
theorem rho2 : (![1, 0, -1] : Fin 3 → ℂ) 2 = -1 := rfl

theorem part1 (ν : Fin 3 → ℂ) (m a : Fin 3) :
    act ν a a (X (m, a)) = X (m, a) * ∑ c : Fin 3, C (γ ν m c) * X (c, a) ^ 2 := by
  have hm : m = 0 ∨ m = 1 ∨ m = 2 := by fin_cases m <;> simp
  have ha : a = 0 ∨ a = 1 ∨ a = 2 := by fin_cases a <;> simp
  rcases hm with rfl | rfl | rfl <;> rcases ha with rfl | rfl | rfl <;>
  · simp only [act, γ, Fin.sum_univ_three, lt01, lt02, lt12, nlt10, nlt20, nlt21, lt_self_iff_false,
      if_true, if_false, pdX, ne01, ne10, ne02, ne20, ne12, ne21, and_true, and_false, true_and,
      false_and, mul_one, mul_zero, zero_mul, add_zero, zero_add, rho0, rho1, rho2,
      map_add, map_neg, map_one, map_zero]
    ring

theorem part2 (ν : Fin 3 → ℂ) (m a : Fin 3) :
    X (m, a) * ∑ c : Fin 3, C (γ ν m c) * X (c, a) ^ 2 =
      C (lam ν m) * X (m, a) * (∑ c : Fin 3, X (c, a) ^ 2) +
        aeval (fun b : Fin 3 => (X (b, a) : R9)) (p₃ ν m) := by
  simp only [p₃, Fin.sum_univ_three, map_mul, map_add, map_sub, map_pow, aeval_X, aeval_C,
    MvPolynomial.algebraMap_eq]
  ring

theorem lapl (m : Fin 3) (g : Fin 3 → ℂ) :
    (∑ i : Fin 3, pderiv i (pderiv i (X m * ∑ c : Fin 3, C (g c) * (X c : MvPolynomial (Fin 3) ℂ) ^ 2))) =
      C (2 * (g 0 + g 1 + g 2) + 4 * g m) * X m := by
  have hm : m = 0 ∨ m = 1 ∨ m = 2 := by fin_cases m <;> simp
  rcases hm with rfl | rfl | rfl <;>
  · simp only [Fin.sum_univ_three, pow_two, pderiv_mul, pderiv_C, pderiv_X_self,
      pderiv_X_of_ne ne01, pderiv_X_of_ne ne10, pderiv_X_of_ne ne02, pderiv_X_of_ne ne20,
      pderiv_X_of_ne ne12, pderiv_X_of_ne ne21, map_add, map_mul, map_zero, Derivation.map_one_eq_zero,
      zero_mul, mul_zero, one_mul, mul_one, zero_add, add_zero]
    simp only [map_add, map_mul, map_ofNat]
    ring

theorem part3 (ν : Fin 3 → ℂ) (m : Fin 3) :
    (∑ i : Fin 3, pderiv i (pderiv i (p₃ ν m))) = 0 := by
  unfold p₃
  rw [lapl m (fun c => γ ν m c - lam ν m)]
  have h : 2 * ((γ ν m 0 - lam ν m) + (γ ν m 1 - lam ν m) + (γ ν m 2 - lam ν m)) + 4 * (γ ν m m - lam ν m) = 0 := by
    have hm : m = 0 ∨ m = 1 ∨ m = 2 := by fin_cases m <;> simp
    rcases hm with rfl | rfl | rfl <;>
    · simp only [γ, lam, lt01, lt02, lt12, nlt10, nlt20, nlt21, lt_self_iff_false, if_true, if_false,
        rho0, rho1, rho2]
      ring
  rw [h, map_zero, zero_mul]

theorem main
    (ν : Fin 3 → ℂ) (m a : Fin 3) :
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
    let γ : Fin 3 → ℂ := fun c => ν c + (![1, 0, -1] : Fin 3 → ℂ) c + (if c < m then (1 : ℂ) else if m < c then (-1 : ℂ) else 0)
    let lam : ℂ := (ν 0 + ν 1 + ν 2 + 2 * ν m) / 5
    let p₃ : MvPolynomial (Fin 3) ℂ :=
      MvPolynomial.X m * ∑ c : Fin 3, MvPolynomial.C (γ c - lam) * MvPolynomial.X c ^ 2
    act ν a a (MvPolynomial.X (m, a)) =
        MvPolynomial.X (m, a) * ∑ c : Fin 3, MvPolynomial.C (γ c) * MvPolynomial.X (c, a) ^ 2 ∧
      MvPolynomial.X (m, a) * ∑ c : Fin 3, MvPolynomial.C (γ c) * MvPolynomial.X (c, a) ^ 2 =
        MvPolynomial.C lam * MvPolynomial.X (m, a) * (∑ c : Fin 3, MvPolynomial.X (c, a) ^ 2) +
          MvPolynomial.aeval (fun b : Fin 3 => (MvPolynomial.X (b, a) : MvPolynomial (Fin 3 × Fin 3) ℂ)) p₃ ∧
      (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i p₃)) = 0 := by
  intro act' γ' lam' p₃'
  exact ⟨part1 ν m a, part2 ν m a, part3 ν m⟩

end

end WsC.O4

theorem solution
    (ν : Fin 3 → ℂ) (m a : Fin 3) :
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
    let γ : Fin 3 → ℂ := fun c => ν c + (![1, 0, -1] : Fin 3 → ℂ) c + (if c < m then (1 : ℂ) else if m < c then (-1 : ℂ) else 0)
    let lam : ℂ := (ν 0 + ν 1 + ν 2 + 2 * ν m) / 5
    let p₃ : MvPolynomial (Fin 3) ℂ :=
      MvPolynomial.X m * ∑ c : Fin 3, MvPolynomial.C (γ c - lam) * MvPolynomial.X c ^ 2
    act ν a a (MvPolynomial.X (m, a)) =
        MvPolynomial.X (m, a) * ∑ c : Fin 3, MvPolynomial.C (γ c) * MvPolynomial.X (c, a) ^ 2 ∧
      MvPolynomial.X (m, a) * ∑ c : Fin 3, MvPolynomial.C (γ c) * MvPolynomial.X (c, a) ^ 2 =
        MvPolynomial.C lam * MvPolynomial.X (m, a) * (∑ c : Fin 3, MvPolynomial.X (c, a) ^ 2) +
          MvPolynomial.aeval (fun b : Fin 3 => (MvPolynomial.X (b, a) : MvPolynomial (Fin 3 × Fin 3) ℂ)) p₃ ∧
      (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i p₃)) = 0 := by
  exact WsC.O4.main ν m a

end S_LanglandsTunnell_CubicInduction_inducedPicture_act_diag_row_eq_and_harmonic_split
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_CubicInduction_inducedPicture_act_diag_row_eq_and_harmonic_split.lean
section
set_option autoImplicit false

theorem LanglandsTunnell.CubicInduction.inducedPicture_act_diag_row_eq_and_harmonic_split
    (ν : Fin 3 → ℂ) (m a : Fin 3) :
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
    let γ : Fin 3 → ℂ := fun c => ν c + (![1, 0, -1] : Fin 3 → ℂ) c + (if c < m then (1 : ℂ) else if m < c then (-1 : ℂ) else 0)
    let lam : ℂ := (ν 0 + ν 1 + ν 2 + 2 * ν m) / 5
    let p₃ : MvPolynomial (Fin 3) ℂ :=
      MvPolynomial.X m * ∑ c : Fin 3, MvPolynomial.C (γ c - lam) * MvPolynomial.X c ^ 2
    act ν a a (MvPolynomial.X (m, a)) =
        MvPolynomial.X (m, a) * ∑ c : Fin 3, MvPolynomial.C (γ c) * MvPolynomial.X (c, a) ^ 2 ∧
      MvPolynomial.X (m, a) * ∑ c : Fin 3, MvPolynomial.C (γ c) * MvPolynomial.X (c, a) ^ 2 =
        MvPolynomial.C lam * MvPolynomial.X (m, a) * (∑ c : Fin 3, MvPolynomial.X (c, a) ^ 2) +
          MvPolynomial.aeval (fun b : Fin 3 => (MvPolynomial.X (b, a) : MvPolynomial (Fin 3 × Fin 3) ℂ)) p₃ ∧
      (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i p₃)) = 0 := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_inducedPicture_act_diag_row_eq_and_harmonic_split.solution

end
