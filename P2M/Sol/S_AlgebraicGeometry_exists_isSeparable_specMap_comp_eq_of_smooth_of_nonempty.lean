import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Unramified.LocalStructure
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Noetherian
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
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.LocallyStandardSmooth
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.RingTheory.ZariskisMainTheorem
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_isSeparable_specMap_comp_eq_of_smooth_of_nonempty

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace P2mSepPt

p2m_open "Algebra CategoryTheory.Algebra"

lemma exists_algHom_of_perfectField (K : Type u) [Field K] [PerfectField K]
    (S : Type u) [CommRing S] [Algebra K S] [Algebra.FiniteType K S]
    (p : Ideal S) (hp : p ≠ ⊤) :
    ∃ (K' : Type u) (_ : Field K') (_ : Algebra K K') (_ : FiniteDimensional K K')
      (_ : Algebra.IsSeparable K K') (_ : S →ₐ[K] K'), True := by
  obtain ⟨M, hM, -⟩ := Ideal.exists_le_maximal p hp
  letI : Field (S ⧸ M) := Ideal.Quotient.field M
  haveI : Algebra.FiniteType K (S ⧸ M) := inferInstance
  haveI : Module.Finite K (S ⧸ M) := finite_of_finite_type_of_isJacobsonRing K (S ⧸ M)
  haveI : Algebra.IsAlgebraic K (S ⧸ M) := Algebra.IsAlgebraic.of_finite K (S ⧸ M)
  haveI : Algebra.IsSeparable K (S ⧸ M) := Algebra.IsAlgebraic.isSeparable_of_perfectField
  exact ⟨S ⧸ M, inferInstance, inferInstance, inferInstance, inferInstance,
    Ideal.Quotient.mkₐ K M, trivial⟩

lemma exists_eval_ne_zero {K : Type u} [Field K] [Infinite K] {n : ℕ}
    {h : MvPolynomial (Fin n) K} (hh : h ≠ 0) :
    ∃ a : Fin n → K, MvPolynomial.eval a h ≠ 0 := by
  by_contra! H
  exact hh (MvPolynomial.funext fun a => by simpa using H a)

