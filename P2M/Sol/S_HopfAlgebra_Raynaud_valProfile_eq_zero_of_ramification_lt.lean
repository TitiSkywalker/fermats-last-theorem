import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FintypeCat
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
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

namespace P2MW.S_HopfAlgebra_Raynaud_valProfile_eq_zero_of_ramification_lt

set_option autoImplicit false

namespace HopfAlgebra
namespace Raynaud
namespace ValProfile
p2m_open "HopfAlgebra"

theorem exists_pred_le_of_nonneg_of_ne_zero {r p : ℕ} (hp : 1 ≤ p)
    {n n' : Fin (r + 1) → ℕ} {a : Fin (r + 1) → ℤ}
    (hprof : ∀ i : Fin (r + 1), (n' i : ℤ) = p * a i + (n i : ℤ) - a (i + 1))
    (hpos : ∀ i, 0 ≤ a i) (hne : ∃ i, a i ≠ 0) :
    ∃ i, (p : ℤ) - 1 ≤ (n' i : ℤ) := by
  obtain ⟨i, -, hmax⟩ := Finset.exists_max_image (Finset.univ : Finset (Fin (r + 1))) a
    ⟨0, Finset.mem_univ 0⟩
  refine ⟨i, ?_⟩
  obtain ⟨j, hj⟩ := hne
  have hj1 : 1 ≤ a j := lt_of_le_of_ne (hpos j) (Ne.symm hj)
  have hi1 : 1 ≤ a i := le_trans hj1 (hmax j (Finset.mem_univ j))
  have hsucc : a (i + 1) ≤ a i := hmax (i + 1) (Finset.mem_univ (i + 1))
  have h4 := hprof i
  have hni : (0 : ℤ) ≤ (n i : ℤ) := Int.natCast_nonneg _
  have hp1 : (1 : ℤ) ≤ (p : ℤ) := by exact_mod_cast hp

  have hfactor : ((p : ℤ) - 1) * 1 ≤ ((p : ℤ) - 1) * a i :=
    mul_le_mul_of_nonneg_left hi1 (by omega)
  have hexp : ((p : ℤ) - 1) * a i = (p : ℤ) * a i - a i := by ring
  rw [mul_one, hexp] at hfactor
  omega

end HopfAlgebra.Raynaud.ValProfile

open HopfAlgebra.Raynaud.ValProfile in
theorem solution
    {r p e : ℕ} (hpe : e + 1 < p)
    {n n' : Fin (r + 1) → ℕ} {a : Fin (r + 1) → ℤ}
    (hprof : ∀ i : Fin (r + 1), (n' i : ℤ) = p * a i + (n i : ℤ) - a (i + 1))
    (hpos : ∀ i, 0 ≤ a i) (hbound : ∀ i, n' i ≤ e) :
    ∀ i, a i = 0 := by
  intro i
  by_contra hne0
  have hp1 : 1 ≤ p := by omega
  obtain ⟨j, hj⟩ := exists_pred_le_of_nonneg_of_ne_zero hp1 hprof hpos ⟨i, hne0⟩
  have hb : (n' j : ℤ) ≤ (e : ℤ) := by exact_mod_cast hbound j
  have hep : (e : ℤ) + 1 < (p : ℤ) := by exact_mod_cast hpe
  omega

end S_HopfAlgebra_Raynaud_valProfile_eq_zero_of_ramification_lt
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_Raynaud_valProfile_eq_zero_of_ramification_lt.lean
section
theorem HopfAlgebra.Raynaud.valProfile_eq_zero_of_ramification_lt
    {r p e : ℕ} (hpe : e + 1 < p)
    {n n' : Fin (r + 1) → ℕ} {a : Fin (r + 1) → ℤ}
    (hprof : ∀ i : Fin (r + 1), (n' i : ℤ) = p * a i + (n i : ℤ) - a (i + 1))
    (hpos : ∀ i, 0 ≤ a i) (hbound : ∀ i, n' i ≤ e) :
    ∀ i, a i = 0 := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_Raynaud_valProfile_eq_zero_of_ramification_lt.solution

end
