import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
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
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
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

namespace P2MW.S_IsLocalRing_map_maximalIdeal_eq_maximalIdeal_localization_atPrime_of_isReduced_of_isArtinianRing

set_option autoImplicit false

open IsLocalRing

theorem solution
    {C C' : Type} [CommRing C] [IsLocalRing C] [CommRing C'] [Algebra C C']
    (𝔫 : Ideal C') [𝔫.IsMaximal]
    (hle : (maximalIdeal C).map (algebraMap C C') ≤ 𝔫)
    [IsReduced (C' ⧸ (maximalIdeal C).map (algebraMap C C'))]
    [IsArtinianRing (C' ⧸ (maximalIdeal C).map (algebraMap C C'))] :
    (maximalIdeal C).map (algebraMap C (Localization.AtPrime 𝔫)) = maximalIdeal (Localization.AtPrime 𝔫) ∧
    IsLocalHom (algebraMap C (Localization.AtPrime 𝔫)) ∧
    Function.Surjective ((residue (Localization.AtPrime 𝔫)).comp (algebraMap C' (Localization.AtPrime 𝔫))) ∧
    RingHom.ker ((residue (Localization.AtPrime 𝔫)).comp (algebraMap C' (Localization.AtPrime 𝔫))) = 𝔫 := by
  classical
  set M' : Ideal C' := (maximalIdeal C).map (algebraMap C C') with hM'
  haveI : 𝔫.IsPrime := Ideal.IsMaximal.isPrime inferInstance

  have key : ∀ n ∈ 𝔫, ∃ s : C', s ∉ 𝔫 ∧ s * n ∈ M' := by
    intro n hn
    have hker : RingHom.ker (Ideal.Quotient.mk M') ≤ 𝔫 := by rw [Ideal.mk_ker]; exact hle
    haveI hP : (𝔫.map (Ideal.Quotient.mk M')).IsPrime := Ideal.map_isPrime_of_surjective Ideal.Quotient.mk_surjective hker
    let L := Localization.AtPrime (𝔫.map (Ideal.Quotient.mk M'))

    have hmax : maximalIdeal L = ⊥ := by
      obtain ⟨N, hN⟩ := IsArtinianRing.isNilpotent_jacobson_bot (R := L)
      rw [IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top] at hN
      rw [eq_bot_iff]
      intro x hx
      rw [Submodule.mem_bot]
      apply IsReduced.eq_zero x
      refine ⟨N, ?_⟩
      have : x ^ N ∈ maximalIdeal L ^ N := Ideal.pow_mem_pow hx N
      rw [hN] at this
      exact (Submodule.mem_bot L).mp this
    have h1 : algebraMap (C' ⧸ M') L (Ideal.Quotient.mk M' n) = 0 := by
      have : algebraMap (C' ⧸ M') L (Ideal.Quotient.mk M' n) ∈ maximalIdeal L := by
        rw [← Localization.AtPrime.map_eq_maximalIdeal]
        exact Ideal.mem_map_of_mem _ (Ideal.mem_map_of_mem _ hn)
      rwa [hmax, Submodule.mem_bot] at this
    obtain ⟨⟨m, hm⟩, hmn⟩ := (IsLocalization.map_eq_zero_iff (𝔫.map (Ideal.Quotient.mk M')).primeCompl L _).mp h1
    obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective m
    refine ⟨s, fun hs => hm (Ideal.mem_map_of_mem _ hs), ?_⟩
    rw [← Ideal.Quotient.eq_zero_iff_mem, map_mul]
    exact hmn

  have hmapC : (maximalIdeal C).map (algebraMap C (Localization.AtPrime 𝔫)) = M'.map (algebraMap C' (Localization.AtPrime 𝔫)) := by
    rw [hM', Ideal.map_map, ← IsScalarTower.algebraMap_eq]
  have h1 : (maximalIdeal C).map (algebraMap C (Localization.AtPrime 𝔫)) = maximalIdeal (Localization.AtPrime 𝔫) := by
    apply le_antisymm
    · rw [hmapC, ← Localization.AtPrime.map_eq_maximalIdeal]
      exact Ideal.map_mono hle
    · rw [← Localization.AtPrime.map_eq_maximalIdeal, hmapC, Ideal.map_le_iff_le_comap]
      intro n hn
      obtain ⟨s, hs, hsn⟩ := key n hn
      have hu : IsUnit (algebraMap C' (Localization.AtPrime 𝔫) s) := IsLocalization.map_units _ (⟨s, hs⟩ : 𝔫.primeCompl)
      obtain ⟨u, hu'⟩ := hu
      rw [Ideal.mem_comap]
      have : algebraMap C' (Localization.AtPrime 𝔫) n = ↑u⁻¹ * algebraMap C' (Localization.AtPrime 𝔫) (s * n) := by
        rw [map_mul, ← hu', ← mul_assoc, Units.inv_mul, one_mul]
      rw [this]
      exact Ideal.mul_mem_left _ _ (Ideal.mem_map_of_mem _ hsn)
  refine ⟨h1, ⟨fun a ha => ?_⟩, ?_, ?_⟩
  ·
    by_contra hna
    have : algebraMap C (Localization.AtPrime 𝔫) a ∈ maximalIdeal (Localization.AtPrime 𝔫) := by
      rw [← h1]; exact Ideal.mem_map_of_mem _ ((IsLocalRing.mem_maximalIdeal a).mpr hna)
    exact (IsLocalRing.mem_maximalIdeal _).mp this ha
  ·
    intro r
    obtain ⟨d, rfl⟩ := IsLocalRing.residue_surjective r
    obtain ⟨⟨a, ⟨s, hs⟩⟩, rfl⟩ := IsLocalization.mk'_surjective 𝔫.primeCompl d
    obtain ⟨t, m, hm, htm⟩ := (inferInstance : 𝔫.IsMaximal).exists_inv hs
    refine ⟨a * t, ?_⟩
    show residue _ (algebraMap C' _ (a * t)) = residue _ (IsLocalization.mk' (Localization.AtPrime 𝔫) a ⟨s, hs⟩)
    have hm0 : residue (Localization.AtPrime 𝔫) (algebraMap C' _ m) = 0 := by
      rw [IsLocalRing.residue_eq_zero_iff, ← Localization.AtPrime.map_eq_maximalIdeal]
      exact Ideal.mem_map_of_mem _ hm
    have hst : residue (Localization.AtPrime 𝔫) (algebraMap C' _ s) * residue (Localization.AtPrime 𝔫) (algebraMap C' _ t) = 1 := by
      rw [← map_mul, ← map_mul, mul_comm s t, show t * s = 1 - m by rw [← htm]; ring, map_sub, map_one, map_sub, map_one, hm0, sub_zero]
    calc residue _ (algebraMap C' _ (a * t))
        = residue _ (algebraMap C' _ a) * residue _ (algebraMap C' _ t) := by rw [map_mul, map_mul]
      _ = residue _ (IsLocalization.mk' (Localization.AtPrime 𝔫) a ⟨s, hs⟩ * algebraMap C' _ s) * residue _ (algebraMap C' _ t) := by
          rw [IsLocalization.mk'_spec]
      _ = residue _ (IsLocalization.mk' (Localization.AtPrime 𝔫) a ⟨s, hs⟩) *
            (residue _ (algebraMap C' _ s) * residue _ (algebraMap C' _ t)) := by rw [map_mul, mul_assoc]
      _ = residue _ (IsLocalization.mk' (Localization.AtPrime 𝔫) a ⟨s, hs⟩) := by rw [hst, mul_one]
  ·
    ext x
    rw [RingHom.mem_ker, RingHom.comp_apply, IsLocalRing.residue_eq_zero_iff]
    constructor
    · intro hx
      have : x ∈ Ideal.under C' (maximalIdeal (Localization 𝔫.primeCompl)) := hx
      rwa [Localization.AtPrime.under_maximalIdeal] at this
    · intro hx
      rw [← Localization.AtPrime.map_eq_maximalIdeal]
      exact Ideal.mem_map_of_mem _ hx

end S_IsLocalRing_map_maximalIdeal_eq_maximalIdeal_localization_atPrime_of_isReduced_of_isArtinianRing
end P2MW

-- merged from Theorems/Thm_IsLocalRing_map_maximalIdeal_eq_maximalIdeal_localization_atPrime_of_isReduced_of_isArtinianRing.lean
section
set_option autoImplicit false

open IsLocalRing

theorem IsLocalRing.map_maximalIdeal_eq_maximalIdeal_localization_atPrime_of_isReduced_of_isArtinianRing
    {C C' : Type} [CommRing C] [IsLocalRing C] [CommRing C'] [Algebra C C']
    (𝔫 : Ideal C') [𝔫.IsMaximal]
    (hle : (maximalIdeal C).map (algebraMap C C') ≤ 𝔫)
    [IsReduced (C' ⧸ (maximalIdeal C).map (algebraMap C C'))]
    [IsArtinianRing (C' ⧸ (maximalIdeal C).map (algebraMap C C'))] :
    (maximalIdeal C).map (algebraMap C (Localization.AtPrime 𝔫)) = maximalIdeal (Localization.AtPrime 𝔫) ∧
    IsLocalHom (algebraMap C (Localization.AtPrime 𝔫)) ∧
    Function.Surjective ((residue (Localization.AtPrime 𝔫)).comp (algebraMap C' (Localization.AtPrime 𝔫))) ∧
    RingHom.ker ((residue (Localization.AtPrime 𝔫)).comp (algebraMap C' (Localization.AtPrime 𝔫))) = 𝔫 := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_map_maximalIdeal_eq_maximalIdeal_localization_atPrime_of_isReduced_of_isArtinianRing.solution

end
