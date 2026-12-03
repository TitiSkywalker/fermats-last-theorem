import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.UpperLower.Relative
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isIntegral_of_isLocallyNoetherian_of_connectedSpace_of_forall_isDomain_stalk

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

namespace N3da397ad0

section Topology

variable {α : Type*} [TopologicalSpace α]

theorem isPreirreducible_union_of_isOpen_of_mem {s U : Set α}
    (hs : IsPreirreducible s) (hU : IsPreirreducible U) (hUopen : IsOpen U)
    {y : α} (hys : y ∈ s) (hyU : y ∈ U) : IsPreirreducible (s ∪ U) := by
  have key : ∀ w : Set α, IsOpen w → ((s ∪ U) ∩ w).Nonempty → (U ∩ w).Nonempty := by
    rintro w hw ⟨z, hz, hzw⟩
    rcases hz with hzs | hzU
    · obtain ⟨t, hts, htw, htU⟩ := hs w U hw hUopen ⟨z, hzs, hzw⟩ ⟨y, hys, hyU⟩
      exact ⟨t, htU, htw⟩
    · exact ⟨z, hzU, hzw⟩
  rintro a b ha hb hane hbne
  obtain ⟨t, htU, htab⟩ := hU a b ha hb (key a ha hane) (key b hb hbne)
  exact ⟨t, Or.inr htU, htab⟩

theorem isOpen_irreducibleComponent_of_forall_isPreirreducible_nhd
    (hloc : ∀ y : α, ∃ U : Set α, IsOpen U ∧ y ∈ U ∧ IsPreirreducible U) (x : α) :
    IsOpen (irreducibleComponent x) := by
  rw [isOpen_iff_mem_nhds]
  intro y hy
  obtain ⟨U, hUopen, hyU, hUirr⟩ := hloc y
  have hunion : IsPreirreducible (irreducibleComponent x ∪ U) :=
    isPreirreducible_union_of_isOpen_of_mem isIrreducible_irreducibleComponent.2 hUirr hUopen
      hy hyU
  have hsubset : U ⊆ irreducibleComponent x := by
    have heq : irreducibleComponent x ∪ U = irreducibleComponent x :=
      eq_irreducibleComponent hunion Set.subset_union_left
    rw [← heq]
    exact Set.subset_union_right
  exact Filter.mem_of_superset (hUopen.mem_nhds hyU) hsubset

theorem connectedComponent_eq_irreducibleComponent_of_forall_isPreirreducible_nhd
    (hloc : ∀ y : α, ∃ U : Set α, IsOpen U ∧ y ∈ U ∧ IsPreirreducible U) (x : α) :
    connectedComponent x = irreducibleComponent x := by
  have hclopen : IsClopen (irreducibleComponent x) :=
    ⟨isClosed_irreducibleComponent,
      isOpen_irreducibleComponent_of_forall_isPreirreducible_nhd hloc x⟩
  apply Set.Subset.antisymm
  · exact isPreconnected_connectedComponent.subset_isClopen hclopen
      ⟨x, mem_connectedComponent, mem_irreducibleComponent⟩
  · exact isIrreducible_irreducibleComponent.2.isPreconnected.subset_connectedComponent
      mem_irreducibleComponent

theorem isPreirreducible_connectedComponent_of_forall_isPreirreducible_nhd
    (hloc : ∀ y : α, ∃ U : Set α, IsOpen U ∧ y ∈ U ∧ IsPreirreducible U) (x : α) :
    IsPreirreducible (connectedComponent x) := by
  rw [connectedComponent_eq_irreducibleComponent_of_forall_isPreirreducible_nhd hloc x]
  exact isIrreducible_irreducibleComponent.2

end Topology

section Ring

variable {R : Type u} [CommRing R]

