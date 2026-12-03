import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Hensel
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.NumberTheory.Padics.PadicIntegers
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PadicInt_exists_sq_add_mul_add_mul_sq_eq_of_isUnit_of_forall_ne_zero

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.style.multiGoal false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 3200000

open Polynomial

noncomputable section

theorem zmod_two_cases : ∀ z : ZMod 2, z = 0 ∨ z = 1 := by
  decide

namespace UnramNorm

variable {p : ℕ} [Fact p.Prime]

theorem aeval_eq_eval (F : Polynomial ℤ_[p]) (a : ℤ_[p]) : F.aeval a = F.eval a := by
  show (aeval a : Polynomial ℤ_[p] → ℤ_[p]) F = F.eval a
  rw [coe_aeval_eq_eval]

theorem norm_lt_one_of_toZMod_eq_zero {x : ℤ_[p]} (hx : PadicInt.toZMod x = 0) : ‖x‖ < 1 := by
  have : x ∈ RingHom.ker (PadicInt.toZMod : ℤ_[p] →+* ZMod p) := hx
  rw [PadicInt.ker_toZMod, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, PadicInt.isUnit_iff] at this
  exact lt_of_le_of_ne (PadicInt.norm_le_one x) this

theorem norm_eq_one_of_toZMod_ne_zero {x : ℤ_[p]} (hx : PadicInt.toZMod x ≠ 0) : ‖x‖ = 1 := by
  by_contra h
  apply hx
  have : x ∈ RingHom.ker (PadicInt.toZMod : ℤ_[p] →+* ZMod p) := by
    rw [PadicInt.ker_toZMod, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, PadicInt.isUnit_iff]
    exact h
  exact this

theorem toZMod_ne_zero_of_isUnit {u : ℤ_[p]} (hu : IsUnit u) : PadicInt.toZMod u ≠ 0 :=
  (hu.map (PadicInt.toZMod : ℤ_[p] →+* ZMod p)).ne_zero

theorem two_ne_zero_zmod (hp2 : p ≠ 2) : (2 : ZMod p) ≠ 0 := by
  have hp : p.Prime := Fact.out
  intro h
  have h' : ((2 : ℕ) : ZMod p) = 0 := by exact_mod_cast h
  rw [ZMod.natCast_eq_zero_iff] at h'
  exact hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).1 h')

theorem exists_root_quadratic (B C a : ℤ_[p]) (hval : ‖a ^ 2 + B * a + C‖ < 1) (hder : ‖2 * a + B‖ = 1) :
    ∃ z : ℤ_[p], z ^ 2 + B * z + C = 0 := by
  set F : Polynomial ℤ_[p] := X ^ 2 + Polynomial.C B * X + Polynomial.C C with hF
  have hFe : ∀ z : ℤ_[p], F.aeval z = z ^ 2 + B * z + C := by
    intro z
    rw [aeval_eq_eval, hF]
    simp only [eval_add, eval_pow, eval_X, eval_mul, eval_C]
  have hFd : ∀ z : ℤ_[p], F.derivative.aeval z = 2 * z + B := by
    intro z
    rw [aeval_eq_eval, hF]
    simp only [derivative_add, derivative_mul, derivative_X_pow, derivative_C, derivative_X, map_add,
      eval_add, eval_mul, eval_C, eval_X, eval_pow, eval_zero, eval_one, zero_mul, add_zero, mul_one,
      Nat.cast_ofNat, eval_natCast]
    ring
  have hnorm : ‖F.aeval a‖ < ‖F.derivative.aeval a‖ ^ 2 := by
    rw [hFe, hFd, hder, one_pow]; exact hval
  obtain ⟨z, hz, -, -, -⟩ := hensels_lemma hnorm
  exact ⟨z, by rwa [hFe] at hz⟩

