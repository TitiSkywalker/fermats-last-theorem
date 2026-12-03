import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Algebra.Category.Ring.Under.Limits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Affine
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.RingHom.FaithfullyFlat
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Flat_of_forall_isClosed_flat_stalk

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry IsLocalRing

theorem solution
    {R : Type u} [CommRing R] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [CompactSpace ↥X]
    (h : ∀ x : ↥X, IsClosed ({x} : Set ↥X) →
      letI : Algebra R ↑(X.presheaf.stalk x) :=
        (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop ≫ X.presheaf.germ ⊤ x trivial).hom).toAlgebra
      Module.Flat R ↑(X.presheaf.stalk x)) :
    Flat f := by
  classical
  apply AlgebraicGeometry.Flat.of_stalkMap
  intro x'

  obtain ⟨x, hxmem, hxcl⟩ := (isClosed_closure (s := ({x'} : Set ↥X))).exists_closed_singleton
    ⟨x', subset_closure (Set.mem_singleton x')⟩
  have hsp : x' ⤳ x := specializes_iff_mem_closure.mpr hxmem

  letI algx : Algebra R ↑(X.presheaf.stalk x) :=
    (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop ≫ X.presheaf.germ ⊤ x trivial).hom).toAlgebra
  letI algx' : Algebra R ↑(X.presheaf.stalk x') :=
    (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop ≫ X.presheaf.germ ⊤ x' trivial).hom).toAlgebra
  have hflx : Module.Flat R ↑(X.presheaf.stalk x) := h x hxcl

  have hflx' : Module.Flat R ↑(X.presheaf.stalk x') := by
    obtain ⟨_, ⟨U, hU, rfl⟩, hxU, -⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ x) isOpen_univ
    have hx'U : x' ∈ U := hsp.mem_open U.2 hxU
    letI aU : Algebra ↑Γ(X, U) ↑(X.presheaf.stalk x) := X.presheaf.algebra_section_stalk ⟨x, hxU⟩
    letI aU' : Algebra ↑Γ(X, U) ↑(X.presheaf.stalk x') := X.presheaf.algebra_section_stalk ⟨x', hx'U⟩
    haveI hloc' : IsLocalization.AtPrime ↑(X.presheaf.stalk x') (hU.primeIdealOf ⟨x', hx'U⟩).asIdeal :=
      hU.isLocalization_stalk ⟨x', hx'U⟩
    haveI hloc : IsLocalization.AtPrime ↑(X.presheaf.stalk x) (hU.primeIdealOf ⟨x, hxU⟩).asIdeal :=
      hU.isLocalization_stalk ⟨x, hxU⟩
    letI asp : Algebra ↑(X.presheaf.stalk x) ↑(X.presheaf.stalk x') := (X.presheaf.stalkSpecializes hsp).hom.toAlgebra
    haveI : IsScalarTower ↑Γ(X, U) ↑(X.presheaf.stalk x) ↑(X.presheaf.stalk x') := by
      refine IsScalarTower.of_algebraMap_eq (fun s => ?_)
      show X.presheaf.germ U x' hx'U s = (X.presheaf.stalkSpecializes hsp).hom (X.presheaf.germ U x hxU s)
      exact (TopCat.Presheaf.germ_stalkSpecializes_apply X.presheaf hxU hsp s).symm
    have h1 : Module.Flat ↑Γ(X, U) ↑(X.presheaf.stalk x') :=
      IsLocalization.flat _ (hU.primeIdealOf ⟨x', hx'U⟩).asIdeal.primeCompl
    have h2 : Module.Flat ↑(X.presheaf.stalk x) ↑(X.presheaf.stalk x') :=
      (Module.flat_iff_of_isLocalization ↑(X.presheaf.stalk x) (hU.primeIdealOf ⟨x, hxU⟩).asIdeal.primeCompl
        ↑(X.presheaf.stalk x')).mpr h1
    haveI : IsScalarTower R ↑(X.presheaf.stalk x) ↑(X.presheaf.stalk x') := by
      refine IsScalarTower.of_algebraMap_eq (fun r => ?_)
      show (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop ≫ X.presheaf.germ ⊤ x' trivial).hom) r =
        (X.presheaf.stalkSpecializes hsp).hom
          ((((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop ≫ X.presheaf.germ ⊤ x trivial).hom) r)
      simp only [CommRingCat.hom_comp, RingHom.comp_apply]
      exact (TopCat.Presheaf.germ_stalkSpecializes_apply X.presheaf (U := ⊤) (show x ∈ (⊤ : X.Opens) from trivial) hsp _).symm
    exact Module.Flat.trans R ↑(X.presheaf.stalk x) ↑(X.presheaf.stalk x')

  letI aS : Algebra R ↑((Spec (CommRingCat.of R)).presheaf.stalk (f.base x')) :=
    (AlgebraicGeometry.StructureSheaf.toStalk R (f.base x')).hom.toAlgebra
  haveI : IsLocalization.AtPrime ↑((Spec (CommRingCat.of R)).presheaf.stalk (f.base x')) (f.base x').asIdeal :=
    AlgebraicGeometry.StructureSheaf.IsLocalization.to_stalk R (f.base x')
  letI asm : Algebra ↑((Spec (CommRingCat.of R)).presheaf.stalk (f.base x')) ↑(X.presheaf.stalk x') :=
    (f.stalkMap x').hom.toAlgebra
  haveI : IsScalarTower R ↑((Spec (CommRingCat.of R)).presheaf.stalk (f.base x')) ↑(X.presheaf.stalk x') := by
    refine IsScalarTower.of_algebraMap_eq (fun r => ?_)
    show (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop ≫ X.presheaf.germ ⊤ x' trivial).hom) r =
      (f.stalkMap x').hom ((AlgebraicGeometry.StructureSheaf.toStalk R (f.base x')).hom r)
    simp only [CommRingCat.hom_comp, RingHom.comp_apply, AlgebraicGeometry.StructureSheaf.toStalk,
      Scheme.ΓSpecIso_inv]
    exact (Scheme.Hom.germ_stalkMap_apply f ⊤ x' trivial _).symm
  have hst : Module.Flat ↑((Spec (CommRingCat.of R)).presheaf.stalk (f.base x')) ↑(X.presheaf.stalk x') :=
    (Module.flat_iff_of_isLocalization ↑((Spec (CommRingCat.of R)).presheaf.stalk (f.base x'))
      (f.base x').asIdeal.primeCompl ↑(X.presheaf.stalk x')).mpr hflx'
  exact hst

end S_AlgebraicGeometry_Flat_of_forall_isClosed_flat_stalk
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Flat_of_forall_isClosed_flat_stalk.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry IsLocalRing

theorem AlgebraicGeometry.Flat.of_forall_isClosed_flat_stalk
    {R : Type u} [CommRing R] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [CompactSpace ↥X]
    (h : ∀ x : ↥X, IsClosed ({x} : Set ↥X) →
      letI : Algebra R ↑(X.presheaf.stalk x) :=
        (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop ≫ X.presheaf.germ ⊤ x trivial).hom).toAlgebra
      Module.Flat R ↑(X.presheaf.stalk x)) :
    Flat f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Flat_of_forall_isClosed_flat_stalk.solution

end
