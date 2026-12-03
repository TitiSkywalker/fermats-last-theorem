import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.RingTheory.SimpleRing.Field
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

namespace P2MW.S_Complex_forall_cpow_mul_eval_mul_eval_eq_and_exists_finset_forall_eq_mul_of_infinite

set_option autoImplicit false

open Polynomial

namespace LTLaurentCancel

theorem natCast_cpow_intCast_mul (q : ℕ) (n : ℤ) (w : ℂ) :
    (q : ℂ) ^ ((n : ℂ) * w) = ((q : ℂ) ^ (-w)) ^ (-n) := by
  have : ((n : ℂ) * w) = ((-n : ℤ) : ℂ) * (-w) := by push_cast; ring
  rw [this, Complex.cpow_int_mul]

theorem natCast_cpow_ne_zero {q : ℕ} (hq : 1 < q) (w : ℂ) : (q : ℂ) ^ w ≠ 0 := by
  rw [Ne, Complex.cpow_eq_zero_iff, not_and_or]
  left
  exact_mod_cast (show (q : ℕ) ≠ 0 by omega)

theorem infinite_setOf_cpow {q : ℕ} (hq : 1 < q) (S : Set ℂ) (hS : {t : ℝ | (t : ℂ) ∈ S}.Infinite) :
    {Y : ℂ | ∃ s ∈ S, Y = (q : ℂ) ^ (-s)}.Infinite := by
  have hq0 : (0 : ℝ) ≤ q := by positivity
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  set f : ℝ → ℂ := fun t => (((q : ℝ) ^ (-t) : ℝ) : ℂ) with hf
  have hinj : Set.InjOn f {t : ℝ | (t : ℂ) ∈ S} := by
    intro t₁ _ t₂ _ h
    have h' : (q : ℝ) ^ (-t₁) = (q : ℝ) ^ (-t₂) := by
      have := congrArg Complex.re h
      simpa [hf] using this
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · have : (q : ℝ) ^ (-t₂) < (q : ℝ) ^ (-t₁) := (Real.rpow_lt_rpow_left_iff hq1).mpr (by linarith)
      exact this.ne' h'
    · have : (q : ℝ) ^ (-t₁) < (q : ℝ) ^ (-t₂) := (Real.rpow_lt_rpow_left_iff hq1).mpr (by linarith)
      exact this.ne h'
  refine Set.infinite_of_injOn_mapsTo hinj ?_ hS
  intro t ht
  refine ⟨(t : ℂ), ht, ?_⟩
  show (((q : ℝ) ^ (-t) : ℝ) : ℂ) = (q : ℂ) ^ (-(t : ℂ))
  rw [Complex.ofReal_cpow hq0]; push_cast; rfl