lemma exists_isMaximal_isSeparable_of_etale (K : Type u) [Field K] [Infinite K] (n : ℕ)
    (Sf : Type u) [CommRing Sf] [Algebra K Sf]
    [Algebra (MvPolynomial (Fin n) K) Sf] [IsScalarTower K (MvPolynomial (Fin n) K) Sf]
    [Algebra.Etale (MvPolynomial (Fin n) K) Sf] (Q₀ : Ideal Sf) [Q₀.IsPrime] :
    ∃ (M : Ideal Sf) (_ : M.IsMaximal),
      FiniteDimensional K (Sf ⧸ M) ∧ Algebra.IsSeparable K (Sf ⧸ M) := by
  classical

  haveI : Module.Flat (MvPolynomial (Fin n) K) Sf := inferInstance
  haveI : Algebra.HasGoingDown (MvPolynomial (Fin n) K) Sf := Algebra.HasGoingDown.of_flat
  have hopen : IsOpenMap (PrimeSpectrum.comap (algebraMap (MvPolynomial (Fin n) K) Sf)) :=
    PrimeSpectrum.isOpenMap_comap_of_hasGoingDown_of_finitePresentation

  have hU : IsOpen (Set.range (PrimeSpectrum.comap (algebraMap (MvPolynomial (Fin n) K) Sf))) :=
    hopen.isOpen_range
  let q₀ : PrimeSpectrum (MvPolynomial (Fin n) K) := PrimeSpectrum.comap (algebraMap (MvPolynomial (Fin n) K) Sf) ⟨Q₀, ‹_›⟩
  have hq₀ : q₀ ∈ Set.range (PrimeSpectrum.comap (algebraMap (MvPolynomial (Fin n) K) Sf)) := ⟨_, rfl⟩
  obtain ⟨_, ⟨h, rfl⟩, hq₀h, hhU⟩ :=
    PrimeSpectrum.isTopologicalBasis_basic_opens.exists_subset_of_mem_open hq₀ hU
  have hh0 : h ≠ 0 := by
    intro H
    rw [H] at hq₀h
    simp [PrimeSpectrum.basicOpen_zero] at hq₀h

  obtain ⟨a, ha⟩ := exists_eval_ne_zero hh0
  let ev : (MvPolynomial (Fin n) K) →ₐ[K] K := MvPolynomial.aeval a
  have hev : Function.Surjective ev := fun x =>
    ⟨MvPolynomial.C x, by simp [ev]⟩
  let m : Ideal (MvPolynomial (Fin n) K) := RingHom.ker ev
  haveI hm : m.IsMaximal := RingHom.ker_isMaximal_of_surjective ev hev
  have hhm : h ∉ m := by
    change ev h ≠ 0
    simpa [ev, MvPolynomial.aeval_eq_eval, MvPolynomial.coe_aeval_eq_eval] using ha
  have hmD : (⟨m, hm.isPrime⟩ : PrimeSpectrum (MvPolynomial (Fin n) K)) ∈ PrimeSpectrum.basicOpen h := hhm
  obtain ⟨Q, hQ⟩ := hhU hmD

  obtain ⟨M, hM, hQM⟩ := Ideal.exists_le_maximal Q.asIdeal Q.isPrime.ne_top
  have hmM : m ≤ M.comap (algebraMap (MvPolynomial (Fin n) K) Sf) := by
    have : Q.asIdeal.comap (algebraMap (MvPolynomial (Fin n) K) Sf) = m := by
      simpa [PrimeSpectrum.ext_iff] using hQ
    rw [← this]
    exact Ideal.comap_mono hQM
  letI : Field (Sf ⧸ M) := Ideal.Quotient.field M
  refine ⟨M, hM, ?_, ?_⟩
  ·
    haveI : Algebra.FiniteType K (MvPolynomial (Fin n) K) := inferInstance
    haveI : Algebra.FiniteType (MvPolynomial (Fin n) K) Sf := inferInstance
    haveI : Algebra.FiniteType K Sf := Algebra.FiniteType.trans (S := (MvPolynomial (Fin n) K)) inferInstance inferInstance
    haveI : Algebra.FiniteType K (Sf ⧸ M) := inferInstance
    exact finite_of_finite_type_of_isJacobsonRing K (Sf ⧸ M)
  ·
    let κ := (MvPolynomial (Fin n) K) ⧸ m
    letI : Field κ := Ideal.Quotient.field m
    letI : Algebra κ (Sf ⧸ M) := (Ideal.quotientMap M (algebraMap (MvPolynomial (Fin n) K) Sf) hmM).toAlgebra
    haveI : IsScalarTower (MvPolynomial (Fin n) K) κ (Sf ⧸ M) := IsScalarTower.of_algebraMap_eq fun x => by
      change Ideal.Quotient.mk M (algebraMap (MvPolynomial (Fin n) K) Sf x) =
        Ideal.quotientMap M (algebraMap (MvPolynomial (Fin n) K) Sf) hmM (Ideal.Quotient.mk m x)
      rw [Ideal.quotientMap_mk]
    haveI : IsScalarTower K κ (Sf ⧸ M) := IsScalarTower.of_algebraMap_eq fun x => by
      change algebraMap Sf (Sf ⧸ M) (algebraMap K Sf x) =
        Ideal.quotientMap M (algebraMap (MvPolynomial (Fin n) K) Sf) hmM (Ideal.Quotient.mk m (algebraMap K (MvPolynomial (Fin n) K) x))
      rw [Ideal.quotientMap_mk, IsScalarTower.algebraMap_apply K (MvPolynomial (Fin n) K) Sf]
      rfl
    haveI : Algebra.FormallyUnramified (MvPolynomial (Fin n) K) (Sf ⧸ M) :=
      Algebra.FormallyUnramified.comp (MvPolynomial (Fin n) K) Sf (Sf ⧸ M)
    haveI : Algebra.FormallyUnramified κ (Sf ⧸ M) :=
      Algebra.FormallyUnramified.of_restrictScalars (MvPolynomial (Fin n) K) κ (Sf ⧸ M)
    haveI : Algebra.FiniteType (MvPolynomial (Fin n) K) (Sf ⧸ M) := inferInstance
    haveI : Algebra.FiniteType κ (Sf ⧸ M) :=
      Algebra.FiniteType.of_restrictScalars_finiteType (MvPolynomial (Fin n) K) κ (Sf ⧸ M)
    haveI : Algebra.EssFiniteType κ (Sf ⧸ M) := inferInstance
    haveI : Algebra.IsSeparable κ (Sf ⧸ M) :=
      (Algebra.FormallyUnramified.iff_isSeparable κ (Sf ⧸ M)).mp inferInstance

    let e : κ ≃ₐ[K] K := Ideal.quotientKerAlgEquivOfSurjective hev
    haveI : Algebra.IsSeparable K κ :=
      Algebra.IsSeparable.of_algHom K K e.toAlgHom
    exact Algebra.IsSeparable.trans K κ (Sf ⧸ M)

