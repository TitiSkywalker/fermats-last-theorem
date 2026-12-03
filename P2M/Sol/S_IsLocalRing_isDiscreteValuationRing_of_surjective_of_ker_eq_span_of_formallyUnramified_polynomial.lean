import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.RingHom.Unramified
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_isDiscreteValuationRing_of_surjective_of_ker_eq_span_of_formallyUnramified_polynomial

set_option autoImplicit false

open IsLocalRing Polynomial

theorem solution
    {A : Type} [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    (ϖ : A) (hϖ : IsLocalRing.maximalIdeal A = Ideal.span {ϖ})
    {S : Type} [CommRing S] [IsLocalRing S]
    (φ : Polynomial A →+* S) (hφu : φ.FormallyUnramified) (hφf : φ.EssFiniteType)
    (ht : φ Polynomial.X ∈ IsLocalRing.maximalIdeal S)
    {T : Type} [CommRing T] [IsDomain T]
    (π : S →+* T) (hπ : Function.Surjective π)
    (hker : RingHom.ker π = Ideal.span {φ (Polynomial.C ϖ)})
    (ht0 : π (φ Polynomial.X) ≠ 0) :
    ∃ _ : IsDiscreteValuationRing T, IsLocalRing.maximalIdeal T = Ideal.span {π (φ Polynomial.X)} := by
  classical

  letI algS : Algebra (Polynomial A) S := φ.toAlgebra
  haveI hfu : Algebra.FormallyUnramified (Polynomial A) S := hφu
  haveI hft : Algebra.EssFiniteType (Polynomial A) S := hφf
  have hφalg : algebraMap (Polynomial A) S = φ := rfl

  haveI : IsNoetherianRing S := Algebra.EssFiniteType.isNoetherianRing (Polynomial A) S
  haveI : IsNoetherianRing T := isNoetherianRing_of_surjective S T π hπ
  haveI : IsLocalRing T := IsLocalRing.of_surjective' π hπ

  have hϖS : φ (C ϖ) ∈ maximalIdeal S := by
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    have htop : RingHom.ker π = ⊤ := by
      rw [hker, Ideal.span_singleton_eq_top]
      exact hu
    have h1 : (1 : S) ∈ RingHom.ker π := htop ▸ Submodule.mem_top
    rw [RingHom.mem_ker, map_one] at h1
    exact one_ne_zero h1

  set P : Ideal (Polynomial A) := (maximalIdeal S).comap φ with hPdef
  haveI hPprime : P.IsPrime := Ideal.comap_isPrime φ (maximalIdeal S)
  have hCP : C ϖ ∈ P := hϖS
  have hXP : (X : Polynomial A) ∈ P := ht
  have hPle : P ≤ Ideal.span {C ϖ, (X : Polynomial A)} := by
    intro f hf
    have hsplit : (X : Polynomial A) * f.divX + C (f.coeff 0) = f := X_mul_divX_add f
    have hXf : (X : Polynomial A) * f.divX ∈ P := Ideal.mul_mem_right _ _ hXP
    have hC0 : C (f.coeff 0) ∈ P := by
      have : C (f.coeff 0) = f - X * f.divX := by
        rw [eq_sub_iff_add_eq, add_comm]
        exact hsplit
      rw [this]
      exact Ideal.sub_mem _ hf hXf

    have hc0 : f.coeff 0 ∈ maximalIdeal A := by
      rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
      intro hu
      have hu' : IsUnit (φ (C (f.coeff 0))) := (hu.map C).map φ
      have hm : φ (C (f.coeff 0)) ∈ maximalIdeal S := hC0
      exact (IsLocalRing.mem_maximalIdeal _).mp hm hu'
    rw [hϖ, Ideal.mem_span_singleton'] at hc0
    obtain ⟨a, ha⟩ := hc0
    rw [← hsplit, ← ha, map_mul]
    refine Ideal.add_mem _ ?_ ?_
    · exact Ideal.mul_mem_right _ _ (Ideal.subset_span (by simp))
    · exact Ideal.mul_mem_left _ _ (Ideal.subset_span (by simp))
  have hPge : Ideal.span {C ϖ, (X : Polynomial A)} ≤ P := by
    rw [Ideal.span_le]
    intro g hg
    rcases hg with rfl | rfl
    · exact hCP
    · exact hXP
  have hPeq : P = Ideal.span {C ϖ, (X : Polynomial A)} := le_antisymm hPle hPge

  let R := Localization.AtPrime P
  have hunits : ∀ y : P.primeCompl, IsUnit (φ y) := by
    intro y
    have hy : (y : Polynomial A) ∉ P := y.2
    by_contra hnu
    exact hy ((IsLocalRing.mem_maximalIdeal _).mpr hnu)
  let ψ : R →+* S := IsLocalization.lift (M := P.primeCompl) (g := φ) hunits
  have hψcomp : ψ.comp (algebraMap (Polynomial A) R) = φ := IsLocalization.lift_comp hunits
  letI algRS : Algebra R S := ψ.toAlgebra
  have hψalg : algebraMap R S = ψ := rfl
  haveI : IsScalarTower (Polynomial A) R S :=
    IsScalarTower.of_algebraMap_eq' (by rw [hψalg, hφalg, hψcomp])
  haveI : IsLocalHom (algebraMap R S) := by
    have hle : maximalIdeal R ≤ (maximalIdeal S).comap (algebraMap R S) := by
      rw [← Localization.AtPrime.map_eq_maximalIdeal, Ideal.map_le_iff_le_comap, Ideal.comap_comap,
        hψalg, hψcomp]
    exact ((IsLocalRing.local_hom_TFAE (algebraMap R S)).out 3 0).mp hle
  haveI : Algebra.EssFiniteType R S := Algebra.EssFiniteType.of_comp (Polynomial A) R S
  haveI : Algebra.FormallyUnramified R S := Algebra.FormallyUnramified.of_restrictScalars (Polynomial A) R S

  have hmapS : (maximalIdeal R).map (algebraMap R S) = maximalIdeal S :=
    Algebra.FormallyUnramified.map_maximalIdeal
  have hmS : maximalIdeal S = Ideal.span {φ (C ϖ), φ X} := by
    rw [← hmapS, ← Localization.AtPrime.map_eq_maximalIdeal, Ideal.map_map, hψalg, hψcomp, hPeq,
      Ideal.map_span, Set.image_pair]

  have hmT : maximalIdeal T = Ideal.span {π (φ X)} := by
    rw [← IsLocalRing.map_maximalIdeal_of_surjective π hπ, hmS, Ideal.map_span, Set.image_pair]
    have h0 : π (φ (C ϖ)) = 0 := by
      rw [← RingHom.mem_ker, hker]
      exact Ideal.mem_span_singleton_self _
    rw [h0, Ideal.span_insert_zero]

  have hnf : ¬ IsField T := by
    rw [IsLocalRing.isField_iff_maximalIdeal_eq, hmT, Ideal.span_singleton_eq_bot]
    exact ht0
  have hprinc : (maximalIdeal T).IsPrincipal := ⟨⟨π (φ X), by rw [hmT]⟩⟩
  have hdvr : IsDiscreteValuationRing T := ((IsDiscreteValuationRing.TFAE T hnf).out 0 4).mpr hprinc
  exact ⟨hdvr, hmT⟩

end S_IsLocalRing_isDiscreteValuationRing_of_surjective_of_ker_eq_span_of_formallyUnramified_polynomial
end P2MW

-- merged from Theorems/Thm_IsLocalRing_isDiscreteValuationRing_of_surjective_of_ker_eq_span_of_formallyUnramified_polynomial.lean
section
set_option autoImplicit false

theorem IsLocalRing.isDiscreteValuationRing_of_surjective_of_ker_eq_span_of_formallyUnramified_polynomial
    {A : Type} [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    (ϖ : A) (hϖ : IsLocalRing.maximalIdeal A = Ideal.span {ϖ})
    {S : Type} [CommRing S] [IsLocalRing S]
    (φ : Polynomial A →+* S) (hφu : φ.FormallyUnramified) (hφf : φ.EssFiniteType)
    (ht : φ Polynomial.X ∈ IsLocalRing.maximalIdeal S)
    {T : Type} [CommRing T] [IsDomain T]
    (π : S →+* T) (hπ : Function.Surjective π)
    (hker : RingHom.ker π = Ideal.span {φ (Polynomial.C ϖ)})
    (ht0 : π (φ Polynomial.X) ≠ 0) :
    ∃ _ : IsDiscreteValuationRing T, IsLocalRing.maximalIdeal T = Ideal.span {π (φ Polynomial.X)} := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_isDiscreteValuationRing_of_surjective_of_ker_eq_span_of_formallyUnramified_polynomial.solution

end