theorem exists_sq_eq_of_isSquare (hp2 : p ≠ 2) (w : ℤ_[p]) (hw : IsUnit w)
    (hsq : IsSquare (PadicInt.toZMod w)) : ∃ s : ℤ_[p], s ^ 2 = w := by
  obtain ⟨r, hr⟩ := hsq
  set a : ℤ_[p] := ((r : ZMod p).cast : ℤ_[p]) with ha
  have har : PadicInt.toZMod a = r := by rw [ha]; exact ZMod.ringHom_map_cast _ r
  have hw0 : PadicInt.toZMod w ≠ 0 := toZMod_ne_zero_of_isUnit hw
  have hr0 : r ≠ 0 := by rintro rfl; exact hw0 (by rw [hr, mul_zero])
  have h2 : (2 : ZMod p) ≠ 0 := two_ne_zero_zmod hp2
  obtain ⟨z, hz⟩ := exists_root_quadratic 0 (-w) a
    (by
      apply norm_lt_one_of_toZMod_eq_zero
      rw [zero_mul, add_zero, map_add, map_pow, map_neg, har, hr]; ring)
    (by
      apply norm_eq_one_of_toZMod_ne_zero
      rw [add_zero, map_mul, har, map_ofNat]
      exact mul_ne_zero h2 hr0)
  exact ⟨z, by linear_combination hz⟩

theorem isSquare_of_isSquare_sq_mul {K : Type*} [Field K] {c x : K} (hc : c ≠ 0)
    (h : IsSquare (c ^ 2 * x)) : IsSquare x := by
  obtain ⟨r, hr⟩ := h
  refine ⟨r / c, ?_⟩
  field_simp
  linear_combination hr

theorem exists_not_isSquare_sq_add_one (hp2 : p ≠ 2) : ∃ y : ZMod p, ¬ IsSquare (y ^ 2 + 1) := by
  by_contra h
  push Not at h
  have hall : ∀ m : ℕ, IsSquare ((m : ZMod p)) := by
    intro m
    induction m with
    | zero => exact ⟨0, by simp⟩
    | succ m ih =>
      obtain ⟨y, hy⟩ := ih
      have h1 := h y
      rw [sq, ← hy] at h1
      push_cast
      exact h1
  have hchar : ringChar (ZMod p) ≠ 2 := by rw [ZMod.ringChar_zmod_n]; exact hp2
  obtain ⟨x, hx⟩ := FiniteField.exists_nonsquare hchar
  apply hx
  have := hall x.val
  rwa [ZMod.natCast_zmod_val] at this

theorem exists_not_isSquare_normForm (hp2 : p ≠ 2) (t n : ℤ)
    (hirr : ∀ x : ZMod p, x ^ 2 - (t : ZMod p) * x + (n : ZMod p) ≠ 0) :
    ∃ a₀ : ZMod p, ¬ IsSquare (a₀ ^ 2 + (t : ZMod p) * a₀ + (n : ZMod p)) := by
  have h2 : (2 : ZMod p) ≠ 0 := two_ne_zero_zmod hp2
  obtain ⟨h, hh⟩ : ∃ h : ZMod p, 2 * h = 1 := ⟨2⁻¹, mul_inv_cancel₀ h2⟩
  have hh0 : h ≠ 0 := by rintro rfl; simp at hh
  set Δ : ZMod p := (t : ZMod p) ^ 2 - 4 * (n : ZMod p) with hΔdef

  have hΔ : ¬ IsSquare Δ := by
    rintro ⟨δ, hδ⟩
    apply hirr (((t : ZMod p) + δ) * h)
    linear_combination ((t : ZMod p) * h * ((t : ZMod p) + δ) - (n : ZMod p) * (1 + 2 * h)) * hh
      + (-h ^ 2) * hδ + h ^ 2 * hΔdef

  have hQ : ∀ s : ZMod p,
      ((s - (t : ZMod p)) * h) ^ 2 + (t : ZMod p) * ((s - (t : ZMod p)) * h) + (n : ZMod p)
        = h ^ 2 * (s ^ 2 - Δ) := by
    intro s
    linear_combination (-((t : ZMod p) * h * (s - (t : ZMod p)) + (n : ZMod p) * (1 + 2 * h))) * hh
      + h ^ 2 * hΔdef

  suffices hs : ∃ s : ZMod p, ¬ IsSquare (s ^ 2 - Δ) by
    obtain ⟨s, hs⟩ := hs
    refine ⟨(s - (t : ZMod p)) * h, fun hsq => hs ?_⟩
    rw [hQ] at hsq
    exact isSquare_of_isSquare_sq_mul hh0 hsq
  by_cases hm1 : IsSquare (-1 : ZMod p)
  · obtain ⟨i, hi⟩ := hm1
    refine ⟨0, fun hsq => hΔ ?_⟩
    have hi0 : i ≠ 0 := by rintro rfl; simp at hi
    have e : (0 : ZMod p) ^ 2 - Δ = i ^ 2 * Δ := by linear_combination Δ * hi
    rw [e] at hsq
    exact isSquare_of_isSquare_sq_mul hi0 hsq
  · have hχΔ : quadraticChar (ZMod p) Δ = -1 := (quadraticChar_neg_one_iff_not_isSquare).2 hΔ
    have hχm1 : quadraticChar (ZMod p) (-1) = -1 := (quadraticChar_neg_one_iff_not_isSquare).2 hm1
    have hΔ0 : Δ ≠ 0 := by rintro h0; exact hΔ ⟨0, by rw [h0, mul_zero]⟩
    have hsq : IsSquare (-Δ) := by
      rw [← quadraticChar_one_iff_isSquare (neg_ne_zero.2 hΔ0), neg_eq_neg_one_mul, map_mul, hχm1, hχΔ]
      norm_num
    obtain ⟨r, hr⟩ := hsq
    have hr0 : r ≠ 0 := by rintro rfl; exact hΔ0 (by simpa using hr)
    obtain ⟨y, hy⟩ := exists_not_isSquare_sq_add_one hp2
    refine ⟨r * y, fun hsq' => hy ?_⟩
    have e : (r * y) ^ 2 - Δ = r ^ 2 * (y ^ 2 + 1) := by linear_combination hr
    rw [e] at hsq'
    exact isSquare_of_isSquare_sq_mul hr0 hsq'