theorem eq_of_mem_minimalPrimes_of_le_of_isDomain_localizationAtPrime
    {p : Ideal R} [hp : p.IsPrime] (hdom : IsDomain (Localization.AtPrime p))
    {q₁ q₂ : Ideal R} (h₁ : q₁ ∈ minimalPrimes R) (h₂ : q₂ ∈ minimalPrimes R)
    (hle₁ : q₁ ≤ p) (hle₂ : q₂ ≤ p) : q₁ = q₂ := by
  haveI := hdom
  have hq₀p : (Ideal.comap (algebraMap R (Localization.AtPrime p))
      (⊥ : Ideal (Localization.AtPrime p))).IsPrime :=
    Ideal.IsPrime.comap (algebraMap R (Localization.AtPrime p))
  have hker_le : ∀ q : Ideal R, q.IsPrime → q ≤ p →
      Ideal.comap (algebraMap R (Localization.AtPrime p))
        (⊥ : Ideal (Localization.AtPrime p)) ≤ q := by
    intro q hq hqp
    have hdisj : Disjoint ((p.primeCompl : Set R)) ((q : Set R)) :=
      Set.disjoint_left.mpr fun a ha haq => Ideal.mem_primeCompl_iff.mp ha (hqp haq)
    have hcm : Ideal.comap (algebraMap R (Localization.AtPrime p))
        (Ideal.map (algebraMap R (Localization.AtPrime p)) q) = q :=
      IsLocalization.comap_map_of_isPrime_disjoint p.primeCompl (Localization.AtPrime p)
        hq hdisj
    exact le_of_le_of_eq (Ideal.comap_mono bot_le) hcm
  have e₁ : q₁ = Ideal.comap (algebraMap R (Localization.AtPrime p))
      (⊥ : Ideal (Localization.AtPrime p)) :=
    le_antisymm (h₁.2 ⟨hq₀p, bot_le⟩ (hker_le q₁ h₁.1.1 hle₁)) (hker_le q₁ h₁.1.1 hle₁)
  have e₂ : q₂ = Ideal.comap (algebraMap R (Localization.AtPrime p))
      (⊥ : Ideal (Localization.AtPrime p)) :=
    le_antisymm (h₂.2 ⟨hq₀p, bot_le⟩ (hker_le q₂ h₂.1.1 hle₂)) (hker_le q₂ h₂.1.1 hle₂)
  rw [e₁, e₂]

theorem exists_mem_zeroLocus_minimalPrimes (x : PrimeSpectrum R) :
    ∃ q ∈ minimalPrimes R, x ∈ PrimeSpectrum.zeroLocus (q : Set R) := by
  obtain ⟨q, hq, hle⟩ :=
    Ideal.exists_minimalPrimes_le (I := (⊥ : Ideal R)) (J := x.asIdeal) bot_le
  exact ⟨q, hq, (PrimeSpectrum.mem_zeroLocus _ _).mpr (SetLike.coe_subset_coe.mpr hle)⟩

theorem compl_zeroLocus_eq_biUnion
    (huniq : ∀ q₁ q₂ : Ideal R, q₁ ∈ minimalPrimes R → q₂ ∈ minimalPrimes R →
      ∀ p : Ideal R, p.IsPrime → q₁ ≤ p → q₂ ≤ p → q₁ = q₂)
    {q₀ : Ideal R} (hq₀ : q₀ ∈ minimalPrimes R) :
    (PrimeSpectrum.zeroLocus (q₀ : Set R))ᶜ
      = ⋃ q ∈ minimalPrimes R \ {q₀}, PrimeSpectrum.zeroLocus ((q : Ideal R) : Set R) := by
  ext x
  simp only [Set.mem_compl_iff]
  constructor
  · intro hx
    obtain ⟨q, hq, hxq⟩ := exists_mem_zeroLocus_minimalPrimes x
    have hne : q ≠ q₀ := by
      rintro rfl
      exact hx hxq
    exact Set.mem_biUnion ⟨hq, hne⟩ hxq
  · intro hx hx₀
    obtain ⟨q, hq, hxq⟩ := Set.mem_iUnion₂.mp hx
    exact hq.2 (huniq q q₀ hq.1 hq₀ x.asIdeal x.isPrime
      (SetLike.coe_subset_coe.mp ((PrimeSpectrum.mem_zeroLocus _ _).mp hxq))
      (SetLike.coe_subset_coe.mp ((PrimeSpectrum.mem_zeroLocus _ _).mp hx₀)))

