import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Polynomial_map_eq_C_mul_X_add_C_pow_of_forall_dvd_eval

set_option autoImplicit false

open Polynomial

namespace NumGen29

variable {ℓ : ℕ} [hℓ : Fact ℓ.Prime]

theorem valuation_of_isUnit {u : ℤ_[ℓ]} (hu : IsUnit u) : u.valuation = 0 := by
  obtain ⟨u, rfl⟩ := hu
  have h := PadicInt.valuation_mul (Units.ne_zero u) (Units.ne_zero u⁻¹)
  rw [Units.mul_inv, PadicInt.valuation_one] at h
  omega

theorem valuation_p_pow_mul_unit {u : ℤ_[ℓ]} (hu : IsUnit u) (n : ℕ) :
    ((ℓ : ℤ_[ℓ]) ^ n * u).valuation = n := by
  rw [PadicInt.valuation_p_pow_mul n u hu.ne_zero, valuation_of_isUnit hu, add_zero]

theorem exists_nat_near (c : ℤ_[ℓ]) (K : ℕ) :
    ∃ m : ℕ, (m : ℤ_[ℓ]) + c ≠ 0 ∧ K ≤ ((m : ℤ_[ℓ]) + c).valuation := by
  have happr : -c - ((-c).appr K : ℕ) ∈ Ideal.span {(ℓ : ℤ_[ℓ]) ^ K} := PadicInt.appr_spec K (-c)
  have hmem : (((-c).appr K : ℕ) : ℤ_[ℓ]) + c ∈ Ideal.span {(ℓ : ℤ_[ℓ]) ^ K} := by
    have : (((-c).appr K : ℕ) : ℤ_[ℓ]) + c = -(-c - ((-c).appr K : ℕ)) := by ring
    rw [this]; exact (Ideal.neg_mem_iff _).mpr happr
  by_cases h0 : (((-c).appr K : ℕ) : ℤ_[ℓ]) + c = 0
  · refine ⟨(-c).appr K + ℓ ^ K, ?_⟩
    have : (((-c).appr K + ℓ ^ K : ℕ) : ℤ_[ℓ]) + c = (ℓ : ℤ_[ℓ]) ^ K := by
      push_cast; linear_combination h0
    rw [this, PadicInt.valuation_pow, PadicInt.valuation_p, mul_one]
    exact ⟨pow_ne_zero _ (NeZero.ne _), le_rfl⟩
  · exact ⟨(-c).appr K, h0, (PadicInt.mem_span_pow_iff_le_valuation _ h0 K).mp hmem⟩

theorem valuation_eval_eq_of_sub_mem (S : ℤ_[ℓ][X]) (x₀ : ℤ_[ℓ]) (h₀ : S.eval x₀ ≠ 0) (x : ℤ_[ℓ])
    (hx : x - x₀ ∈ Ideal.span {(ℓ : ℤ_[ℓ]) ^ ((S.eval x₀).valuation + 1)}) :
    S.eval x ≠ 0 ∧ (S.eval x).valuation = (S.eval x₀).valuation := by
  set s := (S.eval x₀).valuation with hs
  have hdvd : x - x₀ ∣ S.eval x - S.eval x₀ := sub_dvd_eval_sub x x₀ S
  obtain ⟨t, ht⟩ := Ideal.mem_span_singleton'.mp hx
  obtain ⟨d, hd⟩ := hdvd
  have hu := PadicInt.unitCoeff_spec h₀
  set u : ℤ_[ℓ] := (PadicInt.unitCoeff h₀ : ℤ_[ℓ]) with hu'
  have huu : IsUnit u := Units.isUnit _
  have hSx : S.eval x = (ℓ : ℤ_[ℓ]) ^ s * (u + (ℓ : ℤ_[ℓ]) * (t * d)) := by
    have : S.eval x = S.eval x₀ + (x - x₀) * d := by rw [← hd]; ring
    rw [this, hu, ← ht, ← hs, pow_succ]; ring
  have hunit : IsUnit (u + (ℓ : ℤ_[ℓ]) * (t * d)) := by
    by_contra hnu
    have h1 : u + (ℓ : ℤ_[ℓ]) * (t * d) ∈ IsLocalRing.maximalIdeal ℤ_[ℓ] :=
      (IsLocalRing.mem_maximalIdeal _).mpr hnu
    have h2 : (ℓ : ℤ_[ℓ]) * (t * d) ∈ IsLocalRing.maximalIdeal ℤ_[ℓ] :=
      Ideal.mul_mem_right _ _ ((IsLocalRing.mem_maximalIdeal _).mpr PadicInt.p_nonunit)
    have h3 : u ∈ IsLocalRing.maximalIdeal ℤ_[ℓ] := by
      have := Ideal.sub_mem _ h1 h2; simpa using this
    exact (IsLocalRing.mem_maximalIdeal _).mp h3 huu
  refine ⟨?_, ?_⟩
  · rw [hSx]; exact mul_ne_zero (pow_ne_zero _ (NeZero.ne _)) hunit.ne_zero
  · rw [hSx, valuation_p_pow_mul_unit hunit]