theorem main (t n : ℤ) (hirr : ∀ x : ZMod p, x ^ 2 - (t : ZMod p) * x + (n : ZMod p) ≠ 0)
    (u : ℤ_[p]) (hu : IsUnit u) :
    ∃ c d : ℤ_[p], c ^ 2 + (t : ℤ_[p]) * c * d + (n : ℤ_[p]) * d ^ 2 = u := by
  have hp : p.Prime := Fact.out
  have hu0 : PadicInt.toZMod u ≠ 0 := toZMod_ne_zero_of_isUnit hu
  by_cases hp2 : p = 2
  ·
    have hone : ∀ z : ZMod p, z ≠ 0 → z = 1 := by
      subst hp2
      intro z hz
      rcases zmod_two_cases z with h | h
      · exact absurd h hz
      · exact h
    have hn : ((n : ℤ) : ZMod p) ≠ 0 := by simpa using hirr 0
    have hn1 : ((n : ℤ) : ZMod p) = 1 := hone _ hn
    have ht : ((t : ℤ) : ZMod p) ≠ 0 := by
      intro ht0
      apply hirr 1
      rw [ht0, hn1, zero_mul, sub_zero, one_pow]

      have h2 : ((2 : ℕ) : ZMod p) = 0 := by rw [ZMod.natCast_eq_zero_iff, hp2]
      have : (1 : ZMod p) + 1 = ((2 : ℕ) : ZMod p) := by norm_num
      rw [this, h2]
    have hu1 : PadicInt.toZMod u = 1 := hone _ hu0
    obtain ⟨c, hc⟩ := exists_root_quadratic (t : ℤ_[p]) ((n : ℤ_[p]) - u) 0
      (by
        apply norm_lt_one_of_toZMod_eq_zero
        rw [mul_zero, add_zero, map_add, map_pow, map_zero, map_sub, map_intCast, hn1, hu1]
        ring)
      (by
        apply norm_eq_one_of_toZMod_ne_zero
        rw [mul_zero, zero_add, map_intCast]
        exact ht)
    exact ⟨c, 1, by linear_combination hc⟩
  ·
    by_cases hsq : IsSquare (PadicInt.toZMod u)
    · obtain ⟨c, hc⟩ := exists_sq_eq_of_isSquare hp2 u hu hsq
      exact ⟨c, 0, by rw [hc]; ring⟩
    · obtain ⟨a₀, ha₀⟩ := exists_not_isSquare_normForm hp2 t n hirr

      set A : ℤ := (a₀.val : ℤ) with hA
      have hAa : ((A : ℤ) : ZMod p) = a₀ := by rw [hA]; push_cast; exact ZMod.natCast_zmod_val a₀
      set Q : ℤ_[p] := (A : ℤ_[p]) ^ 2 + (t : ℤ_[p]) * (A : ℤ_[p]) + (n : ℤ_[p]) with hQ
      have hQres : PadicInt.toZMod Q = a₀ ^ 2 + (t : ZMod p) * a₀ + (n : ZMod p) := by
        rw [hQ]; simp only [map_add, map_pow, map_mul, map_intCast, hAa]
      have hQ0 : PadicInt.toZMod Q ≠ 0 := by
        rw [hQres]; rintro h0; exact ha₀ ⟨0, by rw [h0, mul_zero]⟩
      have hQu : IsUnit Q := PadicInt.isUnit_iff.2 (norm_eq_one_of_toZMod_ne_zero hQ0)
      obtain ⟨Qu, hQu'⟩ := hQu

      set w : ℤ_[p] := u * (Qu⁻¹ : ℤ_[p]ˣ) with hw
      have hwQ : w * Q = u := by rw [hw, ← hQu', mul_assoc, Units.inv_mul, mul_one]
      have hwu : IsUnit w := hu.mul (Units.isUnit _)
      have hwsq : IsSquare (PadicInt.toZMod w) := by
        have hw0 : PadicInt.toZMod w ≠ 0 := toZMod_ne_zero_of_isUnit hwu
        rw [← quadraticChar_one_iff_isSquare hw0]
        have h1 : quadraticChar (ZMod p) (PadicInt.toZMod u) = -1 :=
          (quadraticChar_neg_one_iff_not_isSquare).2 hsq
        have h2 : quadraticChar (ZMod p) (PadicInt.toZMod Q) = -1 :=
          (quadraticChar_neg_one_iff_not_isSquare).2 (by rw [hQres]; exact ha₀)
        have h3 : quadraticChar (ZMod p) (PadicInt.toZMod w) * quadraticChar (ZMod p) (PadicInt.toZMod Q) =
            quadraticChar (ZMod p) (PadicInt.toZMod u) := by
          rw [← map_mul, ← map_mul, hwQ]
        rw [h1, h2] at h3
        linear_combination (-1 : ℤ) * h3
      obtain ⟨s, hs⟩ := exists_sq_eq_of_isSquare hp2 w hwu hwsq
      refine ⟨(A : ℤ_[p]) * s, s, ?_⟩
      rw [← hwQ, ← hs, hQ]
      ring

end UnramNorm

end

theorem solution
    (p : ℕ) [Fact p.Prime] (t n : ℤ)
    (hirr : ∀ x : ZMod p, x ^ 2 - (t : ZMod p) * x + (n : ZMod p) ≠ 0)
    (u : ℤ_[p]) (hu : IsUnit u) :
    ∃ c d : ℤ_[p], c ^ 2 + (t : ℤ_[p]) * c * d + (n : ℤ_[p]) * d ^ 2 = u :=
  UnramNorm.main t n hirr u hu

end S_PadicInt_exists_sq_add_mul_add_mul_sq_eq_of_isUnit_of_forall_ne_zero
end P2MW

-- merged from Theorems/Thm_PadicInt_exists_sq_add_mul_add_mul_sq_eq_of_isUnit_of_forall_ne_zero.lean
section
set_option autoImplicit false

theorem PadicInt.exists_sq_add_mul_add_mul_sq_eq_of_isUnit_of_forall_ne_zero
    (p : ℕ) [Fact p.Prime] (t n : ℤ)
    (hirr : ∀ x : ZMod p, x ^ 2 - (t : ZMod p) * x + (n : ZMod p) ≠ 0)
    (u : ℤ_[p]) (hu : IsUnit u) :
    ∃ c d : ℤ_[p], c ^ 2 + (t : ℤ_[p]) * c * d + (n : ℤ_[p]) * d ^ 2 = u := by p2m_exact_reverting @_root_.P2MW.S_PadicInt_exists_sq_add_mul_add_mul_sq_eq_of_isUnit_of_forall_ne_zero.solution

end