theorem isClopen_zeroLocus_of_mem_minimalPrimes [IsNoetherianRing R]
    (huniq : ∀ q₁ q₂ : Ideal R, q₁ ∈ minimalPrimes R → q₂ ∈ minimalPrimes R →
      ∀ p : Ideal R, p.IsPrime → q₁ ≤ p → q₂ ≤ p → q₁ = q₂)
    {q₀ : Ideal R} (hq₀ : q₀ ∈ minimalPrimes R) :
    IsClopen (PrimeSpectrum.zeroLocus (q₀ : Set R)) := by
  refine ⟨PrimeSpectrum.isClosed_zeroLocus _, ?_⟩
  rw [← isClosed_compl_iff, compl_zeroLocus_eq_biUnion huniq hq₀]
  exact Set.Finite.isClosed_biUnion
    (Set.Finite.subset (minimalPrimes.finite_of_isNoetherianRing R) Set.diff_subset)
    (fun q _ => PrimeSpectrum.isClosed_zeroLocus _)

theorem exists_isClopen_isPreirreducible_mem_of_forall_isDomain_localizationAtPrime
    [IsNoetherianRing R]
    (hstalk : ∀ (p : Ideal R) [p.IsPrime], IsDomain (Localization.AtPrime p))
    (x : PrimeSpectrum R) :
    ∃ s : Set (PrimeSpectrum R), IsClopen s ∧ x ∈ s ∧ IsPreirreducible s := by
  have huniq : ∀ q₁ q₂ : Ideal R, q₁ ∈ minimalPrimes R → q₂ ∈ minimalPrimes R →
      ∀ p : Ideal R, p.IsPrime → q₁ ≤ p → q₂ ≤ p → q₁ = q₂ := by
    intro q₁ q₂ h₁ h₂ p hp hle₁ hle₂
    haveI := hp
    exact eq_of_mem_minimalPrimes_of_le_of_isDomain_localizationAtPrime (hstalk p) h₁ h₂ hle₁ hle₂
  obtain ⟨q₀, hq₀, hxq₀⟩ := exists_mem_zeroLocus_minimalPrimes x
  refine ⟨PrimeSpectrum.zeroLocus (q₀ : Set R), isClopen_zeroLocus_of_mem_minimalPrimes huniq hq₀, hxq₀, ?_⟩
  have hq₀p : q₀.IsPrime := hq₀.1.1
  have hirr : IsIrreducible (PrimeSpectrum.zeroLocus (q₀ : Set R)) := by
    rw [PrimeSpectrum.isIrreducible_zeroLocus_iff]
    rwa [hq₀p.radical]
  exact hirr.2

end Ring

section SchemeTransport

theorem isDomain_localizationAtPrime_of_isLocalization {R : Type u} [CommRing R]
    (p : Ideal R) [p.IsPrime] (S : Type u) [CommRing S] [Algebra R S]
    [IsLocalization p.primeCompl S] [IsDomain S] :
    IsDomain (Localization.AtPrime p) :=
  MulEquiv.isDomain S
    (IsLocalization.algEquiv p.primeCompl (Localization.AtPrime p) S).toRingEquiv.toMulEquiv

theorem exists_primeIdealOf_eq {X : Scheme.{u}} {U : X.Opens}
    (hU : IsAffineOpen U) (p : PrimeSpectrum Γ(X, U)) :
    ∃ y : ↥U, hU.primeIdealOf y = p := by
  refine ⟨hU.isoSpec.inv p, ?_⟩
  show hU.isoSpec.hom (hU.isoSpec.inv p) = p
  rw [← Scheme.Hom.comp_apply, Iso.inv_hom_id]
  first
    | rfl
    | simp [Scheme.id_base]

