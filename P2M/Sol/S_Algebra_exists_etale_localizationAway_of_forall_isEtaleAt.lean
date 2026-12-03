import Mathlib.Algebra.Category.CommAlgCat.FiniteType
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Locus
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.RingHom.Surjective
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Basic
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.MorphismProperty.Comma
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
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
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_exists_etale_localizationAway_of_forall_isEtaleAt

set_option autoImplicit false

open Polynomial PrimeSpectrum

universe u

theorem solution
    {R S : Type u} [CommRing R] [IsDomain R] [CommRing S] [Algebra R S]
    [Module.Finite R S] [Algebra.FinitePresentation R S]
    (hgen : ∀ (q : Ideal S) [q.IsPrime], q.comap (algebraMap R S) = ⊥ → Algebra.IsEtaleAt R q)
    (T : Finset (Ideal R)) (hT : ∀ p ∈ T, p.IsPrime)
    (hTet : ∀ p ∈ T, ∀ (q : Ideal S) [q.IsPrime], q.comap (algebraMap R S) = p → Algebra.IsEtaleAt R q) :
    ∃ c : R, c ≠ 0 ∧ (∀ p ∈ T, c ∉ p) ∧
      letI := (Localization.awayMap (algebraMap R S) c).toAlgebra
      Algebra.Etale (Localization.Away c) (Localization.Away (algebraMap R S c)) := by
  classical

  set Z : Set (PrimeSpectrum S) := (Algebra.etaleLocus R S)ᶜ with hZ
  have hZc : IsClosed Z := Algebra.isOpen_etaleLocus.isClosed_compl
  set W : Set (PrimeSpectrum R) := comap (algebraMap R S) '' Z with hW
  have hWc : IsClosed W :=
    isClosedMap_comap_of_isIntegral (algebraMap R S) (fun x => Algebra.IsIntegral.isIntegral (R := R) x) Z hZc
  set I : Ideal R := vanishingIdeal W with hI
  have hWI : zeroLocus (I : Set R) = W := by
    rw [hI, zeroLocus_vanishingIdeal_eq_closure, hWc.closure_eq]

  have key : ∀ (p : Ideal R) [p.IsPrime],
      (∀ (q : Ideal S) [q.IsPrime], q.comap (algebraMap R S) = p → Algebra.IsEtaleAt R q) → ¬ I ≤ p := by
    intro p _ hp hIp
    have hmem : (⟨p, inferInstance⟩ : PrimeSpectrum R) ∈ zeroLocus (I : Set R) := hIp
    rw [hWI] at hmem
    obtain ⟨q, hqZ, hq⟩ := hmem
    apply hqZ
    have hq' : q.asIdeal.comap (algebraMap R S) = p := congrArg PrimeSpectrum.asIdeal hq
    exact hp q.asIdeal hq'

  have havoid : ¬ ((I : Set R) ⊆ ⋃ p ∈ (↑(insert (⊥ : Ideal R) T) : Set (Ideal R)), ((p : Ideal R) : Set R)) := by
    rw [Ideal.subset_union_prime (⊥ : Ideal R) (⊥ : Ideal R) (fun p hp _ _ => ?_)]
    · rintro ⟨p, hp, hIp⟩
      rcases Finset.mem_insert.1 hp with rfl | hpT
      · exact key ⊥ (fun q _ hq => hgen q hq) hIp
      · haveI := hT p hpT
        exact key p (fun q _ hq => hTet p hpT q hq) hIp
    · rcases Finset.mem_insert.1 hp with rfl | hpT
      · exact Ideal.isPrime_bot
      · exact hT p hpT
  rw [Set.not_subset] at havoid
  obtain ⟨c, hcI, hc⟩ := havoid
  simp only [Set.mem_iUnion, SetLike.mem_coe, not_exists, Finset.coe_insert, Set.mem_insert_iff] at hc
  have hc0 : c ≠ 0 := fun h0 => hc ⊥ (Or.inl rfl) (by rw [h0]; exact Ideal.zero_mem _)
  have hcT : ∀ p ∈ T, c ∉ p := fun p hp => hc p (Or.inr hp)
  refine ⟨c, hc0, hcT, ?_⟩

  have hsub : ↑(basicOpen (algebraMap R S c)) ⊆ Algebra.etaleLocus R S := by
    intro q hq
    by_contra hqZ
    have hW' : comap (algebraMap R S) q ∈ W := ⟨q, hqZ, rfl⟩
    rw [← hWI] at hW'
    exact hq (hW' hcI)
  haveI hEt : Algebra.Etale R (Localization.Away (algebraMap R S c)) :=
    Algebra.basicOpen_subset_etaleLocus_iff_etale.mp hsub

  letI := (Localization.awayMap (algebraMap R S) c).toAlgebra
  haveI : IsScalarTower R (Localization.Away c) (Localization.Away (algebraMap R S c)) :=
    IsScalarTower.of_algebraMap_eq' (by
      rw [RingHom.algebraMap_toAlgebra, Localization.awayMap, IsLocalization.Away.map, IsLocalization.map_comp,
        ← IsScalarTower.algebraMap_eq])
  haveI : IsLocalization ((Submonoid.powers c).map (algebraMap R S)) (Localization.Away (algebraMap R S c)) := by
    rw [Submonoid.map_powers]; exact Localization.isLocalization
  haveI : Algebra.FormallyEtale (Localization.Away c) (Localization.Away (algebraMap R S c)) :=
    Algebra.FormallyEtale.localization_base (Submonoid.powers c)
  haveI : Algebra.Etale R (Localization.Away c) := Algebra.Etale.of_isLocalizationAway c
  haveI : Algebra.FinitePresentation (Localization.Away c) (Localization.Away (algebraMap R S c)) :=
    Algebra.FinitePresentation.of_restrict_scalars_finitePresentation R _ _
  exact ⟨inferInstance, inferInstance⟩

end S_Algebra_exists_etale_localizationAway_of_forall_isEtaleAt
end P2MW

-- merged from Theorems/Thm_Algebra_exists_etale_localizationAway_of_forall_isEtaleAt.lean
section
set_option autoImplicit false

open Polynomial TensorProduct

universe u

theorem Algebra.exists_etale_localizationAway_of_forall_isEtaleAt
    {R S : Type u} [CommRing R] [IsDomain R] [CommRing S] [Algebra R S]
    [Module.Finite R S] [Algebra.FinitePresentation R S]
    (hgen : ∀ (q : Ideal S) [q.IsPrime], q.comap (algebraMap R S) = ⊥ → Algebra.IsEtaleAt R q)
    (T : Finset (Ideal R)) (hT : ∀ p ∈ T, p.IsPrime)
    (hTet : ∀ p ∈ T, ∀ (q : Ideal S) [q.IsPrime], q.comap (algebraMap R S) = p → Algebra.IsEtaleAt R q) :
    ∃ c : R, c ≠ 0 ∧ (∀ p ∈ T, c ∉ p) ∧
      letI := (Localization.awayMap (algebraMap R S) c).toAlgebra
      Algebra.Etale (Localization.Away c) (Localization.Away (algebraMap R S c)) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_etale_localizationAway_of_forall_isEtaleAt.solution

end
