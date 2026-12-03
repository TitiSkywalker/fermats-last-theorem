import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Compare
import Mathlib.RingTheory.WittVector.Complete
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Ring.Under.Limits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Morphisms.Affine
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.FaithfullyFlat
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.WittVector.Domain
import Mathlib.RingTheory.WittVector.MulCoeff
import Mathlib.RingTheory.WittVector.Teichmuller
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_isDedekindDomain_ringHom_flat_and_forall_exists_isDiscreteValuationRing_of_isUnit_of_charZero

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry IsLocalRing

namespace ASM21
namespace E4

theorem away_lift (n : ℕ) (hn0 : (n : ℤ) ≠ 0) (T : Type) [CommRing T] [IsDomain T] [CharZero T] (hT : IsUnit ((n : ℕ) : T)) :
    ∃ i : Localization.Away (n : ℤ) →+* T, Function.Injective i ∧
      (∀ z : ℤ, i (algebraMap ℤ (Localization.Away (n : ℤ)) z) = (z : T)) ∧
      (letI := i.toAlgebra; Module.Flat (Localization.Away (n : ℤ)) T) := by
  classical
  have hM : Submonoid.powers (n : ℤ) ≤ nonZeroDivisors ℤ := powers_le_nonZeroDivisors_of_noZeroDivisors hn0
  haveI : IsDomain (Localization.Away (n : ℤ)) := IsLocalization.isDomain_localization hM
  haveI : IsDedekindDomain (Localization.Away (n : ℤ)) := IsLocalization.isDedekindDomain ℤ hM _
  have hnT : IsUnit (Int.castRingHom T (n : ℤ)) := by simpa using hT
  let i : Localization.Away (n : ℤ) →+* T := Localization.awayLift (Int.castRingHom T) (n : ℤ) hnT
  have hi_alg : ∀ z : ℤ, i (algebraMap ℤ _ z) = (z : T) := fun z => by
    simp [i, Localization.awayLift, IsLocalization.Away.lift, IsLocalization.lift_eq]
  have hinj : Function.Injective i := by
    intro x y hxy
    obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective (Submonoid.powers (n : ℤ)) x
    obtain ⟨⟨b, t⟩, rfl⟩ := IsLocalization.mk'_surjective (Submonoid.powers (n : ℤ)) y
    rw [IsLocalization.mk'_eq_iff_eq]
    have ha := congrArg (fun w => w * i (algebraMap ℤ _ s) * i (algebraMap ℤ _ t)) hxy
    simp only at ha
    have e1 : i (IsLocalization.mk' _ a s) * i (algebraMap ℤ _ ↑s) = i (algebraMap ℤ _ a) := by
      rw [← map_mul, IsLocalization.mk'_spec]
    have e2 : i (IsLocalization.mk' _ b t) * i (algebraMap ℤ _ ↑t) = i (algebraMap ℤ _ b) := by
      rw [← map_mul, IsLocalization.mk'_spec]
    have : i (algebraMap ℤ _ a) * i (algebraMap ℤ _ ↑t) = i (algebraMap ℤ _ b) * i (algebraMap ℤ _ ↑s) := by
      calc i (algebraMap ℤ _ a) * i (algebraMap ℤ _ ↑t)
          = i (IsLocalization.mk' _ a s) * i (algebraMap ℤ _ ↑s) * i (algebraMap ℤ _ ↑t) := by rw [e1]
        _ = i (IsLocalization.mk' _ b t) * i (algebraMap ℤ _ ↑t) * i (algebraMap ℤ _ ↑s) := by rw [ha]; ring
        _ = i (algebraMap ℤ _ b) * i (algebraMap ℤ _ ↑s) := by rw [e2]
    rw [hi_alg, hi_alg, hi_alg, hi_alg] at this
    have : ((a * (t : ℤ) : ℤ) : T) = ((b * (s : ℤ) : ℤ) : T) := by push_cast; exact this
    have hab := Int.cast_injective this
    congr 1
    linear_combination hab
  refine ⟨i, hinj, hi_alg, ?_⟩
  letI : Algebra (Localization.Away (n : ℤ)) T := i.toAlgebra
  rw [IsDedekindDomain.flat_iff_torsion_eq_bot, Submodule.eq_bot_iff]
  intro x hx
  obtain ⟨⟨a, ha⟩, hax⟩ := (Submodule.mem_torsion_iff x).1 hx
  change (a : Localization.Away (n : ℤ)) • x = 0 at hax
  rw [Algebra.smul_def, mul_eq_zero] at hax
  rcases hax with h | h
  · exfalso
    have : (a : Localization.Away (n : ℤ)) = 0 := hinj (by rw [map_zero]; exact h)
    exact nonZeroDivisors.ne_zero ha this
  · exact h

theorem not_isUnit_of_prime_not_dvd (n : ℕ) (hn0 : (n : ℤ) ≠ 0) (p : ℕ) (hp : p.Prime) (hpn : ¬ p ∣ n) :
    ¬ IsUnit ((p : ℕ) : Localization.Away (n : ℤ)) := by
  classical
  have hM : Submonoid.powers (n : ℤ) ≤ nonZeroDivisors ℤ := powers_le_nonZeroDivisors_of_noZeroDivisors hn0
  rintro ⟨u, hu⟩
  obtain ⟨bs, hb⟩ := IsLocalization.mk'_surjective (Submonoid.powers (n : ℤ)) ((u⁻¹ : (Localization.Away (n : ℤ))ˣ) : Localization.Away (n : ℤ))
  dsimp only at hb
  obtain ⟨k, hk⟩ := (Submonoid.mem_powers_iff _ _).1 bs.2.2

  have hpu : (algebraMap ℤ (Localization.Away (n : ℤ))) (p : ℤ) = (u : Localization.Away (n : ℤ)) := by rw [hu]; simp
  have hspec := IsLocalization.mk'_spec (Localization.Away (n : ℤ)) bs.1 bs.2
  have hone : (algebraMap ℤ (Localization.Away (n : ℤ))) (p : ℤ) * IsLocalization.mk' _ bs.1 bs.2 = 1 := by
    rw [hpu, hb, Units.mul_inv]
  have h1 : (algebraMap ℤ (Localization.Away (n : ℤ)) (p * bs.1)) = algebraMap ℤ _ ((n : ℤ) ^ k) := by
    calc (algebraMap ℤ (Localization.Away (n : ℤ)) (p * bs.1))
        = (algebraMap ℤ _ (p : ℤ)) * (IsLocalization.mk' _ bs.1 bs.2 * algebraMap ℤ _ (bs.2 : ℤ)) := by rw [map_mul, hspec]
      _ = algebraMap ℤ _ (bs.2 : ℤ) := by rw [← mul_assoc, hone, one_mul]
      _ = algebraMap ℤ _ ((n : ℤ) ^ k) := by rw [hk]
  have h2 : (p : ℤ) * bs.1 = (n : ℤ) ^ k := IsLocalization.injective (Localization.Away (n : ℤ)) hM h1
  have h3 : (p : ℤ) ∣ (n : ℤ) ^ k := ⟨bs.1, h2.symm⟩
  have h4 : (p : ℤ) ∣ (n : ℤ) := (Int.prime_iff_natAbs_prime.2 (by simpa using hp)).dvd_of_dvd_pow h3
  exact hpn (by exact_mod_cast h4)

end ASM21.E4

namespace ASM21
namespace E4

theorem witt_witness (n : ℕ) (hn0 : (n : ℤ) ≠ 0) (p : ℕ) [hp : Fact p.Prime] (hpn : ¬ p ∣ n) :
    ∃ (W : Type) (_ : CommRing W) (_ : IsDomain W) (_ : IsDiscreteValuationRing W)
      (_ : IsAdicComplete (IsLocalRing.maximalIdeal W) W) (_ : IsAlgClosed (IsLocalRing.ResidueField W))
      (_ : Algebra (Localization.Away (n : ℤ)) W),
      Module.Flat (Localization.Away (n : ℤ)) W ∧
        (IsLocalRing.maximalIdeal W).comap (algebraMap (Localization.Away (n : ℤ)) W) =
          Ideal.map (algebraMap ℤ (Localization.Away (n : ℤ))) (Ideal.span {(p : ℤ)}) := by
  classical
  let k := AlgebraicClosure (ZMod p)
  let W := WittVector p k

  haveI : CharZero W := by
    have hf : Function.Injective ((WittVector.map (algebraMap (ZMod p) k)).comp (WittVector.equiv p).symm.toRingHom) := by
      apply (WittVector.map_injective _ (algebraMap (ZMod p) k).injective).comp
      exact (WittVector.equiv p).symm.injective
    exact charZero_of_injective_ringHom hf

  have hnk : ((n : ℕ) : k) ≠ 0 := fun h => hpn ((CharP.cast_eq_zero_iff k p n).1 h)
  have hnW : IsUnit ((n : ℕ) : W) := by
    apply WittVector.isUnit_of_coeff_zero_ne_zero
    rw [← WittVector.constantCoeff_apply, map_natCast]
    exact hnk
  obtain ⟨iW, hinjW, hiW, hflatW⟩ := away_lift n hn0 W hnW
  letI algW : Algebra (Localization.Away (n : ℤ)) W := iW.toAlgebra
  have hmax : IsLocalRing.maximalIdeal W = Ideal.span {(p : W)} := (WittVector.irreducible p).maximalIdeal_eq
  have hadic : IsAdicComplete (IsLocalRing.maximalIdeal W) W := by
    rw [hmax]; exact WittVector.isAdicCompleteIdealSpanP
  have halg : IsAlgClosed (IsLocalRing.ResidueField W) := by
    let e : IsLocalRing.ResidueField W ≃+* k := (Ideal.quotEquivOfEq hmax).trans WittVector.quotientPEquiv
    exact IsAlgClosed.of_ringEquiv k _ e.symm
  refine ⟨W, inferInstance, inferInstance, inferInstance, hadic, halg, algW, hflatW, ?_⟩

  set P' := (IsLocalRing.maximalIdeal W).comap (algebraMap (Localization.Away (n : ℤ)) W) with hP'
  have hP'ne : P' ≠ ⊤ := Ideal.comap_ne_top _ (IsLocalRing.maximalIdeal.isMaximal W).ne_top
  have hunder : Ideal.under ℤ P' = Ideal.span {(p : ℤ)} := by
    symm
    have hpmax : (Ideal.span {(p : ℤ)}).IsMaximal :=
      Ring.DimensionLEOne.maximalOfPrime (by simpa using hp.out.ne_zero)
        ((Ideal.span_singleton_prime (by exact_mod_cast hp.out.ne_zero)).2 (Nat.prime_iff_prime_int.1 hp.out))
    refine hpmax.eq_of_le (Ideal.comap_ne_top _ hP'ne) ?_
    rw [Ideal.span_le, Set.singleton_subset_iff]
    show algebraMap (Localization.Away (n : ℤ)) W (algebraMap ℤ (Localization.Away (n : ℤ)) (p : ℤ)) ∈ IsLocalRing.maximalIdeal W
    rw [show algebraMap (Localization.Away (n : ℤ)) W = iW from rfl, hiW, hmax]
    exact_mod_cast Ideal.mem_span_singleton_self (p : W)
  rw [← hunder]
  exact (IsLocalization.map_under (Submonoid.powers (n : ℤ)) (Localization.Away (n : ℤ)) P').symm

end ASM21.E4

theorem solution
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] [CharZero 𝒪] (n : ℕ) (hn : IsUnit ((n : ℕ) : 𝒪)) :
    ∃ (B₀ : Type) (_ : CommRing B₀) (_ : IsDedekindDomain B₀) (i : B₀ →+* 𝒪),
      Flat (Spec.map (CommRingCat.ofHom i)) ∧ IsUnit ((n : ℕ) : B₀) ∧
      (∀ 𝔭 : Ideal B₀, 𝔭.IsMaximal →
        ∃ (W : Type) (_ : CommRing W) (_ : IsDomain W) (_ : IsDiscreteValuationRing W)
          (_ : IsAdicComplete (IsLocalRing.maximalIdeal W) W) (_ : IsAlgClosed (IsLocalRing.ResidueField W))
          (_ : Algebra B₀ W), Module.Flat B₀ W ∧ (IsLocalRing.maximalIdeal W).comap (algebraMap B₀ W) = 𝔭) := by
  classical
  have hn0' : n ≠ 0 := by rintro rfl; simp at hn
  have hn0 : (n : ℤ) ≠ 0 := by exact_mod_cast hn0'
  have hM : Submonoid.powers (n : ℤ) ≤ nonZeroDivisors ℤ := powers_le_nonZeroDivisors_of_noZeroDivisors hn0
  haveI : IsDomain (Localization.Away (n : ℤ)) := IsLocalization.isDomain_localization hM
  haveI : IsDedekindDomain (Localization.Away (n : ℤ)) := IsLocalization.isDedekindDomain ℤ hM _
  obtain ⟨i, hinj, hi, hflat⟩ := ASM21.E4.away_lift n hn0 𝒪 hn
  have hnB : IsUnit ((n : ℕ) : Localization.Away (n : ℤ)) := by
    have : ((n : ℕ) : Localization.Away (n : ℤ)) = algebraMap ℤ _ (n : ℤ) := by simp
    rw [this]; exact IsLocalization.Away.algebraMap_isUnit (n : ℤ)
  refine ⟨Localization.Away (n : ℤ), inferInstance, inferInstance, i, ?_, hnB, ?_⟩
  · rw [HasRingHomProperty.Spec_iff (P := @Flat)]; exact hflat
  intro 𝔭 h𝔭

  let q : Ideal ℤ := Ideal.under ℤ 𝔭
  have hqprime : q.IsPrime := Ideal.IsPrime.under ℤ 𝔭
  have h𝔭q : Ideal.map (algebraMap ℤ (Localization.Away (n : ℤ))) q = 𝔭 := IsLocalization.map_under (Submonoid.powers (n : ℤ)) (Localization.Away (n : ℤ)) 𝔭

  have hqne : q ≠ ⊥ := by
    intro hq0
    have h𝔭0 : 𝔭 = ⊥ := by rw [← h𝔭q, hq0, Ideal.map_bot]
    obtain ⟨p₀, hp₀n, hp₀⟩ := Nat.exists_infinite_primes (n + 1)
    have hp₀dvd : ¬ p₀ ∣ n := fun h => by
      have := Nat.le_of_dvd (Nat.pos_of_ne_zero hn0') h; omega
    have hne : Ideal.span {((p₀ : ℕ) : Localization.Away (n : ℤ))} ≠ ⊥ := by
      rw [Ne, Ideal.span_singleton_eq_bot]
      have : ((p₀ : ℕ) : Localization.Away (n : ℤ)) = algebraMap ℤ _ (p₀ : ℤ) := by simp
      rw [this, ← map_zero (algebraMap ℤ (Localization.Away (n : ℤ)))]
      intro h
      have := IsLocalization.injective (Localization.Away (n : ℤ)) hM h
      exact hp₀.ne_zero (by exact_mod_cast this)
    by_cases htop : Ideal.span {((p₀ : ℕ) : Localization.Away (n : ℤ))} = ⊤
    · exact ASM21.E4.not_isUnit_of_prime_not_dvd n hn0 p₀ hp₀ hp₀dvd (Ideal.span_singleton_eq_top.1 htop)
    · exact hne ((h𝔭0 ▸ h𝔭).eq_of_le htop bot_le).symm

  obtain ⟨g, hg⟩ : ∃ g : ℤ, q = Ideal.span {g} := ⟨_, (Ideal.span_singleton_generator q).symm⟩
  have hg0 : g ≠ 0 := fun h => hqne (by rw [hg, h, Ideal.span_singleton_eq_bot])
  have hgprime : Prime g := (Ideal.span_singleton_prime hg0).1 (hg ▸ hqprime)
  set p : ℕ := g.natAbs with hpdef
  have hp : p.Prime := Int.prime_iff_natAbs_prime.1 hgprime
  have hqp : q = Ideal.span {(p : ℤ)} := by rw [hg, hpdef, Int.span_natAbs]
  have hpn : ¬ p ∣ n := by
    intro hdvd
    have hpu : IsUnit ((p : ℕ) : Localization.Away (n : ℤ)) :=
      isUnit_of_dvd_unit (Nat.cast_dvd_cast hdvd) hnB
    have hpmem : ((p : ℕ) : Localization.Away (n : ℤ)) ∈ 𝔭 := by
      have : (p : ℤ) ∈ q := by rw [hqp]; exact Ideal.mem_span_singleton_self _
      have := Ideal.mem_comap.1 this
      simpa using this
    exact h𝔭.ne_top (Ideal.eq_top_of_isUnit_mem _ hpmem hpu)
  haveI : Fact p.Prime := ⟨hp⟩
  obtain ⟨W, _, _, _, hadic, halg, algW, hflatW, hcomap⟩ := ASM21.E4.witt_witness n hn0 p hpn
  refine ⟨W, inferInstance, inferInstance, inferInstance, hadic, halg, algW, hflatW, ?_⟩
  rw [hcomap, ← hqp, h𝔭q]

end S_AlgebraicGeometry_exists_isDedekindDomain_ringHom_flat_and_forall_exists_isDiscreteValuationRing_of_isUnit_of_charZero
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_isDedekindDomain_ringHom_flat_and_forall_exists_isDiscreteValuationRing_of_isUnit_of_charZero.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry IsLocalRing

theorem AlgebraicGeometry.exists_isDedekindDomain_ringHom_flat_and_forall_exists_isDiscreteValuationRing_of_isUnit_of_charZero
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] [CharZero 𝒪] (n : ℕ) (hn : IsUnit ((n : ℕ) : 𝒪)) :
    ∃ (B₀ : Type) (_ : CommRing B₀) (_ : IsDedekindDomain B₀) (i : B₀ →+* 𝒪),
      Flat (Spec.map (CommRingCat.ofHom i)) ∧ IsUnit ((n : ℕ) : B₀) ∧
      (∀ 𝔭 : Ideal B₀, 𝔭.IsMaximal →
        ∃ (W : Type) (_ : CommRing W) (_ : IsDomain W) (_ : IsDiscreteValuationRing W)
          (_ : IsAdicComplete (IsLocalRing.maximalIdeal W) W) (_ : IsAlgClosed (IsLocalRing.ResidueField W))
          (_ : Algebra B₀ W), Module.Flat B₀ W ∧ (IsLocalRing.maximalIdeal W).comap (algebraMap B₀ W) = 𝔭) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_isDedekindDomain_ringHom_flat_and_forall_exists_isDiscreteValuationRing_of_isUnit_of_charZero.solution

end
