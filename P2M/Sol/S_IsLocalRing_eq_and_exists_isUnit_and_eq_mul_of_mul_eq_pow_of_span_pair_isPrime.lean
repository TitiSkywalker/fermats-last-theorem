import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Lean
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Nat.Fib.Basic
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import P2M.Util

namespace P2MW.S_IsLocalRing_eq_and_exists_isUnit_and_eq_mul_of_mul_eq_pow_of_span_pair_isPrime
set_option autoImplicit false

open IsLocalRing

theorem solution
    {R : Type*} [CommRing R] [IsDomain R] [IsLocalRing R]
    {p U V X Y w : R} {E E₀ : ℕ} (hE : 1 ≤ E) (hE₀ : 1 ≤ E₀) (hUV : U * V = p ^ E)
    (hP : (Ideal.span {p, U}).IsPrime) (hP' : (Ideal.span {p, V}).IsPrime)
    (hUP' : U ∉ Ideal.span {p, V}) (hVP : V ∉ Ideal.span {p, U})
    (hw : IsUnit w) (hXY : X * Y = p ^ E₀ * w)
    (hX : ∃ γ, IsUnit γ ∧ X - γ * U ∈ Ideal.span {p, V}) (hY : ∃ γ, IsUnit γ ∧ Y - γ * V ∈ Ideal.span {p, U}) :
    E₀ = E ∧ ∃ a b : R, IsUnit a ∧ IsUnit b ∧ X = U * a ∧ Y = V * b := by
  obtain ⟨γ, hγ, hXγ⟩ := hX
  obtain ⟨γ', hγ', hYγ⟩ := hY
  have hpP : p ∈ Ideal.span {p, U} := Ideal.subset_span (Set.mem_insert _ _)
  have hUP : U ∈ Ideal.span {p, U} := Ideal.subset_span (Set.mem_insert_of_mem _ rfl)
  have hpP' : p ∈ Ideal.span {p, V} := Ideal.subset_span (Set.mem_insert _ _)
  have hVP' : V ∈ Ideal.span {p, V} := Ideal.subset_span (Set.mem_insert_of_mem _ rfl)
  have hp0 : p ≠ 0 := by
    rintro rfl
    have h0 : U * V = 0 := by rw [hUV, zero_pow (by omega)]
    rcases mul_eq_zero.mp h0 with h | h
    · exact hUP' (by rw [h]; exact zero_mem _)
    · exact hVP (by rw [h]; exact zero_mem _)
  have hpu : ¬ IsUnit p := fun h => hP.ne_top (Ideal.eq_top_of_isUnit_mem _ hpP h)
  have hpm : p ∈ maximalIdeal R := (mem_maximalIdeal p).mpr hpu
  have hUm : U ∈ maximalIdeal R := le_maximalIdeal hP.ne_top hUP
  have hVm : V ∈ maximalIdeal R := le_maximalIdeal hP'.ne_top hVP'
  have hpsp : p ∈ Ideal.span {p} := Ideal.mem_span_singleton_self p

  have hmeet : ∀ t, t ∈ Ideal.span {p, U} → t ∈ Ideal.span {p, V} → ∃ z, t = p * z := by
    intro t ht ht'
    obtain ⟨a, b, rfl⟩ := Ideal.mem_span_pair.mp ht
    have hbU : b * U ∈ Ideal.span {p, V} := by
      have h1 : a * p + b * U - a * p ∈ Ideal.span {p, V} := sub_mem ht' (Ideal.mul_mem_left _ _ hpP')
      rwa [add_sub_cancel_left] at h1
    have hb : b ∈ Ideal.span {p, V} := (hP'.mem_or_mem hbU).resolve_right hUP'
    obtain ⟨c, d, rfl⟩ := Ideal.mem_span_pair.mp hb
    refine ⟨a + c * U + d * p ^ (E - 1), ?_⟩
    have hE' : p ^ E = p * p ^ (E - 1) := by rw [← pow_succ']; congr 1; omega
    calc a * p + (c * p + d * V) * U = a * p + c * p * U + d * (U * V) := by ring
      _ = p * (a + c * U + d * p ^ (E - 1)) := by rw [hUV, hE']; ring

  have hunit : ∀ {a m : R}, IsUnit a → m ∈ maximalIdeal R → IsUnit (a + m) := by
    intro a m ha hm
    by_contra h
    have h1 : a + m ∈ maximalIdeal R := (mem_maximalIdeal _).mpr h
    have h2 : a ∈ maximalIdeal R := by
      have h3 := sub_mem h1 hm
      rwa [add_sub_cancel_right] at h3
    exact (mem_maximalIdeal _).mp h2 ha

  have key : ∀ k : ℕ, 1 ≤ k → k ≤ min E E₀ →
      ∃ a b s t : R, IsUnit a ∧ IsUnit b ∧ X = U * a + p ^ k * s ∧ Y = V * b + p ^ k * t := by
    intro k hk hkm
    induction k with
    | zero => exact absurd hk (by omega)
    | succ k ih =>
      rcases Nat.eq_zero_or_pos k with hk0 | hkpos
      · subst hk0
        have hpE₀ : p ^ E₀ ∈ Ideal.span {p} := Ideal.pow_mem_of_mem _ hpsp _ hE₀
        have hXYU : X * Y ∈ Ideal.span {p, U} := by
          rw [hXY]; exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem _ hpP _ hE₀)
        have hXYV : X * Y ∈ Ideal.span {p, V} := by
          rw [hXY]; exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem _ hpP' _ hE₀)
        have hYnot : Y ∉ Ideal.span {p, U} := by
          intro hYm
          have h1 : γ' * V ∈ Ideal.span {p, U} := by
            have h2 := sub_mem hYm hYγ
            rwa [sub_sub_cancel] at h2
          rcases hP.mem_or_mem h1 with h | h
          · exact hP.ne_top (Ideal.eq_top_of_isUnit_mem _ h hγ')
          · exact hVP h
        have hXnot : X ∉ Ideal.span {p, V} := by
          intro hXm
          have h1 : γ * U ∈ Ideal.span {p, V} := by
            have h2 := sub_mem hXm hXγ
            rwa [sub_sub_cancel] at h2
          rcases hP'.mem_or_mem h1 with h | h
          · exact hP'.ne_top (Ideal.eq_top_of_isUnit_mem _ h hγ)
          · exact hUP' h
        have hXmem : X ∈ Ideal.span {p, U} := (hP.mem_or_mem hXYU).resolve_right hYnot
        have hYmem : Y ∈ Ideal.span {p, V} := (hP'.mem_or_mem hXYV).resolve_left hXnot
        obtain ⟨s, hs⟩ := hmeet _ (sub_mem hXmem (Ideal.mul_mem_left _ _ hUP)) hXγ
        obtain ⟨t, ht⟩ := hmeet _ hYγ (sub_mem hYmem (Ideal.mul_mem_left _ _ hVP'))
        refine ⟨γ, γ', s, t, hγ, hγ', ?_, ?_⟩
        · rw [zero_add, pow_one]; linear_combination hs
        · rw [zero_add, pow_one]; linear_combination ht
      · obtain ⟨a, b, s, t, ha, hb, hXe, hYe⟩ := ih hkpos (by omega)
        have hkE : k < E := by omega
        have hkE₀ : k < E₀ := by omega
        have hE1 : p ^ E₀ = p ^ k * p ^ (E₀ - k) := by rw [← pow_add]; congr 1; omega
        have hE2 : p ^ E = p ^ k * p ^ (E - k) := by rw [← pow_add]; congr 1; omega
        have h3 : p ^ k * (a * t * U + b * s * V + p ^ k * (s * t)) = p ^ E₀ * w - p ^ E * (a * b) := by
          rw [← hXY, ← hUV, hXe, hYe]; ring
        have hexp : p ^ k * (a * t * U + b * s * V + p ^ k * (s * t)) =
            p ^ k * (p ^ (E₀ - k) * w - p ^ (E - k) * (a * b)) := by
          rw [h3, hE1, hE2]; ring
        have hcancel := mul_left_cancel₀ (pow_ne_zero _ hp0) hexp
        have hsum : a * t * U + b * s * V ∈ Ideal.span {p} := by
          have h4 : a * t * U + b * s * V =
              (p ^ (E₀ - k) * w - p ^ (E - k) * (a * b)) - p ^ k * (s * t) := by rw [← hcancel]; ring
          rw [h4]
          refine sub_mem (sub_mem ?_ ?_) ?_
          · exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem _ hpsp _ (by omega))
          · exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem _ hpsp _ (by omega))
          · exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem _ hpsp _ hkpos)
        have hle1 : Ideal.span {p} ≤ Ideal.span {p, V} :=
          Ideal.span_mono (Set.singleton_subset_iff.mpr (Set.mem_insert _ _))
        have hle2 : Ideal.span {p} ≤ Ideal.span {p, U} :=
          Ideal.span_mono (Set.singleton_subset_iff.mpr (Set.mem_insert _ _))
        have htmem : t ∈ Ideal.span {p, V} := by
          have h4 : a * t * U ∈ Ideal.span {p, V} := by
            have h5 := sub_mem (hle1 hsum) (Ideal.mul_mem_left _ (b * s) hVP')
            rwa [add_sub_cancel_right] at h5
          rcases hP'.mem_or_mem h4 with h6 | h6
          · rcases hP'.mem_or_mem h6 with h7 | h7
            · exact absurd (Ideal.eq_top_of_isUnit_mem _ h7 ha) hP'.ne_top
            · exact h7
          · exact absurd h6 hUP'
        have hsmem : s ∈ Ideal.span {p, U} := by
          have h4 : b * s * V ∈ Ideal.span {p, U} := by
            have h5 := sub_mem (hle2 hsum) (Ideal.mul_mem_left _ (a * t) hUP)
            rwa [add_sub_cancel_left] at h5
          rcases hP.mem_or_mem h4 with h6 | h6
          · rcases hP.mem_or_mem h6 with h7 | h7
            · exact absurd (Ideal.eq_top_of_isUnit_mem _ h7 hb) hP.ne_top
            · exact h7
          · exact absurd h6 hVP
        obtain ⟨s₁, s₂, hs12⟩ := Ideal.mem_span_pair.mp hsmem
        obtain ⟨t₁, t₂, ht12⟩ := Ideal.mem_span_pair.mp htmem
        refine ⟨a + p ^ k * s₂, b + p ^ k * t₂, s₁, t₁, ?_, ?_, ?_, ?_⟩
        · exact hunit ha (Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem _ hpm _ hkpos))
        · exact hunit hb (Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem _ hpm _ hkpos))
        · rw [hXe, ← hs12]; ring
        · rw [hYe, ← ht12]; ring
  obtain ⟨a, b, s, t, ha, hb, hXe, hYe⟩ := key (min E E₀) (le_min hE hE₀) le_rfl
  have hexp : p ^ min E E₀ * (a * t * U + b * s * V + p ^ min E E₀ * (s * t)) + p ^ E * (a * b) =
      p ^ E₀ * w := by
    rw [← hXY, ← hUV, hXe, hYe]; ring
  rcases lt_trichotomy E₀ E with hlt | heq | hgt
  · exfalso
    have hm : min E E₀ = E₀ := min_eq_right hlt.le
    rw [hm] at hexp
    have h1 : p ^ E₀ * (a * t * U + b * s * V + p ^ E₀ * (s * t) + p ^ (E - E₀) * (a * b)) = p ^ E₀ * w := by
      rw [← hexp, show p ^ E = p ^ E₀ * p ^ (E - E₀) by rw [← pow_add]; congr 1; omega]; ring
    have hw' := mul_left_cancel₀ (pow_ne_zero _ hp0) h1
    refine (mem_maximalIdeal _).mp ?_ hw
    rw [← hw']
    refine add_mem (add_mem (add_mem ?_ ?_) ?_) ?_
    · exact Ideal.mul_mem_left _ _ hUm
    · exact Ideal.mul_mem_left _ _ hVm
    · exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem _ hpm _ hE₀)
    · exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem _ hpm _ (by omega))
  · refine ⟨heq, a + V * s, b + U * t, ?_, ?_, ?_, ?_⟩
    · exact hunit ha (Ideal.mul_mem_right _ _ hVm)
    · exact hunit hb (Ideal.mul_mem_right _ _ hUm)
    · rw [hXe, show min E E₀ = E by rw [heq, min_self], ← hUV]; ring
    · rw [hYe, show min E E₀ = E by rw [heq, min_self], ← hUV]; ring
  · exfalso
    have hm : min E E₀ = E := min_eq_left hgt.le
    rw [hm] at hexp
    have hpow : p ^ E * p ^ (E₀ - E) = p ^ E₀ := by rw [← pow_add]; congr 1; omega
    have h1 : p ^ E * (a * b + (a * t * U + b * s * V + p ^ E * (s * t))) = p ^ E * (p ^ (E₀ - E) * w) := by
      calc p ^ E * (a * b + (a * t * U + b * s * V + p ^ E * (s * t)))
          = p ^ E * (a * t * U + b * s * V + p ^ E * (s * t)) + p ^ E * (a * b) := by ring
        _ = p ^ E₀ * w := hexp
        _ = p ^ E * (p ^ (E₀ - E) * w) := by rw [← mul_assoc, hpow]
    have h2 := mul_left_cancel₀ (pow_ne_zero _ hp0) h1
    have hab : a * b ∈ maximalIdeal R := by
      have h3 : a * b = p ^ (E₀ - E) * w - (a * t * U + b * s * V + p ^ E * (s * t)) := by rw [← h2]; ring
      rw [h3]
      refine sub_mem ?_ (add_mem (add_mem ?_ ?_) ?_)
      · exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem _ hpm _ (by omega))
      · exact Ideal.mul_mem_left _ _ hUm
      · exact Ideal.mul_mem_left _ _ hVm
      · exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem _ hpm _ hE)
    exact (mem_maximalIdeal _).mp hab (ha.mul hb)