theorem laurent_identity_of_infinite {q : ℕ} (hq : 1 < q) (P Q₁ Q₂ : ℂ[X]) (m k : ℤ) (S : Set ℂ)
    (hS : {t : ℝ | (t : ℂ) ∈ S}.Infinite)
    (h : ∀ s ∈ S,
      (q : ℂ) ^ ((m : ℂ) * s) * P.eval ((q : ℂ) ^ (-s)) * Q₂.eval ((q : ℂ) ^ (-s)) =
        Q₁.eval ((q : ℂ) ^ (-s)) * (q : ℂ) ^ ((k : ℂ) * s)) (s : ℂ) :
    (q : ℂ) ^ ((m : ℂ) * s) * P.eval ((q : ℂ) ^ (-s)) * Q₂.eval ((q : ℂ) ^ (-s)) =
      Q₁.eval ((q : ℂ) ^ (-s)) * (q : ℂ) ^ ((k : ℂ) * s) := by

  set M : ℤ := max (max m k) 0 with hM
  have hmM : m ≤ M := (le_max_left _ _).trans (le_max_left _ _)
  have hkM : k ≤ M := (le_max_right _ _).trans (le_max_left _ _)
  set A : ℂ[X] := X ^ (M - m).toNat * (P * Q₂) with hA
  set B : ℂ[X] := X ^ (M - k).toNat * Q₁ with hB
  have hevalA : ∀ Y : ℂ, Y ≠ 0 → A.eval Y = Y ^ M * (Y ^ (-m) * P.eval Y * Q₂.eval Y) := by
    intro Y hY
    rw [hA, eval_mul, eval_pow, eval_X, eval_mul]
    have : (Y ^ (M - m).toNat : ℂ) = Y ^ M * Y ^ (-m) := by
      rw [← zpow_natCast, Int.toNat_of_nonneg (sub_nonneg.mpr hmM), ← zpow_add₀ hY]; ring_nf
    rw [this]; ring
  have hevalB : ∀ Y : ℂ, Y ≠ 0 → B.eval Y = Y ^ M * (Q₁.eval Y * Y ^ (-k)) := by
    intro Y hY
    rw [hB, eval_mul, eval_pow, eval_X]
    have : (Y ^ (M - k).toNat : ℂ) = Y ^ M * Y ^ (-k) := by
      rw [← zpow_natCast, Int.toNat_of_nonneg (sub_nonneg.mpr hkM), ← zpow_add₀ hY]; ring_nf
    rw [this]; ring
  have hlaur : ∀ s : ℂ,
      ((q : ℂ) ^ ((m : ℂ) * s) * P.eval ((q : ℂ) ^ (-s)) * Q₂.eval ((q : ℂ) ^ (-s)) =
          Q₁.eval ((q : ℂ) ^ (-s)) * (q : ℂ) ^ ((k : ℂ) * s)) ↔
        A.eval ((q : ℂ) ^ (-s)) = B.eval ((q : ℂ) ^ (-s)) := by
    intro s
    have hY : (q : ℂ) ^ (-s) ≠ 0 := natCast_cpow_ne_zero hq _
    rw [hevalA _ hY, hevalB _ hY, natCast_cpow_intCast_mul q m s, natCast_cpow_intCast_mul q k s,
      mul_right_inj' (zpow_ne_zero M hY)]
  have hAB : A = B := by
    apply Polynomial.eq_of_infinite_eval_eq
    refine Set.Infinite.mono ?_ (infinite_setOf_cpow hq S hS)
    rintro Y ⟨s', hs', rfl⟩
    exact (hlaur s').mp (h s' hs')
  exact (hlaur s).mpr (by rw [hAB])

theorem exists_finset_dual_eq {q : ℕ} (hq : 1 < q) (Zd γ : ℂ → ℂ) (P Q₁ Q₂ : ℂ[X]) (hQ₂ : Q₂ ≠ 0)
    (m k : ℤ) (S S₁ : Set ℂ) (hS : {t : ℝ | (t : ℂ) ∈ S}.Infinite)
    (h : ∀ s ∈ S,
      (q : ℂ) ^ ((m : ℂ) * s) * P.eval ((q : ℂ) ^ (-s)) * Q₂.eval ((q : ℂ) ^ (-s)) =
        Q₁.eval ((q : ℂ) ^ (-s)) * (q : ℂ) ^ ((k : ℂ) * s))
    (h₁ : ∀ s ∈ S₁,
      Zd s * Q₂.eval ((q : ℂ) ^ (-s)) = Q₁.eval ((q : ℂ) ^ (-s)) * (q : ℂ) ^ ((k : ℂ) * s) * γ s) :
    ∃ R : Finset ℝ, ∀ s ∈ S₁, (q : ℝ) ^ (-s.re) ∉ R →
      Zd s = γ s * ((q : ℂ) ^ ((m : ℂ) * s) * P.eval ((q : ℂ) ^ (-s))) := by
  classical
  refine ⟨Q₂.roots.toFinset.image (fun z => ‖z‖), fun s hs hR => ?_⟩
  have hq0 : 0 < q := by omega
  have hY : Q₂.eval ((q : ℂ) ^ (-s)) ≠ 0 := by
    intro h0
    apply hR
    refine Finset.mem_image.mpr ⟨(q : ℂ) ^ (-s), ?_, ?_⟩
    · exact Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hQ₂).mpr h0)
    · rw [Complex.norm_natCast_cpow_of_pos hq0, Complex.neg_re]
  have h2 := h₁ s hs
  rw [← laurent_identity_of_infinite hq P Q₁ Q₂ m k S hS h s] at h2
  have h3 : Zd s * Q₂.eval ((q : ℂ) ^ (-s)) =
      (γ s * ((q : ℂ) ^ ((m : ℂ) * s) * P.eval ((q : ℂ) ^ (-s)))) * Q₂.eval ((q : ℂ) ^ (-s)) := by
    rw [h2]; ring
  exact mul_right_cancel₀ hY h3

