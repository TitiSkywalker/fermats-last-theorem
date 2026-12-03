import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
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
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CerednikDrinfeld_apply_apply_sub_apply_add_smul_eq_zero_of_reduction

set_option autoImplicit false

theorem solution
    {J P : Type*} [AddCommGroup J] [AddCommGroup P]
    (D : AddSubgroup J) (g T : J → J) (hg : ∀ t ∈ D, g t ∈ D) (hT : ∀ t ∈ D, T t ∈ D)
    (red : J → P) (hadd : ∀ x ∈ D, ∀ y ∈ D, red (x + y) = red x + red y)
    (hinj : ∀ x ∈ D, red x = 0 → x = 0)
    (F V : P →+ P) (ℓ : ℕ)
    (hgal : ∀ t ∈ D, red (g t) = F (red t))
    (hhecke : ∀ t ∈ D, red (T t) = F (red t) + V (red t))
    (hVF : ∀ t ∈ D, V (F (red t)) = ℓ • red t) :
    ∀ t ∈ D, g (g t) - T (g t) + ℓ • t = 0 := by
  intro t ht
  have hgt := hg t ht
  have hneg : ∀ x ∈ D, red (-x) = -red x := by
    intro x hx
    have h0 : red 0 = 0 := by
      have := hadd 0 D.zero_mem 0 D.zero_mem
      rwa [add_zero, left_eq_add] at this
    have := hadd x hx (-x) (D.neg_mem hx)
    rw [add_neg_cancel, h0] at this
    exact (neg_eq_of_add_eq_zero_right this.symm).symm
  have hsmul : ∀ (n : ℕ) (x : J), x ∈ D → red (n • x) = n • red x := by
    intro n x hx
    induction n with
    | zero =>
      have := hadd 0 D.zero_mem 0 D.zero_mem
      rw [add_zero, left_eq_add] at this
      simpa using this
    | succ n ih => rw [succ_nsmul, succ_nsmul, hadd _ (D.nsmul_mem hx n) _ hx, ih]
  apply hinj _ (D.add_mem (D.sub_mem (hg _ hgt) (hT _ hgt)) (D.nsmul_mem ht ℓ))
  rw [hadd _ (D.sub_mem (hg _ hgt) (hT _ hgt)) _ (D.nsmul_mem ht ℓ), sub_eq_add_neg,
    hadd _ (hg _ hgt) _ (D.neg_mem (hT _ hgt)), hneg _ (hT _ hgt), hsmul ℓ t ht,
    hgal _ hgt, hhecke _ hgt, hgal _ ht, ← hVF t ht]
  abel

end S_CerednikDrinfeld_apply_apply_sub_apply_add_smul_eq_zero_of_reduction
end P2MW

-- merged from Theorems/Thm_CerednikDrinfeld_apply_apply_sub_apply_add_smul_eq_zero_of_reduction.lean
section
set_option autoImplicit false

theorem CerednikDrinfeld.apply_apply_sub_apply_add_smul_eq_zero_of_reduction
    {J P : Type*} [AddCommGroup J] [AddCommGroup P]
    (D : AddSubgroup J) (g T : J → J) (hg : ∀ t ∈ D, g t ∈ D) (hT : ∀ t ∈ D, T t ∈ D)
    (red : J → P) (hadd : ∀ x ∈ D, ∀ y ∈ D, red (x + y) = red x + red y)
    (hinj : ∀ x ∈ D, red x = 0 → x = 0)
    (F V : P →+ P) (ℓ : ℕ)
    (hgal : ∀ t ∈ D, red (g t) = F (red t))
    (hhecke : ∀ t ∈ D, red (T t) = F (red t) + V (red t))
    (hVF : ∀ t ∈ D, V (F (red t)) = ℓ • red t) :
    ∀ t ∈ D, g (g t) - T (g t) + ℓ • t = 0 := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_apply_apply_sub_apply_add_smul_eq_zero_of_reduction.solution

end
