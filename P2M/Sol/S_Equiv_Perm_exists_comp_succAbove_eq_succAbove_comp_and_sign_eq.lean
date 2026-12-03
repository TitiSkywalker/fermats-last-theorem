import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Equiv_Perm_exists_comp_succAbove_eq_succAbove_comp_and_sign_eq

set_option autoImplicit false

open Equiv

theorem solution
    {n : ℕ} (σ : Equiv.Perm (Fin (n + 1))) (j : Fin (n + 1)) :
    ∃ τ : Equiv.Perm (Fin n), (∀ k : Fin n, σ (j.succAbove k) = (σ j).succAbove (τ k)) ∧
      Equiv.Perm.sign σ = (-1) ^ ((j : ℕ) + ((σ j) : ℕ)) * Equiv.Perm.sign τ := by
  classical

  set σ' : Equiv.Perm (Fin (n + 1)) := Fin.cycleRange (σ j) * σ * (Fin.cycleRange j)⁻¹ with hσ'
  have hσ'0 : σ' 0 = 0 := by
    show Fin.cycleRange (σ j) (σ ((Fin.cycleRange j).symm 0)) = 0
    rw [Fin.cycleRange_symm_zero, Fin.cycleRange_self]

  set d := Equiv.Perm.decomposeFin σ' with hd
  have hσ'd : σ' = Equiv.Perm.decomposeFin.symm (d.1, d.2) := by
    rw [Prod.mk.eta, hd, Equiv.symm_apply_apply]
  have hd1 : d.1 = 0 := by
    have := Equiv.Perm.decomposeFin_symm_apply_zero d.1 d.2
    rw [← hσ'd, hσ'0] at this
    exact this.symm
  have hsucc : ∀ x : Fin n, σ' x.succ = (d.2 x).succ := by
    intro x
    rw [hσ'd, Equiv.Perm.decomposeFin_symm_apply_succ, hd1, Equiv.swap_self, Equiv.refl_apply]
  refine ⟨d.2, fun k => ?_, ?_⟩
  · have h1 : σ = (Fin.cycleRange (σ j))⁻¹ * σ' * Fin.cycleRange j := by
      rw [hσ']; group
    conv_lhs => rw [h1]
    show (Fin.cycleRange (σ j)).symm (σ' (Fin.cycleRange j (j.succAbove k))) = (σ j).succAbove (d.2 k)
    rw [Fin.cycleRange_succAbove, hsucc, Fin.cycleRange_symm_succ]
  · have hs : Equiv.Perm.sign σ' = Equiv.Perm.sign d.2 := by
      rw [hσ'd, Equiv.Perm.decomposeFin.symm_sign, hd1, if_pos rfl, one_mul]
    have hs' : Equiv.Perm.sign σ' = (-1) ^ ((σ j : Fin (n + 1)) : ℕ) * Equiv.Perm.sign σ * (-1) ^ (j : ℕ) := by
      simp only [hσ', Equiv.Perm.sign_mul, Equiv.Perm.sign_inv, Fin.sign_cycleRange]
    rw [hs'] at hs
    have hu : ∀ m : ℕ, ((-1 : ℤˣ) ^ m) * ((-1 : ℤˣ) ^ m) = 1 := fun m => Int.units_mul_self _
    calc Equiv.Perm.sign σ
        = ((-1) ^ ((σ j : Fin (n + 1)) : ℕ) * (-1) ^ ((σ j : Fin (n + 1)) : ℕ)) * Equiv.Perm.sign σ * ((-1) ^ (j : ℕ) * (-1) ^ (j : ℕ)) := by
          rw [hu, hu, one_mul, mul_one]
      _ = (-1) ^ (j : ℕ) * (-1) ^ ((σ j : Fin (n + 1)) : ℕ) * ((-1) ^ ((σ j : Fin (n + 1)) : ℕ) * Equiv.Perm.sign σ * (-1) ^ (j : ℕ)) := by
          simp only [mul_comm, mul_assoc, mul_left_comm]
      _ = (-1) ^ ((j : ℕ) + ((σ j : Fin (n + 1)) : ℕ)) * Equiv.Perm.sign d.2 := by
          rw [hs]
          congr 1
          exact (pow_add _ _ _).symm

end S_Equiv_Perm_exists_comp_succAbove_eq_succAbove_comp_and_sign_eq
end P2MW

-- merged from Theorems/Thm_Equiv_Perm_exists_comp_succAbove_eq_succAbove_comp_and_sign_eq.lean
section
set_option autoImplicit false
theorem Equiv.Perm.exists_comp_succAbove_eq_succAbove_comp_and_sign_eq
    {n : ℕ} (σ : Equiv.Perm (Fin (n + 1))) (j : Fin (n + 1)) :
    ∃ τ : Equiv.Perm (Fin n), (∀ k : Fin n, σ (j.succAbove k) = (σ j).succAbove (τ k)) ∧
      Equiv.Perm.sign σ = (-1) ^ ((j : ℕ) + ((σ j) : ℕ)) * Equiv.Perm.sign τ := by p2m_exact_reverting @_root_.P2MW.S_Equiv_Perm_exists_comp_succAbove_eq_succAbove_comp_and_sign_eq.solution

end