theorem exists_isOpen_mem_isPreirreducible_of_forall_isDomain_stalk
    (X : Scheme.{u}) [IsLocallyNoetherian X]
    (hstalk : ∀ x : ↥X, IsDomain (X.presheaf.stalk x)) (x : ↥X) :
    ∃ s : Set ↥X, IsOpen s ∧ x ∈ s ∧ IsPreirreducible s := by
  obtain ⟨U, hU, hxU, -⟩ :=
    exists_isAffineOpen_mem_and_subset (U := (⊤ : X.Opens)) (x := x) trivial
  haveI hnoeth : IsNoetherianRing Γ(X, U) :=
    IsLocallyNoetherian.component_noetherian ⟨U, hU⟩
  have hloc : ∀ (p : Ideal Γ(X, U)) [p.IsPrime], IsDomain (Localization.AtPrime p) := by
    intro p hp
    obtain ⟨y, hy⟩ := exists_primeIdealOf_eq hU ⟨p, hp⟩
    haveI hL := hU.isLocalization_stalk y
    haveI hD := hstalk y.1
    have hdom : IsDomain (Localization.AtPrime (hU.primeIdealOf y).asIdeal) :=
      isDomain_localizationAtPrime_of_isLocalization
        (hU.primeIdealOf y).asIdeal (X.presheaf.stalk y.1)
    rw [hy] at hdom
    exact hdom
  obtain ⟨s, hsclopen, hsmem, hspre⟩ :=
    exists_isClopen_isPreirreducible_mem_of_forall_isDomain_localizationAtPrime
      hloc (hU.primeIdealOf ⟨x, hxU⟩)
  refine ⟨⇑hU.fromSpec '' s, ?_, ?_, ?_⟩
  · exact (Scheme.Hom.isOpenEmbedding hU.fromSpec).isOpenMap _ hsclopen.isOpen
  · exact ⟨hU.primeIdealOf ⟨x, hxU⟩, hsmem, hU.fromSpec_primeIdealOf ⟨x, hxU⟩⟩
  · exact hspre.image _ (Scheme.Hom.continuous hU.fromSpec).continuousOn

theorem isPreirreducible_connectedComponent_of_forall_isDomain_stalk
    (T : Scheme.{u}) [IsLocallyNoetherian T]
    (hstalk : ∀ x : ↥T, IsDomain (T.presheaf.stalk x)) (x : ↥T) :
    IsPreirreducible (connectedComponent x) :=
  isPreirreducible_connectedComponent_of_forall_isPreirreducible_nhd
    (exists_isOpen_mem_isPreirreducible_of_forall_isDomain_stalk T hstalk) x

end SchemeTransport

end N3da397ad0

theorem solution
    (X : Scheme.{u}) [IsLocallyNoetherian X] [ConnectedSpace X]
    (h : ∀ x : X, IsDomain (X.presheaf.stalk x)) : IsIntegral X := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have hpre : IsPreirreducible (Set.univ : Set X) := by
    rw [← PreconnectedSpace.connectedComponent_eq_univ x]
    exact N3da397ad0.isPreirreducible_connectedComponent_of_forall_isDomain_stalk X h x
  haveI : IrreducibleSpace X := { isPreirreducible_univ := hpre, toNonempty := ⟨x⟩ }
  haveI : ∀ y : X, _root_.IsReduced (X.presheaf.stalk y) := fun y => inferInstance
  haveI : IsReduced X := isReduced_of_isReduced_stalk X
  exact (isIntegral_iff_irreducibleSpace_and_isReduced X).mpr ⟨inferInstance, inferInstance⟩

end S_AlgebraicGeometry_isIntegral_of_isLocallyNoetherian_of_connectedSpace_of_forall_isDomain_stalk
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isIntegral_of_isLocallyNoetherian_of_connectedSpace_of_forall_isDomain_stalk.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.isIntegral_of_isLocallyNoetherian_of_connectedSpace_of_forall_isDomain_stalk
    (X : Scheme.{u}) [IsLocallyNoetherian X] [ConnectedSpace X]
    (h : ∀ x : X, IsDomain (X.presheaf.stalk x)) : IsIntegral X := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isIntegral_of_isLocallyNoetherian_of_connectedSpace_of_forall_isDomain_stalk.solution

end
