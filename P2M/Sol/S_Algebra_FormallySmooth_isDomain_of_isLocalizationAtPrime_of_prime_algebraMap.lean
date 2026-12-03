import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Divisibility.Finite
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.NumberTheory.Zsqrtd.QuadraticReciprocity
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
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

namespace P2MW.S_Algebra_FormallySmooth_isDomain_of_isLocalizationAtPrime_of_prime_algebraMap

set_option autoImplicit false

open IsLocalRing

theorem solution
    {A B S : Type} [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [CommRing B] [Algebra A B]
    [Algebra.FormallySmooth A B] [Algebra.FinitePresentation A B]
    (ϖ : A) (hϖ : maximalIdeal A = Ideal.span {ϖ})
    (hprime : Prime (algebraMap A B ϖ))
    (𝔫 : Ideal B) [𝔫.IsMaximal] (hϖ𝔫 : algebraMap A B ϖ ∈ 𝔫)
    [CommRing S] [Algebra B S] [IsLocalization.AtPrime S 𝔫] [IsLocalRing S] :
    IsDomain S := by
  classical

  haveI : Algebra.Smooth A B := {}
  haveI : IsNoetherianRing B := Algebra.FiniteType.isNoetherianRing A B
  haveI : IsNoetherianRing S := IsLocalization.isNoetherianRing 𝔫.primeCompl S inferInstance
  letI : Algebra A S := ((algebraMap B S).comp (algebraMap A B)).toAlgebra
  haveI : IsScalarTower A B S := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : Module.Flat B S := IsLocalization.flat S 𝔫.primeCompl
  haveI : Module.Flat A S := Module.Flat.trans A B S
  have hϖ0 : ϖ ≠ 0 := by
    intro h0
    rw [h0, Ideal.span_singleton_eq_bot.mpr rfl] at hϖ
    exact IsDiscreteValuationRing.not_isField A ((IsLocalRing.isField_iff_maximalIdeal_eq).mpr hϖ)
  set π : S := algebraMap B S (algebraMap A B ϖ) with hπ
  have hπA : ∀ s : S, ϖ • s = π * s := fun s => Algebra.smul_def ϖ s

  have hreg : ∀ s : S, π * s = 0 → s = 0 := by
    intro s hs
    have := Module.Flat.isSMulRegular_of_nonZeroDivisors (M := S) (mem_nonZeroDivisors_of_ne_zero hϖ0)
    exact this (by show ϖ • s = ϖ • (0 : S); rw [hπA, hs, hπA, mul_zero])
  have hregpow : ∀ (n : ℕ) (s : S), π ^ n * s = 0 → s = 0 := by
    intro n
    induction n with
    | zero => intro s hs; simpa using hs
    | succ n ih =>
      intro s hs
      rw [pow_succ, mul_assoc] at hs
      exact hreg _ (ih _ hs)

  have hπ𝔪 : π ∈ maximalIdeal S := by
    rw [hπ]; exact (IsLocalization.AtPrime.to_map_mem_maximal_iff S 𝔫 _).mpr hϖ𝔫
  have hπ0 : π ≠ 0 := fun h0 => by
    have := hreg 1 (by rw [h0, zero_mul])
    exact one_ne_zero this
  have hπprime : Prime π := by
    have hdisj : Disjoint (𝔫.primeCompl : Set B) (Ideal.span {algebraMap A B ϖ} : Set B) := by
      rw [Set.disjoint_left]
      intro b hb hb'
      exact hb ((Ideal.span_singleton_le_iff_mem _).mpr hϖ𝔫 hb')
    haveI : (Ideal.span {algebraMap A B ϖ}).IsPrime := (Ideal.span_singleton_prime hprime.ne_zero).mpr hprime
    have hP : ((Ideal.span {algebraMap A B ϖ}).map (algebraMap B S)).IsPrime :=
      IsLocalization.isPrime_of_isPrime_disjoint 𝔫.primeCompl S _ inferInstance hdisj
    rw [Ideal.map_span, Set.image_singleton] at hP
    exact (Ideal.span_singleton_prime hπ0).mp hP

  have hkrull : ⨅ n : ℕ, (Ideal.span {π}) ^ n = ⊥ :=
    Ideal.iInf_pow_eq_bot_of_isLocalRing _ (fun h => hπprime.not_unit
      (Ideal.span_singleton_eq_top.mp h))
  have hdecomp : ∀ a : S, a ≠ 0 → ∃ (m : ℕ) (a' : S), a = π ^ m * a' ∧ ¬ π ∣ a' := by
    intro a ha
    have hex : ∃ n : ℕ, ¬ π ^ n ∣ a := by
      by_contra hall
      push_neg at hall
      apply ha
      have : a ∈ ⨅ n : ℕ, (Ideal.span {π}) ^ n := by
        rw [Submodule.mem_iInf]; intro n
        rw [Ideal.span_singleton_pow, Ideal.mem_span_singleton]; exact hall n
      rwa [hkrull, Submodule.mem_bot] at this
    let k := Nat.find hex
    have hk : ¬ π ^ k ∣ a := Nat.find_spec hex
    have hk0 : k ≠ 0 := fun h => hk (by rw [h, pow_zero]; exact one_dvd a)
    obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hk0
    have hdvd : π ^ m ∣ a := by
      have := Nat.find_min hex (show m < k by omega)
      push_neg at this; exact this
    obtain ⟨a', ha'⟩ := hdvd
    refine ⟨m, a', ha', fun hd => hk ?_⟩
    rw [hm, pow_succ, ha']
    exact mul_dvd_mul_left _ hd

  haveI : NoZeroDivisors S := ⟨fun {a b} hab => by
    by_contra hne
    push_neg at hne
    obtain ⟨ha, hb⟩ := hne
    obtain ⟨m, a', rfl, ha'⟩ := hdecomp a ha
    obtain ⟨k, b', rfl, hb'⟩ := hdecomp b hb
    have : π ^ (m + k) * (a' * b') = 0 := by rw [← hab]; ring
    have h0 := hregpow _ _ this
    rcases hπprime.dvd_or_dvd (show π ∣ a' * b' by rw [h0]; exact dvd_zero π) with h | h
    · exact ha' h
    · exact hb' h⟩
  exact NoZeroDivisors.to_isDomain S

end S_Algebra_FormallySmooth_isDomain_of_isLocalizationAtPrime_of_prime_algebraMap
end P2MW

-- merged from Theorems/Thm_Algebra_FormallySmooth_isDomain_of_isLocalizationAtPrime_of_prime_algebraMap.lean
section
set_option autoImplicit false

open IsLocalRing

theorem Algebra.FormallySmooth.isDomain_of_isLocalizationAtPrime_of_prime_algebraMap
    {A B S : Type} [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [CommRing B] [Algebra A B]
    [Algebra.FormallySmooth A B] [Algebra.FinitePresentation A B]
    (ϖ : A) (hϖ : maximalIdeal A = Ideal.span {ϖ})
    (hprime : Prime (algebraMap A B ϖ))
    (𝔫 : Ideal B) [𝔫.IsMaximal] (hϖ𝔫 : algebraMap A B ϖ ∈ 𝔫)
    [CommRing S] [Algebra B S] [IsLocalization.AtPrime S 𝔫] [IsLocalRing S] :
    IsDomain S := by p2m_exact_reverting @_root_.P2MW.S_Algebra_FormallySmooth_isDomain_of_isLocalizationAtPrime_of_prime_algebraMap.solution

end