lemma exists_algHom_of_smooth (K : Type u) [Field K]
    (S : Type u) [CommRing S] [Algebra K S] [Algebra.Smooth K S]
    (p : Ideal S) [p.IsPrime] :
    ∃ (K' : Type u) (_ : Field K') (_ : Algebra K K') (_ : FiniteDimensional K K')
      (_ : Algebra.IsSeparable K K') (_ : S →ₐ[K] K'), True := by
  classical
  cases finite_or_infinite K with
  | inl hfin =>
    haveI : PerfectField K := inferInstance
    exact exists_algHom_of_perfectField K S p (Ideal.IsPrime.ne_top ‹_›)
  | inr hinf =>
    obtain ⟨f, hfp, n, _inst, htower, hstd⟩ :=
      Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial (R := K) (S := S) (p := p)
    haveI := htower
    haveI := hstd

    haveI hp' : (Ideal.map (algebraMap S (Localization.Away f)) p).IsPrime :=
      IsLocalization.isPrime_of_isPrime_disjoint (.powers f) _ _ ‹_›
        ((Ideal.disjoint_powers_iff_notMem_of_isPrime _).mpr hfp)
    obtain ⟨M, hM, hfinM, hsepM⟩ := exists_isMaximal_isSeparable_of_etale K n
      (Localization.Away f) (Ideal.map (algebraMap S (Localization.Away f)) p)
    letI : Field (Localization.Away f ⧸ M) := Ideal.Quotient.field M
    exact ⟨Localization.Away f ⧸ M, inferInstance, inferInstance, hfinM, hsepM,
      (Ideal.Quotient.mkₐ K M).comp (IsScalarTower.toAlgHom K S (Localization.Away f)), trivial⟩

end P2mSepPt

theorem solution
    (K : Type u) [Field K] {V : Scheme.{u}} (g : V ⟶ Spec (CommRingCat.of K)) [Smooth g]
    [Nonempty V] :
    ∃ (K' : Type u) (_ : Field K') (_ : Algebra K K') (_ : FiniteDimensional K K')
      (_ : Algebra.IsSeparable K K') (P : Spec (CommRingCat.of K') ⟶ V),
      P ≫ g = Spec.map (CommRingCat.ofHom (algebraMap K K')) := by
  classical
  obtain ⟨v⟩ := ‹Nonempty V›
  obtain ⟨_, ⟨U, hU, rfl⟩, hvU, -⟩ :=
    V.isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ v) isOpen_univ
  obtain ⟨ψ, hψ⟩ := Spec.map_surjective (hU.fromSpec ≫ g)
  have hsm : Smooth (Spec.map ψ) := by rw [hψ]; infer_instance
  rw [HasRingHomProperty.Spec_iff (P := @Smooth)] at hsm
  algebraize [ψ.hom]

  obtain ⟨x, -⟩ : ∃ x : Spec Γ(V, U), hU.fromSpec.base x = v := by
    have : v ∈ Set.range hU.fromSpec.base := by rw [hU.range_fromSpec]; exact hvU
    exact this
  obtain ⟨K', _, _, _, _, χ, -⟩ :=
    P2mSepPt.exists_algHom_of_smooth K Γ(V, U) x.asIdeal
  refine ⟨K', inferInstance, inferInstance, inferInstance, inferInstance,
    Spec.map (CommRingCat.ofHom χ.toRingHom) ≫ hU.fromSpec, ?_⟩
  rw [Category.assoc, ← hψ, ← Spec.map_comp]
  congr 1
  ext1
  change χ.toRingHom.comp ψ.hom = algebraMap K K'
  exact χ.comp_algebraMap

end S_AlgebraicGeometry_exists_isSeparable_specMap_comp_eq_of_smooth_of_nonempty
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_isSeparable_specMap_comp_eq_of_smooth_of_nonempty.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.exists_isSeparable_specMap_comp_eq_of_smooth_of_nonempty
    (K : Type u) [Field K] {V : Scheme.{u}} (g : V ⟶ Spec (CommRingCat.of K)) [Smooth g] [Nonempty V] :
    ∃ (K' : Type u) (_ : Field K') (_ : Algebra K K') (_ : FiniteDimensional K K')
      (_ : Algebra.IsSeparable K K') (P : Spec (CommRingCat.of K') ⟶ V),
      P ≫ g = Spec.map (CommRingCat.ofHom (algebraMap K K')) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_isSeparable_specMap_comp_eq_of_smooth_of_nonempty.solution

end