theorem valuation_le_of_dvd {x y : ℤ_[ℓ]} (h : x ∣ y) (hy : y ≠ 0) : x.valuation ≤ y.valuation := by
  obtain ⟨t, rfl⟩ := h
  have hx : x ≠ 0 := fun h => hy (by rw [h, zero_mul])
  have ht : t ≠ 0 := fun h => hy (by rw [h, mul_zero])
  rw [PadicInt.valuation_mul hx ht]; omega

theorem le_of_mul_le_mul_add {r g s N : ℕ} (h : g * N ≤ r * N + s) (hN : s + 1 ≤ N) : g ≤ r := by
  by_contra hlt
  have hlt' : r + 1 ≤ g := by omega
  have h1 : (r + 1) * N ≤ g * N := Nat.mul_le_mul_right N hlt'
  have h2 : (r + 1) * N = r * N + N := by ring
  omega

theorem eq_C_mul_X_add_C_pow (Q : ℤ_[ℓ][X]) (g : ℕ) (hdeg : Q.natDegree ≤ g) (c : ℤ_[ℓ])
    (hdiv : ∀ m : ℕ, (m : ℤ_[ℓ]) + c ≠ 0 → ((m : ℤ_[ℓ]) + c) ^ g ∣ Q.eval (m : ℤ_[ℓ])) :
    Q = C (Q.coeff g) * (X + C c) ^ g := by
  by_cases hQ0 : Q = 0
  · rw [hQ0, coeff_zero, C_0, zero_mul]
  obtain ⟨S, hQS, hndvd⟩ := Q.exists_eq_pow_rootMultiplicity_mul_and_not_dvd hQ0 (-c)
  set r : ℕ := Q.rootMultiplicity (-c) with hr_def
  have hXc : (X - C (-c) : ℤ_[ℓ][X]) = X + C c := by rw [C_neg, sub_neg_eq_add]
  rw [hXc] at hQS hndvd
  have hS0 : S.eval (-c) ≠ 0 := by
    intro h
    apply hndvd
    rw [← hXc]
    exact dvd_iff_isRoot.mpr h
  set s : ℕ := (S.eval (-c)).valuation with hs_def
  obtain ⟨m, hm0, hmK⟩ := exists_nat_near c (s + 1)
  set N : ℕ := ((m : ℤ_[ℓ]) + c).valuation with hN_def
  have hmem : (m : ℤ_[ℓ]) - (-c) ∈ Ideal.span {(ℓ : ℤ_[ℓ]) ^ ((S.eval (-c)).valuation + 1)} := by
    rw [sub_neg_eq_add]
    exact (PadicInt.mem_span_pow_iff_le_valuation _ hm0 _).mpr hmK
  obtain ⟨hSm0, hSm⟩ := valuation_eval_eq_of_sub_mem S (-c) hS0 (m : ℤ_[ℓ]) hmem
  have hQm : Q.eval (m : ℤ_[ℓ]) = ((m : ℤ_[ℓ]) + c) ^ r * S.eval (m : ℤ_[ℓ]) := by
    rw [hQS]; simp [eval_mul, eval_pow, eval_add, eval_X, eval_C]
  have hQm0 : Q.eval (m : ℤ_[ℓ]) ≠ 0 := by
    rw [hQm]; exact mul_ne_zero (pow_ne_zero _ hm0) hSm0
  have hvQm : (Q.eval (m : ℤ_[ℓ])).valuation = r * N + s := by
    rw [hQm, PadicInt.valuation_mul (pow_ne_zero _ hm0) hSm0, PadicInt.valuation_pow, hSm]
  have hgr : g ≤ r := by
    have h1 : g * N ≤ r * N + s := by
      rw [← hvQm]
      have := valuation_le_of_dvd (hdiv m hm0) hQm0
      rwa [PadicInt.valuation_pow] at this
    exact le_of_mul_le_mul_add h1 hmK

  have hXr0 : ((X + C c) ^ r : ℤ_[ℓ][X]) ≠ 0 := ((monic_X_add_C c).pow r).ne_zero
  have hSne : S ≠ 0 := by
    intro h; apply hQ0; rw [hQS, h, mul_zero]
  have hdegQ : Q.natDegree = r + S.natDegree := by
    conv_lhs => rw [hQS]
    rw [natDegree_mul hXr0 hSne, natDegree_pow, natDegree_X_add_C, mul_one]
  have hrg : r = g := by omega
  have hSdeg : S.natDegree = 0 := by omega
  have hS1 : S = C (S.coeff 0) := eq_C_of_natDegree_eq_zero hSdeg
  have hcoeff : Q.coeff g = S.coeff 0 := by
    rw [hQS, hS1, coeff_mul_C, hrg, coeff_X_add_C_pow]; simp
  calc Q = (X + C c) ^ g * C (S.coeff 0) := by rw [← hrg, ← hS1]; exact hQS
    _ = C (Q.coeff g) * (X + C c) ^ g := by rw [hcoeff, mul_comm]

