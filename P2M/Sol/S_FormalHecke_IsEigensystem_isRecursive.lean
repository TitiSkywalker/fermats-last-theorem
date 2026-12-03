import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_FormalHecke_Eigensystem
import P2M.Util
namespace P2MW.S_FormalHecke_IsEigensystem_isRecursive

p2m_open "FormalHecke P2MW.S_FormalHecke_IsEigensystem_isRecursive.FormalHecke"

namespace FormalHecke
p2m_export "FormalHecke" "IsEigensystem IsRecursive"
p2m_open "FormalHecke"
variable {R : Type*} [CommRing R]

namespace IsEigensystem
private theorem _root_.FormalHecke.IsEigensystem.prime_pow' {e a : ℕ → R} (h : IsEigensystem e a) {ℓ : ℕ} (hℓ : ℓ.Prime)
    (r : ℕ) : a (ℓ ^ (r + 2)) = a ℓ * a (ℓ ^ (r + 1)) - e ℓ * a (ℓ ^ r) := by
  have key := h.2 ℓ hℓ (ℓ ^ (r + 1))
  have hdiv : ℓ ^ (r + 1) / ℓ = ℓ ^ r := by
    rw [pow_succ' ℓ r, Nat.mul_div_cancel_left _ hℓ.pos]
  rw [if_pos (dvd_pow_self ℓ (Nat.succ_ne_zero r)), hdiv, ← pow_succ'] at key
  linear_combination key

end IsEigensystem
p2m_export "FormalHecke" "IsEigensystem.prime_pow'"
namespace IsEigensystem
private theorem _root_.FormalHecke.IsEigensystem.mul_coprime' {e a : ℕ → R} (h : IsEigensystem e a) :
    ∀ m n : ℕ, m.Coprime n → a (m * n) = a m * a n := by
  obtain ⟨h1, H⟩ := h
  intro m
  induction m using Nat.strong_induction_on with
  | _ m IH =>
    intro n hmn
    rcases Nat.eq_zero_or_pos m with rfl | hm0
    · rw [Nat.coprime_zero_left] at hmn; subst hmn; simp [h1]
    rcases eq_or_ne m 1 with rfl | hm1
    · simp [h1]
    obtain ⟨ℓ, hℓ, hdvd⟩ := Nat.exists_prime_and_dvd hm1
    obtain ⟨m₁, rfl⟩ := hdvd
    have hm₁0 : m₁ ≠ 0 := by rintro rfl; simp at hm0
    have hm₁_lt : m₁ < ℓ * m₁ :=
      (Nat.lt_mul_iff_one_lt_left (Nat.pos_of_ne_zero hm₁0)).mpr hℓ.one_lt
    have hcop_m₁n : m₁.Coprime n := Nat.Coprime.coprime_dvd_left (dvd_mul_left m₁ ℓ) hmn
    have hcop_ℓn : ℓ.Coprime n := Nat.Coprime.coprime_dvd_left (dvd_mul_right ℓ m₁) hmn
    have hℓn : ¬ ℓ ∣ n := (Nat.Prime.coprime_iff_not_dvd hℓ).mp hcop_ℓn
    by_cases hℓm₁ : ℓ ∣ m₁
    · obtain ⟨m₂, rfl⟩ := hℓm₁
      have hm₂0 : m₂ ≠ 0 := by rintro rfl; simp at hm₁0
      have hm₂_lt : m₂ < ℓ * (ℓ * m₂) :=
        lt_of_le_of_lt (Nat.le_mul_of_pos_left m₂ hℓ.pos) hm₁_lt
      have hcop_m₂n : m₂.Coprime n :=
        Nat.Coprime.coprime_dvd_left (dvd_mul_left m₂ ℓ) hcop_m₁n
      have key₁ := H ℓ hℓ (ℓ * m₂ * n)
      have key₂ := H ℓ hℓ (ℓ * m₂)
      rw [if_pos ⟨m₂ * n, by ring⟩, show ℓ * m₂ * n / ℓ = m₂ * n by
            rw [mul_assoc, Nat.mul_div_cancel_left _ hℓ.pos]] at key₁
      rw [if_pos ⟨m₂, rfl⟩, Nat.mul_div_cancel_left _ hℓ.pos] at key₂
      rw [IH _ hm₁_lt n hcop_m₁n, IH _ hm₂_lt n hcop_m₂n] at key₁
      have : ℓ * (ℓ * m₂) * n = ℓ * (ℓ * m₂ * n) := by ring
      rw [this]
      linear_combination key₁ - a n * key₂
    · have hℓm₁n : ¬ ℓ ∣ m₁ * n := fun hd => ((Nat.Prime.dvd_mul hℓ).mp hd).elim hℓm₁ hℓn
      have key₁ := H ℓ hℓ (m₁ * n)
      have key₂ := H ℓ hℓ m₁
      rw [if_neg hℓm₁n, mul_zero, add_zero] at key₁
      rw [if_neg hℓm₁, mul_zero, add_zero] at key₂
      rw [IH _ hm₁_lt n hcop_m₁n] at key₁
      have : ℓ * m₁ * n = ℓ * (m₁ * n) := by ring
      rw [this]
      linear_combination key₁ - a n * key₂

end IsEigensystem
p2m_export "FormalHecke" "IsEigensystem.mul_coprime'"
end FormalHecke

theorem solution {R : Type*} [CommRing R] {e a : ℕ → R}
    (h : FormalHecke.IsEigensystem e a) : FormalHecke.IsRecursive e a :=
  ⟨h.1, h.mul_coprime', fun _ r hℓ => h.prime_pow' hℓ r⟩