end S_IsLocalRing_eq_and_exists_isUnit_and_eq_mul_of_mul_eq_pow_of_span_pair_isPrime
end P2MW

-- merged from Theorems/Thm_IsLocalRing_eq_and_exists_isUnit_and_eq_mul_of_mul_eq_pow_of_span_pair_isPrime.lean
section
set_option autoImplicit false

theorem IsLocalRing.eq_and_exists_isUnit_and_eq_mul_of_mul_eq_pow_of_span_pair_isPrime
    {R : Type*} [CommRing R] [IsDomain R] [IsLocalRing R]
    {p U V X Y w : R} {E E₀ : ℕ} (hE : 1 ≤ E) (hE₀ : 1 ≤ E₀) (hUV : U * V = p ^ E)
    (hP : (Ideal.span {p, U}).IsPrime) (hP' : (Ideal.span {p, V}).IsPrime)
    (hUP' : U ∉ Ideal.span {p, V}) (hVP : V ∉ Ideal.span {p, U})
    (hw : IsUnit w) (hXY : X * Y = p ^ E₀ * w)
    (hX : ∃ γ, IsUnit γ ∧ X - γ * U ∈ Ideal.span {p, V}) (hY : ∃ γ, IsUnit γ ∧ Y - γ * V ∈ Ideal.span {p, U}) :
    E₀ = E ∧ ∃ a b : R, IsUnit a ∧ IsUnit b ∧ X = U * a ∧ Y = V * b := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_eq_and_exists_isUnit_and_eq_mul_of_mul_eq_pow_of_span_pair_isPrime.solution

end
