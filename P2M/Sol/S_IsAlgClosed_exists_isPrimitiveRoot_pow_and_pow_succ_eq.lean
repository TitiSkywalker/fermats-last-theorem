import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.InnerProductSpace.Affine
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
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
import Mathlib.RingTheory.RootsOfUnity.EnoughRootsOfUnity
import Mathlib.RingTheory.WittVector.Basic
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
import P2M.Util

namespace P2MW.S_IsAlgClosed_exists_isPrimitiveRoot_pow_and_pow_succ_eq

set_option autoImplicit false

theorem solution
    (k : Type) [Field k] [IsAlgClosed k] (ℓ : ℕ) [Fact ℓ.Prime] (hℓ : (ℓ : k) ≠ 0) :
    ∃ ζ : ℕ → k, (∀ n : ℕ, IsPrimitiveRoot (ζ n) (ℓ ^ n)) ∧ ∀ n : ℕ, ζ (n + 1) ^ ℓ = ζ n := by
  classical
  have hℓp : ℓ.Prime := Fact.out
  haveI : NeZero (ℓ : k) := ⟨hℓ⟩
  obtain ⟨ζ₁, hζ₁⟩ := HasEnoughRootsOfUnity.exists_primitiveRoot k ℓ
  have hroot : ∀ x : k, ∃ z : k, z ^ ℓ = x := fun x => IsAlgClosed.exists_pow_nat_eq x hℓp.pos
  choose step hstep using hroot
  let ζ : ℕ → k := fun n => Nat.rec (motive := fun _ => k) 1 (fun m z => if m = 0 then ζ₁ else step z) n
  have hζ0 : ζ 0 = 1 := rfl
  have hζs : ∀ n : ℕ, ζ (n + 1) = if n = 0 then ζ₁ else step (ζ n) := fun n => rfl
  have hcompat : ∀ n : ℕ, ζ (n + 1) ^ ℓ = ζ n := by
    intro n
    rw [hζs]
    split_ifs with h
    · subst h; rw [hζ0]; exact hζ₁.pow_eq_one
    · exact hstep _
  have hprim : ∀ n : ℕ, IsPrimitiveRoot (ζ n) (ℓ ^ n) := by
    intro n
    induction n with
    | zero => rw [hζ0, pow_zero]; exact IsPrimitiveRoot.one
    | succ n ih =>
      rcases n with _ | n
      · rw [hζs, if_pos rfl, zero_add, pow_one]; exact hζ₁
      · have hω : ζ (n + 2) ^ ℓ = ζ (n + 1) := hcompat (n + 1)
        have hη : IsPrimitiveRoot (ζ (n + 2) ^ ℓ ^ (n + 1)) ℓ := by
          have h' : ζ (n + 2) ^ ℓ ^ (n + 1) = ζ (n + 1) ^ ℓ ^ n := by
            rw [← hω, ← pow_mul, ← pow_succ']
          rw [h']
          exact ih.pow (pow_pos hℓp.pos _) (pow_succ ℓ n)
        rw [IsPrimitiveRoot.iff_def]
        refine ⟨?_, fun l hl => ?_⟩
        · rw [pow_succ, pow_mul, hη.pow_eq_one]
        · have h1 : ℓ ^ (n + 1) ∣ l := by
            rw [← ih.pow_eq_one_iff_dvd, ← hω, ← pow_mul, mul_comm, pow_mul, hl, one_pow]
          obtain ⟨t, rfl⟩ := h1
          rw [pow_mul] at hl
          have h2 : ℓ ∣ t := (hη.pow_eq_one_iff_dvd t).1 hl
          rw [pow_succ]
          exact Nat.mul_dvd_mul_left _ h2
  exact ⟨ζ, hprim, hcompat⟩

end S_IsAlgClosed_exists_isPrimitiveRoot_pow_and_pow_succ_eq
end P2MW

-- merged from Theorems/Thm_IsAlgClosed_exists_isPrimitiveRoot_pow_and_pow_succ_eq.lean
section
set_option autoImplicit false

theorem IsAlgClosed.exists_isPrimitiveRoot_pow_and_pow_succ_eq
    (k : Type) [Field k] [IsAlgClosed k] (ℓ : ℕ) [Fact ℓ.Prime] (hℓ : (ℓ : k) ≠ 0) :
    ∃ ζ : ℕ → k, (∀ n : ℕ, IsPrimitiveRoot (ζ n) (ℓ ^ n)) ∧ ∀ n : ℕ, ζ (n + 1) ^ ℓ = ζ n := by p2m_exact_reverting @_root_.P2MW.S_IsAlgClosed_exists_isPrimitiveRoot_pow_and_pow_succ_eq.solution

end
