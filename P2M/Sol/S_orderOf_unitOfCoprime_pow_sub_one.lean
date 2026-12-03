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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_orderOf_unitOfCoprime_pow_sub_one

set_option autoImplicit false
set_option maxHeartbeats 1600000

open Polynomial

theorem solution (Q n : ℕ) (hQ : 1 < Q) (hn : 0 < n)
    (h : Q.Coprime (Q ^ n - 1)) : orderOf (ZMod.unitOfCoprime Q h) = n := by
  have hpos : ∀ k : ℕ, 1 ≤ Q ^ k := fun k => Nat.one_le_pow _ _ (by omega)
  have hu : ∀ k : ℕ, ((ZMod.unitOfCoprime Q h ^ k : (ZMod (Q ^ n - 1))ˣ) : ZMod (Q ^ n - 1))
      = ((Q ^ k : ℕ) : ZMod (Q ^ n - 1)) := by
    intro k; rw [Units.val_pow_eq_pow_val, ZMod.coe_unitOfCoprime, Nat.cast_pow]
  have hcast : ∀ k : ℕ, (ZMod.unitOfCoprime Q h ^ k = 1 ↔ Q ^ k ≡ 1 [MOD Q ^ n - 1]) := by
    intro k
    rw [← ZMod.natCast_eq_natCast_iff, Nat.cast_one, ← hu, Units.val_eq_one]
  rw [orderOf_eq_iff hn]
  constructor
  · rw [hcast]
    exact ((Nat.modEq_iff_dvd' (hpos n)).2 dvd_rfl).symm
  · intro k hkn hk0 hk
    rw [hcast] at hk
    have hdvd : Q ^ n - 1 ∣ Q ^ k - 1 := (Nat.modEq_iff_dvd' (hpos k)).1 hk.symm
    have hlt : Q ^ k < Q ^ n := Nat.pow_lt_pow_right hQ hkn
    have hkpos : 0 < Q ^ k - 1 := by
      have : 1 < Q ^ k := Nat.one_lt_pow hk0.ne' hQ
      omega
    have := Nat.le_of_dvd hkpos hdvd
    omega

end S_orderOf_unitOfCoprime_pow_sub_one
end P2MW

-- merged from Theorems/Thm_orderOf_unitOfCoprime_pow_sub_one.lean
section
set_option autoImplicit false

open Polynomial
theorem orderOf_unitOfCoprime_pow_sub_one (Q n : ℕ) (hQ : 1 < Q) (hn : 0 < n)
    (h : Q.Coprime (Q ^ n - 1)) : orderOf (ZMod.unitOfCoprime Q h) = n := by p2m_exact_reverting @_root_.P2MW.S_orderOf_unitOfCoprime_pow_sub_one.solution

end
