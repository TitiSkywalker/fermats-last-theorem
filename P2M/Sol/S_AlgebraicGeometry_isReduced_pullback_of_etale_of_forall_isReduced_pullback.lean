import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Morphisms.QuasiFinite
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Unramified.LocalStructure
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
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Fiber
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.FormallyUnramified
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyInjective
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
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.MorphismProperty
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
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
import Mathlib.RingTheory.RingHom.QuasiFinite
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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

namespace P2MW.S_AlgebraicGeometry_isReduced_pullback_of_etale_of_forall_isReduced_pullback

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace TorsorSmoothAux

variable {κ : Type u} [Field κ] [IsAlgClosed κ]

theorem locallyQuasiFinite_of_etale {E : Scheme.{u}} (fE : E ⟶ Spec (CommRingCat.of κ)) [Etale fE] :
    LocallyQuasiFinite fE := by
  rw [HasRingHomProperty.iff_appLE (P := @LocallyQuasiFinite)]
  intro U V e
  have hEt : RingHom.Etale (fE.appLE U V e).hom := HasRingHomProperty.appLE (P := @Etale) fE inferInstance U V e
  algebraize [(fE.appLE U V e).hom]
  have : Algebra.Etale Γ(Spec (CommRingCat.of κ), U) Γ(E, V) := hEt
  change Algebra.QuasiFinite _ _
  infer_instance

theorem exists_openImmersion_specPoint {E : Scheme.{u}} (fE : E ⟶ Spec (CommRingCat.of κ)) [Etale fE] (e : E) :
    ∃ (y : Spec (CommRingCat.of κ) ⟶ E), IsOpenImmersion y ∧ y ≫ fE = 𝟙 _ ∧ e ∈ Set.range y.base := by
  classical
  haveI := locallyQuasiFinite_of_etale fE

  have hdisc : _root_.IsDiscrete (Set.univ : Set E) := by
    have h1 := fE.isDiscrete_preimage_singleton (IsLocalRing.closedPoint κ)
    have hS : fE.base ⁻¹' {IsLocalRing.closedPoint κ} = Set.univ :=
      Set.eq_univ_of_forall fun x => Subsingleton.elim _ _
    exact (congrArg _root_.IsDiscrete hS).mp h1
  haveI : DiscreteTopology E := isDiscrete_univ_iff.1 hdisc

  have hopen : IsOpen ({e} : Set E) := isOpen_discrete _
  obtain ⟨R, ι, hι, he, hsub⟩ := AlgebraicGeometry.Scheme.exists_affine_mem_range_and_range_subset
    (U := ⟨{e}, hopen⟩) (x := e) rfl
  haveI : IsOpenImmersion ι := hι
  have hrange : Set.range ι.base = {e} := Set.Subset.antisymm hsub (Set.singleton_subset_iff.2 he)

  have hsub1 : Subsingleton (Spec (CommRingCat.of R)) := by
    refine ⟨fun a b => ι.isOpenEmbedding.injective ?_⟩
    have ha : ι.base a ∈ ({e} : Set E) := hrange ▸ ⟨a, rfl⟩
    have hb : ι.base b ∈ ({e} : Set E) := hrange ▸ ⟨b, rfl⟩
    rw [Set.mem_singleton_iff] at ha hb
    rw [ha, hb]
  obtain ⟨a₀, ha₀⟩ := he
  haveI : IsLocalRing R := by
    refine IsLocalRing.of_unique_max_ideal ⟨(a₀ : PrimeSpectrum R).asIdeal, ?_, ?_⟩
    ·
      obtain ⟨M, hM, hle⟩ := Ideal.exists_le_maximal _ (a₀ : PrimeSpectrum R).isPrime.ne_top
      have : (⟨M, hM.isPrime⟩ : PrimeSpectrum R) = a₀ := Subsingleton.elim (α := Spec (CommRingCat.of R)) _ _
      rw [← this]; exact hM
    · intro I hI
      have : (⟨I, hI.isPrime⟩ : PrimeSpectrum R) = a₀ := Subsingleton.elim (α := Spec (CommRingCat.of R)) _ _
      exact congrArg PrimeSpectrum.asIdeal this

  set ρ : CommRingCat.of κ ⟶ CommRingCat.of R := Spec.preimage (ι ≫ fE) with hρdef
  have hρ : Spec.map ρ = ι ≫ fE := Spec.map_preimage _
  have hρet : RingHom.Etale ρ.hom := by
    have : Etale (Spec.map ρ) := by rw [hρ]; infer_instance
    exact HasRingHomProperty.Spec_iff.mp this
  algebraize [ρ.hom]
  have : Algebra.Etale κ R := hρet
  have hbij : Function.Bijective (algebraMap κ R) :=
    Algebra.FormallyUnramified.bijective_of_isAlgClosed_of_isLocalRing κ R
  let eρ : κ ≃+* R := RingEquiv.ofBijective (algebraMap κ R) hbij
  let σ : CommRingCat.of R ⟶ CommRingCat.of κ := CommRingCat.ofHom eρ.symm.toRingHom
  have hρσ : ρ ≫ σ = 𝟙 _ := by
    apply CommRingCat.hom_ext; apply RingHom.ext; intro a
    change eρ.symm (algebraMap κ R a) = a
    exact eρ.symm_apply_apply a
  haveI : IsIso σ := by
    refine ⟨⟨ρ, ?_, hρσ⟩⟩
    apply CommRingCat.hom_ext; apply RingHom.ext; intro b
    change algebraMap κ R (eρ.symm b) = b
    exact eρ.apply_symm_apply b
  refine ⟨Spec.map σ ≫ ι, inferInstance, ?_, ?_⟩
  · rw [Category.assoc, ← hρ, ← Spec.map_comp, hρσ, Spec.map_id]
  · refine ⟨(inv (Spec.map σ)).base a₀, ?_⟩
    change ((inv (Spec.map σ)) ≫ (Spec.map σ ≫ ι)).base a₀ = e
    rw [IsIso.inv_hom_id_assoc]
    exact ha₀

