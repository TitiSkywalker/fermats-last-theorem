import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Dvd
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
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

namespace P2MW.S_HenselianLocalRing_exists_isPrimitiveRoot_of_pow_sq_sub_one_eq

set_option autoImplicit false

open IsLocalRing

open Finset in
theorem solution
    (q : ℕ) [hq : Fact q.Prime]
    (A : Type*) [CommRing A] [IsDomain A] [IsLocalRing A] [HenselianLocalRing A]
    [IsAlgClosed (ResidueField A)]
    (hqA : (q : A) ∈ maximalIdeal A) (hq0 : (q : A) ≠ 0)
    (π : A) (hπ : π ^ (q ^ 2 - 1) = (q : A)) :
    ∃ ζ : A, IsPrimitiveRoot ζ q := by
  classical
  have hq2 : 2 ≤ q := hq.out.two_le

  have unit_add_mem : ∀ (u m : A), IsUnit u → m ∈ maximalIdeal A → IsUnit (u + m) := by
    intro u m hu hm
    by_contra hnu
    have h1 : u + m ∈ maximalIdeal A := (IsLocalRing.mem_maximalIdeal _).mpr hnu
    have : u ∈ maximalIdeal A := by
      have := Ideal.sub_mem _ h1 hm; rwa [add_sub_cancel_right] at this
    exact (IsLocalRing.mem_maximalIdeal _).mp this hu
  have hq1u : IsUnit ((q : A) - 1) := by
    have : (q : A) - 1 = -1 + (q : A) := by ring
    rw [this]; exact unit_add_mem _ _ isUnit_one.neg hqA
  have hπmem : π ∈ maximalIdeal A := by
    have : π ^ (q ^ 2 - 1) ∈ maximalIdeal A := hπ ▸ hqA
    exact (IsLocalRing.maximalIdeal.isMaximal A).isPrime.mem_of_pow_mem _ this
  have hπ0 : π ≠ 0 := fun h0 => hq0 (by rw [← hπ, h0, zero_pow (Nat.sub_ne_zero_of_lt (by nlinarith))])

  have hε : ∃ ε : A, ε ^ (q - 1) = -1 := by

    obtain ⟨εb, hεb⟩ : ∃ εb : ResidueField A, εb ^ (q - 1) = -1 := by
      obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq (-1 : ResidueField A) (by omega : 0 < q - 1)
      exact ⟨z, hz⟩
    obtain ⟨e₀, he₀⟩ := IsLocalRing.residue_surjective εb
    have hεb0 : εb ≠ 0 := by
      intro h0; rw [h0, zero_pow (by omega)] at hεb; exact one_ne_zero (neg_eq_zero.mp hεb.symm)
    have he₀u : IsUnit e₀ := (IsLocalRing.residue_ne_zero_iff_isUnit e₀).mp (by rw [he₀]; exact hεb0)
    set f : Polynomial A := Polynomial.X ^ (q - 1) + 1 with hf
    have hmonic : f.Monic := by
      rw [hf]; exact Polynomial.monic_X_pow_add_C 1 (by omega)
    have heval : Polynomial.eval e₀ f ∈ maximalIdeal A := by
      rw [← IsLocalRing.residue_eq_zero_iff, hf]
      simp only [Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, map_add, map_pow,
        map_one, he₀, hεb, neg_add_cancel]
    have hqres : IsUnit ((q : A) - 1) := hq1u
    have hder : IsUnit (Polynomial.eval e₀ (Polynomial.derivative f)) := by
      rw [hf, Polynomial.derivative_add, Polynomial.derivative_X_pow, Polynomial.derivative_one, add_zero,
        Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X]
      have : ((q - 1 : ℕ) : A) = (q : A) - 1 := by rw [Nat.cast_sub (by omega), Nat.cast_one]
      rw [this]
      exact hqres.mul (he₀u.pow _)
    obtain ⟨ε, hεroot, -⟩ := HenselianLocalRing.is_henselian f hmonic e₀ heval hder
    refine ⟨ε, ?_⟩
    have := hεroot
    rw [Polynomial.IsRoot, hf, Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one] at this
    exact eq_neg_of_add_eq_zero_left this
  obtain ⟨ε, hε⟩ := hε

  set α : A := ε * π ^ (q + 1) with hα
  have hnat : (q + 1) * (q - 1) = q ^ 2 - 1 := by
    obtain ⟨n, rfl⟩ : ∃ n, q = n + 1 := ⟨q - 1, by omega⟩
    rw [Nat.add_sub_cancel, show (n + 1) ^ 2 = (n + 1 + 1) * n + 1 by ring, Nat.add_sub_cancel]
  have hαpow : α ^ (q - 1) = -(q : A) := by
    rw [hα, mul_pow, hε, ← pow_mul, hnat, hπ, neg_one_mul]
  have hαmem : α ∈ maximalIdeal A := by
    rw [hα]; exact Ideal.mul_mem_left _ _ (Ideal.pow_mem_of_mem _ hπmem _ (by omega))
  have hεu : IsUnit ε := by
    have : IsUnit (ε ^ (q - 1)) := by rw [hε]; exact isUnit_one.neg
    exact isUnit_pow_iff (by omega) |>.mp this
  have hα0 : α ≠ 0 := by
    rw [hα]; exact mul_ne_zero hεu.ne_zero (pow_ne_zero _ hπ0)

  let d : ℕ → ℕ := fun k => q.choose k / q
  have hd : ∀ k, 0 < k → k < q → q * d k = q.choose k := fun k hk hkq =>
    Nat.mul_div_cancel' (hq.out.dvd_choose_self (Nat.pos_iff_ne_zero.mp hk) hkq)
  have hd1 : d 1 = 1 := by
    show q.choose 1 / q = 1; rw [Nat.choose_one_right, Nat.div_self (by omega)]

  let g : Polynomial A := Polynomial.X ^ (q - 1) - ∑ m ∈ range (q - 1), Polynomial.C ((d (m + 1) : A) * α ^ m) * Polynomial.X ^ m
  have hgeval : ∀ y : A, Polynomial.eval y g = y ^ (q - 1) - ∑ m ∈ range (q - 1), (d (m + 1) : A) * α ^ m * y ^ m := by
    intro y
    simp only [g, Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_finsetSum,
      Polynomial.eval_mul, Polynomial.eval_C]

  have key : ∀ y : A, (1 + α * y) ^ q - 1 = -(q : A) * (α * y) * Polynomial.eval y g := by
    intro y
    rw [hgeval]
    set T : A := ∑ m ∈ range (q - 1), (d (m + 1) : A) * α ^ m * y ^ m with hT

    have h1 : (1 + α * y) ^ q - 1 = ∑ m ∈ range q, (α * y) ^ (m + 1) * ((q.choose (m + 1) : ℕ) : A) := by
      rw [add_comm, add_pow, Finset.sum_range_succ']
      simp only [one_pow, mul_one, pow_zero, Nat.choose_zero_right, Nat.cast_one, add_sub_cancel_right]
    have h2 : ∑ m ∈ range q, (α * y) ^ (m + 1) * ((q.choose (m + 1) : ℕ) : A) =
        ∑ m ∈ range (q - 1), (α * y) ^ (m + 1) * ((q.choose (m + 1) : ℕ) : A) + (α * y) ^ q := by
      have := Finset.sum_range_succ (fun m => (α * y) ^ (m + 1) * ((q.choose (m + 1) : ℕ) : A)) (q - 1)
      rw [Nat.sub_add_cancel (by omega : 1 ≤ q)] at this
      rw [this, Nat.choose_self, Nat.cast_one, mul_one]
    have h3 : ∑ m ∈ range (q - 1), (α * y) ^ (m + 1) * ((q.choose (m + 1) : ℕ) : A) = (q : A) * (α * y) * T := by
      rw [hT, Finset.mul_sum]
      refine Finset.sum_congr rfl fun m hm => ?_
      rw [Finset.mem_range] at hm
      rw [← hd (m + 1) (by omega) (by omega), Nat.cast_mul]
      ring
    have h4 : (α * y) ^ q = -(q : A) * α * y * y ^ (q - 1) := by
      rw [show (α * y) ^ q = (α * y) ^ (q - 1) * (α * y) by rw [← pow_succ, Nat.sub_add_cancel (by omega : 1 ≤ q)],
        mul_pow, hαpow]
      ring
    rw [h1, h2, h3, h4]
    ring

  have hgmonic : g.Monic := by
    apply Polynomial.monic_X_pow_sub
    refine lt_of_le_of_lt (Polynomial.degree_sum_le _ _) ?_
    refine (Finset.sup_lt_iff (WithBot.bot_lt_coe (q - 1))).mpr fun m hm => ?_
    rw [Finset.mem_range] at hm
    exact lt_of_le_of_lt (Polynomial.degree_C_mul_X_pow_le m _) (WithBot.coe_lt_coe.mpr hm)
  have hsplit : ∀ y : A, ∑ m ∈ range (q - 1), (d (m + 1) : A) * α ^ m * y ^ m =
      1 + ∑ m ∈ range (q - 2), (d (m + 2) : A) * α ^ (m + 1) * y ^ (m + 1) := by
    intro y
    have := Finset.sum_range_succ' (fun m => (d (m + 1) : A) * α ^ m * y ^ m) (q - 2)
    rw [show q - 2 + 1 = q - 1 by omega] at this
    rw [this, hd1, pow_zero, pow_zero, Nat.cast_one, mul_one, mul_one, add_comm]
  have hg1 : Polynomial.eval 1 g ∈ maximalIdeal A := by
    rw [hgeval, hsplit, one_pow, ← sub_sub, sub_self, zero_sub]
    refine (Ideal.neg_mem_iff _).mpr (Ideal.sum_mem _ fun m _ => ?_)
    rw [one_pow, mul_one, pow_succ, ← mul_assoc]
    exact Ideal.mul_mem_left _ _ hαmem
  have hg1' : IsUnit (Polynomial.eval 1 (Polynomial.derivative g)) := by
    have hderiv : Polynomial.eval 1 (Polynomial.derivative g) =
        ((q - 1 : ℕ) : A) - ∑ m ∈ range (q - 1), (d (m + 1) : A) * α ^ m * (m : A) := by
      simp only [g, Polynomial.derivative_sub, Polynomial.derivative_X_pow, Polynomial.derivative_sum,
        Polynomial.derivative_C_mul_X_pow, Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_C,
        Polynomial.eval_pow, Polynomial.eval_X, one_pow, mul_one, Polynomial.eval_finsetSum]
    rw [hderiv, show ((q - 1 : ℕ) : A) = (q : A) - 1 by rw [Nat.cast_sub (by omega), Nat.cast_one], sub_eq_add_neg]
    refine unit_add_mem _ _ hq1u ((Ideal.neg_mem_iff _).mpr (Ideal.sum_mem _ fun m hm => ?_))
    rcases Nat.eq_zero_or_pos m with h0 | hpos
    · subst h0; simp
    · obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
      rw [pow_succ, mul_assoc ((d (k + 1 + 1) : A))]
      exact Ideal.mul_mem_left _ _ (Ideal.mul_mem_right _ _ (Ideal.mul_mem_left _ _ hαmem))
  obtain ⟨y₀, hy₀, -⟩ := HenselianLocalRing.is_henselian g hgmonic 1 hg1 hg1'

  refine ⟨1 + α * y₀, ?_⟩
  have hζq : (1 + α * y₀) ^ q = 1 := by
    have := key y₀
    rw [show Polynomial.eval y₀ g = 0 from hy₀, mul_zero] at this
    exact sub_eq_zero.mp this
  have hζ1 : 1 + α * y₀ ≠ 1 := by
    intro h
    have hy0 : y₀ ≠ 0 := by
      intro h0
      have := hy₀
      rw [Polynomial.IsRoot, h0, hgeval, zero_pow (by omega), hsplit] at this
      simp only [zero_pow (Nat.succ_ne_zero _), mul_zero, Finset.sum_const_zero, add_zero, zero_sub,
        neg_eq_zero] at this
      exact one_ne_zero this
    exact mul_ne_zero hα0 hy0 (by simpa using h)
  rw [IsPrimitiveRoot.iff_def]
  refine ⟨hζq, fun l hl => ?_⟩

  have hord : orderOf (1 + α * y₀) ∣ q := orderOf_dvd_of_pow_eq_one hζq
  rcases (Nat.dvd_prime hq.out).mp hord with h1 | hq'
  · exact absurd (orderOf_eq_one_iff.mp h1) hζ1
  · rw [← hq']; exact orderOf_dvd_of_pow_eq_one hl

end S_HenselianLocalRing_exists_isPrimitiveRoot_of_pow_sq_sub_one_eq
end P2MW

-- merged from Theorems/Thm_HenselianLocalRing_exists_isPrimitiveRoot_of_pow_sq_sub_one_eq.lean
section
set_option autoImplicit false

open IsLocalRing

theorem HenselianLocalRing.exists_isPrimitiveRoot_of_pow_sq_sub_one_eq
    (q : ℕ) [hq : Fact q.Prime]
    (A : Type*) [CommRing A] [IsDomain A] [IsLocalRing A] [HenselianLocalRing A]
    [IsAlgClosed (ResidueField A)]
    (hqA : (q : A) ∈ maximalIdeal A) (hq0 : (q : A) ≠ 0)
    (π : A) (hπ : π ^ (q ^ 2 - 1) = (q : A)) :
    ∃ ζ : A, IsPrimitiveRoot ζ q := by p2m_exact_reverting @_root_.P2MW.S_HenselianLocalRing_exists_isPrimitiveRoot_of_pow_sq_sub_one_eq.solution

end
