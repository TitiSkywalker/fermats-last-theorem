import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Ideal.AssociatedPrime.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.UpperLower.Relative
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.MinimalPrime.Colon
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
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

namespace P2MW.S_IsIntegrallyClosed_isDiscreteValuationRing_of_maximalIdeal_mem_associatedPrimes

open IsLocalRing

namespace Ws10Flat

section Local

variable {B : Type*} [CommRing B]

theorem exists_maximalIdeal_eq_colon_of_eq_radical_colon [IsNoetherianRing B] [IsLocalRing B]
    {I : Ideal B} {y : B} (h : maximalIdeal B = (I.colon {y}).radical) :
    ∃ y' : B, maximalIdeal B = I.colon {y'} := by
  classical
  obtain ⟨n, hn⟩ : ∃ n : ℕ, maximalIdeal B ^ n ≤ I.colon {y} :=
    Ideal.exists_pow_le_of_le_radical_of_fg h.le (IsNoetherian.noetherian _)
  have hex : ∃ k : ℕ, maximalIdeal B ^ k ≤ I.colon {y} := ⟨n, hn⟩
  set k := Nat.find hex with hk_def
  have hk : maximalIdeal B ^ k ≤ I.colon {y} := Nat.find_spec hex
  have hk0 : k ≠ 0 := by
    intro hk0
    rw [hk0, pow_zero, Ideal.one_eq_top, top_le_iff] at hk

    rw [hk, Ideal.radical_top] at h
    exact (maximalIdeal.isMaximal B).ne_top h
  obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero hk0
  have hlt : ¬ maximalIdeal B ^ j ≤ I.colon {y} := Nat.find_min hex (by omega)
  obtain ⟨s, hs, hsy⟩ : ∃ s ∈ maximalIdeal B ^ j, s ∉ I.colon {y} := SetLike.not_le_iff_exists.mp hlt
  refine ⟨s * y, le_antisymm ?_ ?_⟩
  · intro m hm
    rw [Submodule.mem_colon_singleton, smul_eq_mul, ← mul_assoc]
    have : m * s ∈ maximalIdeal B ^ k := by
      rw [hj, pow_succ']
      exact Ideal.mul_mem_mul hm hs
    simpa [Submodule.mem_colon_singleton] using hk this
  · refine IsLocalRing.le_maximalIdeal fun htop => hsy ?_
    have h1 : (1 : B) ∈ I.colon {s * y} := by rw [htop]; trivial
    simpa [Submodule.mem_colon_singleton] using h1

theorem colon_bot_quotient_mk_eq (I : Ideal B) (y : B) :
    (⊥ : Submodule B (B ⧸ I)).colon {Ideal.Quotient.mk I y} = I.colon {y} := by
  ext r
  have hr : r • Ideal.Quotient.mk I y = Ideal.Quotient.mk I (r * y) := by
    rw [Algebra.smul_def, Ideal.Quotient.algebraMap_eq, map_mul]
  rw [Submodule.mem_colon_singleton, Submodule.mem_colon_singleton, Submodule.mem_bot, hr,
    Ideal.Quotient.eq_zero_iff_mem, smul_eq_mul]

variable [IsDomain B] [IsNoetherianRing B] [IsIntegrallyClosed B] [IsLocalRing B]

theorem isDiscreteValuationRing_of_maximalIdeal_eq_colon
    {x y : B} (hx : x ≠ 0) (h : maximalIdeal B = (Ideal.span {x}).colon {y}) :
    IsDiscreteValuationRing B := by
  classical
  have h' : ∀ b : B, b ∈ maximalIdeal B ↔ b * y ∈ Ideal.span {x} := fun b => by
    rw [h, Submodule.mem_colon_singleton, smul_eq_mul]
  have h1 : (1 : B) ∉ maximalIdeal B := fun h1 =>
    (maximalIdeal.isMaximal B).ne_top ((Ideal.eq_top_iff_one _).mpr h1)
  have hy : y ∉ Ideal.span {x} := fun hy => h1 ((h' 1).mpr (by simpa using hy))
  have hy0 : y ≠ 0 := by rintro rfl; exact hy (Ideal.zero_mem _)

  have key : ∀ m : B, m ∈ maximalIdeal B → ∃ b : B, m * y = x * b := fun m hm => by
    obtain ⟨b, hb⟩ := Ideal.mem_span_singleton'.mp ((h' m).mp hm)
    exact ⟨b, by rw [← hb, mul_comm]⟩
  choose! b hb using key

  have hnf : ¬ IsField B := by
    intro hF
    apply hy
    obtain ⟨xi, hxi⟩ := hF.mul_inv_cancel hx
    exact Ideal.mem_span_singleton'.mpr ⟨y * xi, by rw [mul_assoc, mul_comm xi x, hxi, mul_one]⟩
  by_cases hcase : ∃ m ∈ maximalIdeal B, b m ∉ maximalIdeal B
  ·
    obtain ⟨m, hm, hbm⟩ := hcase
    have hu : IsUnit (b m) := by
      by_contra hu; exact hbm ((IsLocalRing.mem_maximalIdeal _).mpr hu)
    obtain ⟨u, hu'⟩ := hu
    set n : B := m * ↑u⁻¹ with hn_def
    have hxn : x = y * n := by
      have e := hb m hm
      rw [← hu'] at e
      calc x = x * ↑u * ↑u⁻¹ := by simp
        _ = m * y * ↑u⁻¹ := by rw [e]
        _ = y * n := by ring
    have hn : n ∈ maximalIdeal B := Ideal.mul_mem_right _ _ hm
    have hprinc : (maximalIdeal B).IsPrincipal := by
      refine ⟨⟨n, le_antisymm ?_ ?_⟩⟩
      · intro m' hm'
        have e := hb m' hm'
        rw [hxn] at e
        have : m' = n * b m' := by
          have e' : y * m' = y * (n * b m') := by rw [mul_comm y m', e]; ring
          exact mul_left_cancel₀ hy0 e'
        rw [this]
        exact Ideal.mul_mem_right _ _ (Ideal.mem_span_singleton_self n)
      · rw [Ideal.submodule_span_eq, Ideal.span_singleton_le_iff_mem]
        exact hn
    exact ((IsDiscreteValuationRing.TFAE B hnf).out 0 4).mpr hprinc
  ·
    push Not at hcase
    exfalso
    let K := FractionRing B
    have hinj : Function.Injective (algebraMap B K) := IsFractionRing.injective B K
    have hxK : algebraMap B K x ≠ 0 := fun e => hx (hinj (by rw [e, map_zero]))
    let z : K := algebraMap B K y / algebraMap B K x
    let N : Submodule B K := IsLocalization.coeSubmodule K (maximalIdeal B)
    have hNfg : N.FG := Submodule.FG.map _ (IsNoetherian.noetherian _)
    have hNne : N ≠ ⊥ := by
      intro hN
      have : maximalIdeal B = ⊥ := by
        refine (Submodule.eq_bot_iff _).mpr fun m hm => ?_
        have hmN : algebraMap B K m ∈ N := ⟨m, hm, rfl⟩
        rw [hN, Submodule.mem_bot] at hmN
        exact hinj (by rw [hmN, map_zero])
      exact hnf (IsLocalRing.isField_iff_maximalIdeal_eq.mpr this)
    have hz : ∀ v ∈ N, z • v ∈ N := by
      rintro _ ⟨m, hm, rfl⟩
      refine ⟨b m, hcase m hm, ?_⟩
      have e := hb m hm
      change algebraMap B K (b m) = z • algebraMap B K m
      rw [smul_eq_mul, div_mul_eq_mul_div, eq_div_iff hxK, ← map_mul, ← map_mul]
      congr 1
      rw [mul_comm (b m) x, ← e, mul_comm]
    have hzint : IsIntegral B z := isIntegral_of_smul_mem_submodule N hNne hNfg z hz
    obtain ⟨c, hc⟩ := IsIntegrallyClosed.isIntegral_iff.mp hzint
    apply hy
    refine Ideal.mem_span_singleton'.mpr ⟨c, hinj ?_⟩
    rw [map_mul, hc, div_mul_cancel₀ _ hxK]

theorem isDiscreteValuationRing_of_maximalIdeal_eq_radical_colon
    {x y : B} (hx : x ≠ 0) (h : maximalIdeal B = ((Ideal.span {x}).colon {y}).radical) :
    IsDiscreteValuationRing B := by
  obtain ⟨y', hy'⟩ := exists_maximalIdeal_eq_colon_of_eq_radical_colon h
  exact isDiscreteValuationRing_of_maximalIdeal_eq_colon hx hy'

theorem isDiscreteValuationRing_of_maximalIdeal_mem_associatedPrimes
    {x : B} (hx : x ≠ 0) (h : maximalIdeal B ∈ associatedPrimes B (B ⧸ Ideal.span {x})) :
    IsDiscreteValuationRing B := by
  have h' : IsAssociatedPrime (maximalIdeal B) (B ⧸ Ideal.span {x}) := h
  obtain ⟨z, hz⟩ := h'.eq_radical_colon
  obtain ⟨y, rfl⟩ := Ideal.Quotient.mk_surjective z
  refine isDiscreteValuationRing_of_maximalIdeal_eq_radical_colon hx (y := y) ?_
  rw [hz, colon_bot_quotient_mk_eq]

end Local

end Ws10Flat

theorem solution
    {B : Type*} [CommRing B] [IsDomain B] [IsNoetherianRing B] [IsIntegrallyClosed B] [IsLocalRing B]
    {x : B} (hx : x ≠ 0)
    (h : IsLocalRing.maximalIdeal B ∈ associatedPrimes B (B ⧸ Ideal.span {x})) :
    IsDiscreteValuationRing B :=
  Ws10Flat.isDiscreteValuationRing_of_maximalIdeal_mem_associatedPrimes hx h

end S_IsIntegrallyClosed_isDiscreteValuationRing_of_maximalIdeal_mem_associatedPrimes
end P2MW

-- merged from Theorems/Thm_IsIntegrallyClosed_isDiscreteValuationRing_of_maximalIdeal_mem_associatedPrimes.lean
section
theorem IsIntegrallyClosed.isDiscreteValuationRing_of_maximalIdeal_mem_associatedPrimes
    {B : Type*} [CommRing B] [IsDomain B] [IsNoetherianRing B] [IsIntegrallyClosed B] [IsLocalRing B]
    {x : B} (hx : x ≠ 0)
    (h : IsLocalRing.maximalIdeal B ∈ associatedPrimes B (B ⧸ Ideal.span {x})) :
    IsDiscreteValuationRing B := by p2m_exact_reverting @_root_.P2MW.S_IsIntegrallyClosed_isDiscreteValuationRing_of_maximalIdeal_mem_associatedPrimes.solution

end