end LTLaurentCancel

open LTLaurentCancel

theorem solution
    (q : ℕ) (hq : 1 < q) (P Q₁ Q₂ : Polynomial ℂ) (hQ₂ : Q₂ ≠ 0) (m k : ℤ) (γ Zd : ℂ → ℂ) (S S₁ : Set ℂ)
    (hS : {t : ℝ | (t : ℂ) ∈ S}.Infinite)
    (h : ∀ s ∈ S,
      (q : ℂ) ^ ((m : ℂ) * s) * P.eval ((q : ℂ) ^ (-s)) * Q₂.eval ((q : ℂ) ^ (-s)) =
        Q₁.eval ((q : ℂ) ^ (-s)) * (q : ℂ) ^ ((k : ℂ) * s))
    (h₁ : ∀ s ∈ S₁,
      Zd s * Q₂.eval ((q : ℂ) ^ (-s)) = Q₁.eval ((q : ℂ) ^ (-s)) * (q : ℂ) ^ ((k : ℂ) * s) * γ s) :
    (∀ s : ℂ, (q : ℂ) ^ ((m : ℂ) * s) * P.eval ((q : ℂ) ^ (-s)) * Q₂.eval ((q : ℂ) ^ (-s)) =
        Q₁.eval ((q : ℂ) ^ (-s)) * (q : ℂ) ^ ((k : ℂ) * s)) ∧
    ∃ R : Finset ℝ, ∀ s ∈ S₁, (q : ℝ) ^ (-s.re) ∉ R →
      Zd s = γ s * ((q : ℂ) ^ ((m : ℂ) * s) * P.eval ((q : ℂ) ^ (-s))) :=
  ⟨laurent_identity_of_infinite hq P Q₁ Q₂ m k S hS h,
    exists_finset_dual_eq hq Zd γ P Q₁ Q₂ hQ₂ m k S S₁ hS h h₁⟩

end S_Complex_forall_cpow_mul_eval_mul_eval_eq_and_exists_finset_forall_eq_mul_of_infinite
end P2MW

-- merged from Theorems/Thm_Complex_forall_cpow_mul_eval_mul_eval_eq_and_exists_finset_forall_eq_mul_of_infinite.lean
section
set_option autoImplicit false

theorem Complex.forall_cpow_mul_eval_mul_eval_eq_and_exists_finset_forall_eq_mul_of_infinite
    (q : ℕ) (hq : 1 < q) (P Q₁ Q₂ : Polynomial ℂ) (hQ₂ : Q₂ ≠ 0) (m k : ℤ) (γ Zd : ℂ → ℂ) (S S₁ : Set ℂ)
    (hS : {t : ℝ | (t : ℂ) ∈ S}.Infinite)
    (h : ∀ s ∈ S,
      (q : ℂ) ^ ((m : ℂ) * s) * P.eval ((q : ℂ) ^ (-s)) * Q₂.eval ((q : ℂ) ^ (-s)) =
        Q₁.eval ((q : ℂ) ^ (-s)) * (q : ℂ) ^ ((k : ℂ) * s))
    (h₁ : ∀ s ∈ S₁,
      Zd s * Q₂.eval ((q : ℂ) ^ (-s)) = Q₁.eval ((q : ℂ) ^ (-s)) * (q : ℂ) ^ ((k : ℂ) * s) * γ s) :
    (∀ s : ℂ, (q : ℂ) ^ ((m : ℂ) * s) * P.eval ((q : ℂ) ^ (-s)) * Q₂.eval ((q : ℂ) ^ (-s)) =
        Q₁.eval ((q : ℂ) ^ (-s)) * (q : ℂ) ^ ((k : ℂ) * s)) ∧
    ∃ R : Finset ℝ, ∀ s ∈ S₁, (q : ℝ) ^ (-s.re) ∉ R →
      Zd s = γ s * ((q : ℂ) ^ ((m : ℂ) * s) * P.eval ((q : ℂ) ^ (-s))) := by p2m_exact_reverting @_root_.P2MW.S_Complex_forall_cpow_mul_eval_mul_eval_eq_and_exists_finset_forall_eq_mul_of_infinite.solution

end
