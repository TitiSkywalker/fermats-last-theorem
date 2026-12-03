import Mathlib.Algebra.Homology.HomotopyCategory.Plus
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Algebra.Homology.CochainComplexPlus
import Mathlib.Algebra.Homology.HomotopyCategory.Acyclic
import Mathlib.Algebra.Homology.Precylinder
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.EffectiveEpi
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Sites.SheafQuasiCompact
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
import Mathlib.CategoryTheory.Localization.OfQuotient
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Shift.SingleFunctorsLift
import Mathlib.CategoryTheory.Sites.EffectiveEpimorphic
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_exists_ofArrows_mem_fppfPrecoverage_of_mem_fppfTopology

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem solution
    {R : CommRingCat.{u}} (S : Sieve (Spec R)) (hS : S ∈ Scheme.fppfTopology (Spec R)) :
    ∃ (ι : Type u) (_ : Finite ι) (A : ι → CommRingCat.{u}) (φ : ∀ i, R ⟶ A i),
      Presieve.ofArrows (fun i => Spec (A i)) (fun i => Spec.map (φ i)) ∈ Scheme.fppfPrecoverage (Spec R) ∧
      ∀ i, S (Spec.map (φ i)) := by
  classical
  haveI : (@Flat ⊓ @LocallyOfFinitePresentation : MorphismProperty Scheme.{u}).ContainsIdentities :=
    ⟨fun X => ⟨inferInstance, inferInstance⟩⟩
  haveI : (@Flat ⊓ @LocallyOfFinitePresentation : MorphismProperty Scheme.{u}).RespectsIso :=
    MorphismProperty.RespectsIso.inf _ _
  haveI : Scheme.fppfPrecoverage.{u}.HasIsos := by
    dsimp only [Scheme.fppfPrecoverage]; infer_instance
  haveI : Scheme.fppfPrecoverage.{u}.HasPullbacks := by
    dsimp only [Scheme.fppfPrecoverage]; infer_instance

  obtain ⟨T, hT, hTS⟩ :=
    (Precoverage.mem_toGrothendieck_iff_of_isStableUnderComposition (J := Scheme.fppfPrecoverage)).mp hS
  obtain ⟨E, rfl⟩ := Precoverage.mem_iff_exists_zeroHypercover.mp hT
  have hE : Presieve.ofArrows E.X E.f ∈ Scheme.precoverage (@Flat ⊓ @LocallyOfFinitePresentation) (Spec R) :=
    E.mem₀
  rw [Scheme.ofArrows_mem_precoverage_iff] at hE
  obtain ⟨hsurj, hP⟩ := hE
  haveI hflat : ∀ k, Flat (E.f k) := fun k => (hP k).1
  haveI hlfp : ∀ k, LocallyOfFinitePresentation (E.f k) := fun k => (hP k).2

  have key : ∀ x : Spec R, ∃ (k : E.I₀) (U : (E.X k).affineOpens), x ∈ Set.range (U.1.ι ≫ E.f k).base := by
    intro x
    obtain ⟨k, y, rfl⟩ := hsurj x
    obtain ⟨_, ⟨U, hU, rfl⟩, hyU, -⟩ :=
      (E.X k).isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ y) isOpen_univ
    exact ⟨k, ⟨U, hU⟩, ⟨⟨y, hyU⟩, rfl⟩⟩
  choose k U hxU using key

  have hopen : ∀ x : Spec R, IsOpen (Set.range ((U x).1.ι ≫ E.f (k x)).base) := fun x =>
    ((E.f (k x)).isOpenMap.comp (U x).1.ι.isOpenMap).isOpen_range
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover
    (fun x : Spec R => Set.range ((U x).1.ι ≫ E.f (k x)).base) hopen
    (fun x _ => Set.mem_iUnion.mpr ⟨x, hxU x⟩)

  let W : {x // x ∈ t} → Scheme.{u} := fun z => ((U z.1).1 : Scheme.{u})
  haveI hWaff : ∀ z, IsAffine (W z) := fun z => (U z.1).2
  let g : ∀ z, W z ⟶ Spec R := fun z => (U z.1).1.ι ≫ E.f (k z.1)
  let A : {x // x ∈ t} → CommRingCat.{u} := fun z => Γ(W z, ⊤)
  let φ : ∀ z, R ⟶ A z := fun z => Spec.preimage ((W z).isoSpec.inv ≫ g z)
  have hφ : ∀ z, Spec.map (φ z) = (W z).isoSpec.inv ≫ g z := fun z => Spec.map_preimage _
  refine ⟨{x // x ∈ t}, inferInstance, A, φ, ?_, fun z => ?_⟩
  · change Presieve.ofArrows _ _ ∈ Scheme.precoverage (@Flat ⊓ @LocallyOfFinitePresentation) (Spec R)
    rw [Scheme.ofArrows_mem_precoverage_iff]
    refine ⟨fun x => ?_, fun z => ?_⟩
    · obtain ⟨x', hx't, hx⟩ : ∃ x' ∈ t, x ∈ Set.range ((U x').1.ι ≫ E.f (k x')).base := by
        simpa only [Set.mem_iUnion, exists_prop] using ht (Set.mem_univ x)
      obtain ⟨y, rfl⟩ := hx
      refine ⟨⟨x', hx't⟩, (W ⟨x', hx't⟩).isoSpec.hom.base y, ?_⟩
      rw [hφ]
      change ((W ⟨x', hx't⟩).isoSpec.hom ≫ (W ⟨x', hx't⟩).isoSpec.inv ≫ g ⟨x', hx't⟩).base y = _
      rw [Iso.hom_inv_id_assoc]
    · rw [hφ]
      exact ⟨inferInstance, inferInstance⟩
  · rw [hφ, ← Category.assoc]
    exact S.downward_closed (hTS _ _ (Presieve.ofArrows.mk (k z.1))) _

end S_AlgebraicGeometry_Scheme_exists_ofArrows_mem_fppfPrecoverage_of_mem_fppfTopology
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_exists_ofArrows_mem_fppfPrecoverage_of_mem_fppfTopology.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.exists_ofArrows_mem_fppfPrecoverage_of_mem_fppfTopology
    {R : CommRingCat.{u}} (S : Sieve (Spec R)) (hS : S ∈ Scheme.fppfTopology (Spec R)) :
    ∃ (ι : Type u) (_ : Finite ι) (A : ι → CommRingCat.{u}) (φ : ∀ i, R ⟶ A i),
      Presieve.ofArrows (fun i => Spec (A i)) (fun i => Spec.map (φ i)) ∈ Scheme.fppfPrecoverage (Spec R) ∧
      ∀ i, S (Spec.map (φ i)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_exists_ofArrows_mem_fppfPrecoverage_of_mem_fppfTopology.solution

end