end TorsorSmoothAux

theorem solution
    {κ : Type u} [Field κ] [IsAlgClosed κ] {X Y E : Scheme.{u}}
    (f : X ⟶ Y) (g : E ⟶ Y) (fE : E ⟶ Spec (CommRingCat.of κ)) [Etale fE]
    (h : ∀ y : Spec (CommRingCat.of κ) ⟶ E, y ≫ fE = 𝟙 _ → IsReduced (pullback f (y ≫ g))) :
    IsReduced (pullback f g) := by
  classical
  choose y hyo hyf hye using TorsorSmoothAux.exists_openImmersion_specPoint fE

  let 𝒰 : E.OpenCover := Scheme.Cover.mkOfCovers E (fun _ => Spec (CommRingCat.of κ)) y
    (fun x => by obtain ⟨a, ha⟩ := hye x; exact ⟨x, a, ha⟩) (fun e => hyo e)
  haveI : ∀ i, IsReduced ((Scheme.Pullback.openCoverOfRight 𝒰 f g).X i) := fun i => h (y i) (hyf i)
  exact IsReduced.of_openCover (X := pullback f g) (Scheme.Pullback.openCoverOfRight 𝒰 f g)

end S_AlgebraicGeometry_isReduced_pullback_of_etale_of_forall_isReduced_pullback
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isReduced_pullback_of_etale_of_forall_isReduced_pullback.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.isReduced_pullback_of_etale_of_forall_isReduced_pullback
    {κ : Type u} [Field κ] [IsAlgClosed κ] {X Y E : Scheme.{u}}
    (f : X ⟶ Y) (g : E ⟶ Y) (fE : E ⟶ Spec (CommRingCat.of κ)) [Etale fE]
    (h : ∀ y : Spec (CommRingCat.of κ) ⟶ E, y ≫ fE = 𝟙 _ → IsReduced (pullback f (y ≫ g))) :
    IsReduced (pullback f g) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isReduced_pullback_of_etale_of_forall_isReduced_pullback.solution

end
