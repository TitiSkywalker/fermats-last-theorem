import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_exists_det_of_apply_ne_zero_of_linearIndependent

set_option autoImplicit false

namespace KcUnisolvence

open Matrix

variable {𝕜 : Type*} [Field 𝕜] {X : Type*}

theorem det_eval_snoc {n : ℕ} (f : Fin (n + 1) → X → 𝕜) (x' : Fin n → X) (y : X) :
    (Matrix.of fun i j : Fin (n + 1) => f j (Fin.snoc (α := fun _ => X) x' y i)).det =
      ∑ j : Fin (n + 1), ((-1 : 𝕜) ^ ((Fin.last n : ℕ) + (j : ℕ)) *
        (Matrix.of fun i k : Fin n => f (j.succAbove k) (x' i)).det) * f j y := by
  rw [Matrix.det_succ_row _ (Fin.last n)]
  refine Finset.sum_congr rfl fun j _ => ?_
  have h1 : (Matrix.of fun i j : Fin (n + 1) => f j (Fin.snoc (α := fun _ => X) x' y i)) (Fin.last n) j = f j y := by
    simp [Matrix.of_apply, Fin.snoc_last]
  have h2 : (Matrix.of fun i j : Fin (n + 1) => f j (Fin.snoc (α := fun _ => X) x' y i)).submatrix (Fin.last n).succAbove j.succAbove =
      Matrix.of fun i k : Fin n => f (j.succAbove k) (x' i) := by
    ext i k
    simp [Matrix.submatrix_apply, Matrix.of_apply, Fin.succAbove_last, Fin.snoc_castSucc]
  rw [h1, h2]
  ring

theorem exists_det_ne_zero :
    ∀ {n : ℕ} (f : Fin n → X → 𝕜), LinearIndependent 𝕜 f →
      ∃ x : Fin n → X, (Matrix.of fun i j : Fin n => f j (x i)).det ≠ 0
  | 0, f, _ => ⟨Fin.elim0, by simp [Matrix.det_fin_zero]⟩
  | n + 1, f, hf => by
    have hf' : LinearIndependent 𝕜 (fun j : Fin n => f (Fin.castSucc j)) :=
      hf.comp _ (Fin.castSucc_injective n)
    obtain ⟨x', hx'⟩ := exists_det_ne_zero (fun j : Fin n => f (Fin.castSucc j)) hf'

    let c : Fin (n + 1) → 𝕜 := fun j => (-1 : 𝕜) ^ ((Fin.last n : ℕ) + (j : ℕ)) *
      (Matrix.of fun i k : Fin n => f (j.succAbove k) (x' i)).det
    have hclast : c (Fin.last n) ≠ 0 := by
      show (-1 : 𝕜) ^ ((Fin.last n : ℕ) + ((Fin.last n : Fin (n + 1)) : ℕ)) *
        (Matrix.of fun i k : Fin n => f ((Fin.last n).succAbove k) (x' i)).det ≠ 0
      refine mul_ne_zero (pow_ne_zero _ (neg_ne_zero.2 one_ne_zero)) ?_
      simpa only [Fin.succAbove_last] using hx'
    by_contra hall
    push Not at hall

    have hsum : ∑ j : Fin (n + 1), c j • f j = 0 := by
      funext y
      have := hall (Fin.snoc (α := fun _ => X) x' y)
      rw [det_eval_snoc] at this
      simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] using this
    exact hclast (Fintype.linearIndependent_iff.1 hf c hsum (Fin.last n))

theorem exists_det_ne_zero_fintype {ι : Type*} [Fintype ι] [DecidableEq ι] (f : ι → X → 𝕜)
    (hf : LinearIndependent 𝕜 f) :
    ∃ x : ι → X, (Matrix.of fun i j : ι => f j (x i)).det ≠ 0 := by
  classical
  let e : ι ≃ Fin (Fintype.card ι) := Fintype.equivFin ι
  have hf' : LinearIndependent 𝕜 (fun k : Fin (Fintype.card ι) => f (e.symm k)) :=
    hf.comp _ e.symm.injective
  obtain ⟨x, hx⟩ := exists_det_ne_zero (fun k : Fin (Fintype.card ι) => f (e.symm k)) hf'
  refine ⟨fun i => x (e i), ?_⟩
  have h : (Matrix.of fun i j : ι => f j (x (e i))) =
      (Matrix.of fun k l : Fin (Fintype.card ι) => f (e.symm l) (x k)).submatrix e e := by
    ext i j
    simp [Matrix.submatrix_apply]
  rw [h, Matrix.det_submatrix_equiv_self]
  exact hx

end KcUnisolvence

theorem solution
    {𝕜 : Type*} [Field 𝕜] {X : Type*} {ι : Type*} [Fintype ι] [DecidableEq ι]
    (f : ι → X → 𝕜) (hf : LinearIndependent 𝕜 f) :
    ∃ x : ι → X, (Matrix.of fun i j : ι => f j (x i)).det ≠ 0 :=
  KcUnisolvence.exists_det_ne_zero_fintype f hf

end S_exists_det_of_apply_ne_zero_of_linearIndependent
end P2MW

-- merged from Theorems/Thm_exists_det_of_apply_ne_zero_of_linearIndependent.lean
section
set_option autoImplicit false

theorem exists_det_of_apply_ne_zero_of_linearIndependent
    {𝕜 : Type*} [Field 𝕜] {X : Type*} {ι : Type*} [Fintype ι] [DecidableEq ι]
    (f : ι → X → 𝕜) (hf : LinearIndependent 𝕜 f) :
    ∃ x : ι → X, (Matrix.of fun i j : ι => f j (x i)).det ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_exists_det_of_apply_ne_zero_of_linearIndependent.solution

end