end NumGen29

open NumGen29 in
theorem solution
    (ℓ : ℕ) [Fact ℓ.Prime] (g : ℕ) (P : ℚ[X]) (hdeg : P.natDegree ≤ g)
    (χ : ℕ → ℤ) (hχ : ∀ m : ℕ, P.eval (m : ℚ) = (χ m : ℚ)) (c : ℤ_[ℓ])
    (hval : ∀ m : ℕ, (m : ℤ_[ℓ]) + c ≠ 0 → ((m : ℤ_[ℓ]) + c) ^ g ∣ (χ m : ℤ_[ℓ])) :
    P.map (algebraMap ℚ ℚ_[ℓ]) =
      C (algebraMap ℚ ℚ_[ℓ] (P.coeff g)) * (X + C (c : ℚ_[ℓ])) ^ g := by
  classical

  obtain ⟨b, hbM, hb⟩ := IsLocalization.integerNormalization_spec (nonZeroDivisors ℤ) P
  set P₀ : ℤ[X] := IsLocalization.integerNormalization (nonZeroDivisors ℤ) P with hP₀_def
  have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hbM
  have hb' : P₀.map (algebraMap ℤ ℚ) = C (b : ℚ) * P := by
    rw [hb]
    ext n
    rw [coeff_smul, coeff_C_mul, zsmul_eq_mul]

  have hdeg₀ : P₀.natDegree ≤ g := by
    have h1 : (P₀.map (algebraMap ℤ ℚ)).natDegree = P₀.natDegree :=
      natDegree_map_eq_of_injective (algebraMap ℤ ℚ).injective_int P₀
    rw [← h1, hb']
    calc (C (b : ℚ) * P).natDegree ≤ P.natDegree := natDegree_C_mul_le _ _
      _ ≤ g := hdeg

  have hcoeff₀ : ((P₀.coeff g : ℤ) : ℚ) = (b : ℚ) * P.coeff g := by
    have := congrArg (fun p : ℚ[X] => p.coeff g) hb'
    simp only [coeff_map, coeff_C_mul] at this
    simpa using this
  have heval₀ : ∀ m : ℕ, P₀.eval (m : ℤ) = b * χ m := by
    intro m
    have h1 : ((P₀.eval (m : ℤ) : ℤ) : ℚ) = (b : ℚ) * P.eval (m : ℚ) := by
      have := eval_natCast_map (algebraMap ℤ ℚ) P₀ m
      rw [hb'] at this
      simpa [eval_mul, eval_C] using this.symm
    rw [hχ m] at h1
    exact_mod_cast h1

  set Q : ℤ_[ℓ][X] := P₀.map (Int.castRingHom ℤ_[ℓ]) with hQ_def
  have hQdeg : Q.natDegree ≤ g := (natDegree_map_le).trans hdeg₀
  have hQeval : ∀ m : ℕ, Q.eval (m : ℤ_[ℓ]) = ((b * χ m : ℤ) : ℤ_[ℓ]) := by
    intro m; rw [hQ_def, eval_natCast_map, heval₀]; simp
  have hdiv : ∀ m : ℕ, (m : ℤ_[ℓ]) + c ≠ 0 → ((m : ℤ_[ℓ]) + c) ^ g ∣ Q.eval (m : ℤ_[ℓ]) := by
    intro m hm
    rw [hQeval, Int.cast_mul]
    exact Dvd.dvd.mul_left (hval m hm) _
  have hQ := eq_C_mul_X_add_C_pow Q g hQdeg c hdiv
  have hQg : Q.coeff g = ((P₀.coeff g : ℤ) : ℤ_[ℓ]) := by rw [hQ_def, coeff_map]; simp

  set ι : ℤ_[ℓ] →+* ℚ_[ℓ] := PadicInt.Coe.ringHom with hι_def
  have hι : ∀ x : ℤ_[ℓ], ι x = (x : ℚ_[ℓ]) := fun _ => rfl
  have hcomp1 : (algebraMap ℚ ℚ_[ℓ]).comp (algebraMap ℤ ℚ) = ι.comp (Int.castRingHom ℤ_[ℓ]) :=
    RingHom.ext_int _ _
  have key : (C (b : ℚ) * P).map (algebraMap ℚ ℚ_[ℓ]) = Q.map ι := by
    rw [← hb', Polynomial.map_map, hcomp1, ← Polynomial.map_map]
  rw [hQ, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_add,
    map_X, Polynomial.map_C, Polynomial.map_C, hQg, hι, hι] at key

  have hβ : algebraMap ℚ ℚ_[ℓ] (b : ℚ) = (b : ℚ_[ℓ]) := by simp
  have hβ0 : (algebraMap ℚ ℚ_[ℓ] (b : ℚ)) ≠ 0 := by rw [hβ]; exact_mod_cast hb0
  have htop : (((P₀.coeff g : ℤ) : ℤ_[ℓ]) : ℚ_[ℓ]) = algebraMap ℚ ℚ_[ℓ] (b : ℚ) * algebraMap ℚ ℚ_[ℓ] (P.coeff g) := by
    rw [← map_mul, ← hcoeff₀]; simp
  rw [htop, C_mul, mul_assoc] at key
  have hC0 : (C (algebraMap ℚ ℚ_[ℓ] (b : ℚ)) : ℚ_[ℓ][X]) ≠ 0 := by
    rw [Ne, C_eq_zero]; exact hβ0
  exact mul_left_cancel₀ hC0 key

end S_Polynomial_map_eq_C_mul_X_add_C_pow_of_forall_dvd_eval
end P2MW

-- merged from Theorems/Thm_Polynomial_map_eq_C_mul_X_add_C_pow_of_forall_dvd_eval.lean
section
set_option autoImplicit false

open Polynomial

theorem Polynomial.map_eq_C_mul_X_add_C_pow_of_forall_dvd_eval
    (ℓ : ℕ) [Fact ℓ.Prime] (g : ℕ) (P : ℚ[X]) (hdeg : P.natDegree ≤ g)
    (χ : ℕ → ℤ) (hχ : ∀ m : ℕ, P.eval (m : ℚ) = (χ m : ℚ)) (c : ℤ_[ℓ])
    (hval : ∀ m : ℕ, (m : ℤ_[ℓ]) + c ≠ 0 → ((m : ℤ_[ℓ]) + c) ^ g ∣ (χ m : ℤ_[ℓ])) :
    P.map (algebraMap ℚ ℚ_[ℓ]) =
      C (algebraMap ℚ ℚ_[ℓ] (P.coeff g)) * (X + C (c : ℚ_[ℓ])) ^ g := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_map_eq_C_mul_X_add_C_pow_of_forall_dvd_eval.solution

end
