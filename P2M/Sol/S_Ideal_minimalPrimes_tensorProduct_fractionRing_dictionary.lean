import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_minimalPrimes_tensorProduct_fractionRing_dictionary

set_option autoImplicit false
open scoped TensorProduct

namespace DICT42

open Algebra.TensorProduct

attribute [local instance] Algebra.TensorProduct.rightAlgebra in

theorem parts12 {S B F : Type} [CommRing S] [IsDomain S] [CommRing B] [Algebra S B]
    [Algebra.IsIntegral S B] [CommRing F] [Algebra S F] [IsFractionRing S F]
    (hdom : ∀ 𝔭 ∈ (⊥ : Ideal B).minimalPrimes, Ideal.comap (algebraMap S B) 𝔭 = ⊥) :
    (∀ 𝔓 : Ideal (F ⊗[S] B), 𝔓.IsPrime →
        Ideal.comap (includeRight : B →ₐ[S] F ⊗[S] B) 𝔓 ∈ (⊥ : Ideal B).minimalPrimes) ∧
    (∀ 𝔭 ∈ (⊥ : Ideal B).minimalPrimes, ∃! 𝔓 : Ideal (F ⊗[S] B),
        𝔓.IsPrime ∧ Ideal.comap (includeRight : B →ₐ[S] F ⊗[S] B) 𝔓 = 𝔭) := by
  set M : Submonoid B := Algebra.algebraMapSubmonoid B (nonZeroDivisors S) with hM
  haveI : IsLocalization M (F ⊗[S] B) :=
    IsLocalization.tensorRight (R := S) (S := B) F (nonZeroDivisors S)
  have hcomap : ∀ 𝔓 : Ideal (F ⊗[S] B),
      Ideal.comap (includeRight : B →ₐ[S] F ⊗[S] B) 𝔓 = 𝔓.under B := fun 𝔓 => rfl

  have hdisj : ∀ 𝔮 : Ideal B, Disjoint (M : Set B) 𝔮 ↔ Ideal.comap (algebraMap S B) 𝔮 = ⊥ := by
    intro 𝔮
    constructor
    · intro hd
      rw [eq_bot_iff]
      intro s hs
      rw [Ideal.mem_comap] at hs
      rw [Ideal.mem_bot]
      by_contra hs0
      have hsM : algebraMap S B s ∈ M :=
        Algebra.mem_algebraMapSubmonoid_of_mem (⟨s, mem_nonZeroDivisors_of_ne_zero hs0⟩ : nonZeroDivisors S)
      exact Set.disjoint_left.mp hd hsM hs
    · intro h
      refine Set.disjoint_left.mpr ?_
      rintro b ⟨s, hs, rfl⟩ hmem
      have h' : s ∈ Ideal.comap (algebraMap S B) 𝔮 := hmem
      rw [h, Ideal.mem_bot] at h'
      exact nonZeroDivisors.ne_zero hs h'

  have hmin : ∀ 𝔮 : Ideal B, 𝔮.IsPrime → Ideal.comap (algebraMap S B) 𝔮 = ⊥ →
      𝔮 ∈ (⊥ : Ideal B).minimalPrimes := by
    intro 𝔮 h𝔮 h0
    refine ⟨⟨h𝔮, bot_le⟩, ?_⟩
    rintro 𝔮' ⟨h𝔮', -⟩ hle
    by_contra hne
    have hlt : 𝔮' < 𝔮 := lt_of_le_of_ne hle (fun h => hne (h ▸ le_rfl))
    have hlt' := Ideal.IsIntegral.comap_lt_comap (R := S) hlt
    rw [h0] at hlt'
    exact not_lt_bot hlt'
  constructor
  · intro 𝔓 h𝔓
    obtain ⟨hprime, hd⟩ := (IsLocalization.isPrime_iff_isPrime_disjoint M (F ⊗[S] B) 𝔓).mp h𝔓
    rw [hcomap]
    exact hmin _ hprime ((hdisj _).mp hd)
  · intro 𝔭 h𝔭
    have hprime : 𝔭.IsPrime := h𝔭.1.1
    have hd : Disjoint (M : Set B) 𝔭 := (hdisj 𝔭).mpr (hdom 𝔭 h𝔭)
    refine ⟨Ideal.map (algebraMap B (F ⊗[S] B)) 𝔭,
      ⟨IsLocalization.isPrime_of_isPrime_disjoint M _ 𝔭 hprime hd, ?_⟩, ?_⟩
    · rw [hcomap]
      exact IsLocalization.under_map_of_isPrime_disjoint M _ hprime hd
    · rintro 𝔓' ⟨-, hc⟩
      rw [hcomap] at hc
      rw [← hc]
      exact (IsLocalization.map_under M (F ⊗[S] B) 𝔓').symm

theorem part3 {S B F : Type} [CommRing S] [CommRing B] [Algebra S B] [CommRing F] [Algebra S F]
    (e : B ≃ₐ[S] B) :
    ∃ ee : F ⊗[S] B ≃ₐ[F] F ⊗[S] B, ∀ b : B,
      ee ((includeRight : B →ₐ[S] F ⊗[S] B) b) = (includeRight : B →ₐ[S] F ⊗[S] B) (e b) :=
  ⟨Algebra.TensorProduct.congr (AlgEquiv.refl : F ≃ₐ[F] F) e, fun b => by
    rw [Algebra.TensorProduct.congr_apply, includeRight_apply, includeRight_apply, map_tmul]
    rfl⟩

theorem main
    (A B : Type) [CommRing A] [CommRing B] [Algebra A B] (j₀ : B)
    [IsDomain ↥(Algebra.adjoin A ({j₀} : Set B))]
    (hint : Algebra.IsIntegral ↥(Algebra.adjoin A ({j₀} : Set B)) B)
    (hdom : ∀ 𝔭 ∈ (⊥ : Ideal B).minimalPrimes,
      Ideal.comap (algebraMap ↥(Algebra.adjoin A ({j₀} : Set B)) B) 𝔭 = ⊥) :
    letI S := ↥(Algebra.adjoin A ({j₀} : Set B))
    letI F := FractionRing S
    letI R := F ⊗[S] B
    letI ιR : B →ₐ[S] R := Algebra.TensorProduct.includeRight
    (∀ 𝔓 : Ideal R, 𝔓.IsPrime → Ideal.comap ιR 𝔓 ∈ (⊥ : Ideal B).minimalPrimes) ∧
    (∀ 𝔭 ∈ (⊥ : Ideal B).minimalPrimes, ∃! 𝔓 : Ideal R, 𝔓.IsPrime ∧ Ideal.comap ιR 𝔓 = 𝔭) ∧
    (∀ e : B ≃ₐ[A] B, e j₀ = j₀ →
      ∃ ee : R ≃ₐ[F] R, ∀ b : B, ee (ιR b) = ιR (e b)) := by
  haveI := hint

  have hfix : ∀ (e : B ≃ₐ[A] B), e j₀ = j₀ → ∀ b ∈ Algebra.adjoin A ({j₀} : Set B), e b = b := by
    intro e he b hb
    have hle : Algebra.adjoin A ({j₀} : Set B) ≤ AlgHom.equalizer (e : B →ₐ[A] B) (AlgHom.id A B) :=
      Algebra.adjoin_le (by
        intro x hx
        rw [Set.mem_singleton_iff] at hx
        subst hx
        rw [SetLike.mem_coe, AlgHom.mem_equalizer]
        exact he)
    exact (AlgHom.mem_equalizer _ _ _).mp (hle hb)
  refine ⟨(parts12 hdom).1, (parts12 hdom).2, ?_⟩
  intro e he
  let eS : B ≃ₐ[↥(Algebra.adjoin A ({j₀} : Set B))] B :=
    AlgEquiv.ofRingEquiv (f := e.toRingEquiv) (fun s => hfix e he s s.2)
  obtain ⟨ee, hee⟩ := part3 (F := FractionRing ↥(Algebra.adjoin A ({j₀} : Set B))) eS
  exact ⟨ee, fun b => hee b⟩

end DICT42

theorem solution
    (A B : Type) [CommRing A] [CommRing B] [Algebra A B] (j₀ : B)
    [IsDomain ↥(Algebra.adjoin A ({j₀} : Set B))]
    (hint : Algebra.IsIntegral ↥(Algebra.adjoin A ({j₀} : Set B)) B)
    (hdom : ∀ 𝔭 ∈ (⊥ : Ideal B).minimalPrimes,
      Ideal.comap (algebraMap ↥(Algebra.adjoin A ({j₀} : Set B)) B) 𝔭 = ⊥) :
    letI S := ↥(Algebra.adjoin A ({j₀} : Set B))
    letI F := FractionRing S
    letI R := F ⊗[S] B
    letI ιR : B →ₐ[S] R := Algebra.TensorProduct.includeRight
    (∀ 𝔓 : Ideal R, 𝔓.IsPrime → Ideal.comap ιR 𝔓 ∈ (⊥ : Ideal B).minimalPrimes) ∧
    (∀ 𝔭 ∈ (⊥ : Ideal B).minimalPrimes, ∃! 𝔓 : Ideal R, 𝔓.IsPrime ∧ Ideal.comap ιR 𝔓 = 𝔭) ∧
    (∀ e : B ≃ₐ[A] B, e j₀ = j₀ →
      ∃ ee : R ≃ₐ[F] R, ∀ b : B, ee (ιR b) = ιR (e b)) :=
  DICT42.main A B j₀ hint hdom

end S_Ideal_minimalPrimes_tensorProduct_fractionRing_dictionary
end P2MW

-- merged from Theorems/Thm_Ideal_minimalPrimes_tensorProduct_fractionRing_dictionary.lean
section
set_option autoImplicit false
open scoped TensorProduct

theorem Ideal.minimalPrimes_tensorProduct_fractionRing_dictionary
    (A B : Type) [CommRing A] [CommRing B] [Algebra A B] (j₀ : B)
    [IsDomain ↥(Algebra.adjoin A ({j₀} : Set B))]
    (hint : Algebra.IsIntegral ↥(Algebra.adjoin A ({j₀} : Set B)) B)
    (hdom : ∀ 𝔭 ∈ (⊥ : Ideal B).minimalPrimes,
      Ideal.comap (algebraMap ↥(Algebra.adjoin A ({j₀} : Set B)) B) 𝔭 = ⊥) :
    letI S := ↥(Algebra.adjoin A ({j₀} : Set B))
    letI F := FractionRing S
    letI R := F ⊗[S] B
    letI ιR : B →ₐ[S] R := Algebra.TensorProduct.includeRight
    (∀ 𝔓 : Ideal R, 𝔓.IsPrime → Ideal.comap ιR 𝔓 ∈ (⊥ : Ideal B).minimalPrimes) ∧
    (∀ 𝔭 ∈ (⊥ : Ideal B).minimalPrimes, ∃! 𝔓 : Ideal R, 𝔓.IsPrime ∧ Ideal.comap ιR 𝔓 = 𝔭) ∧
    (∀ e : B ≃ₐ[A] B, e j₀ = j₀ →
      ∃ ee : R ≃ₐ[F] R, ∀ b : B, ee (ιR b) = ιR (e b)) := by p2m_exact_reverting @_root_.P2MW.S_Ideal_minimalPrimes_tensorProduct_fractionRing_dictionary.solution

end
