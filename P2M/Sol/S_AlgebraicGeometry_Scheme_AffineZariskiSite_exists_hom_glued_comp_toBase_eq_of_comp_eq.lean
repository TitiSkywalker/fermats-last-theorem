import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Homology.DerivedCategory.DerivabilityStructureInjectives
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicTopology.Quasicategory.StrictBicategory
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Bicategory.End
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Functor.Functorial
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Lean.Meta.Inductive
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.Homology.DerivedCategory.Plus
import Mathlib.Algebra.Homology.FullSubcategory
import Mathlib.Algebra.Homology.ModelCategory.Injective
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.RelativeGluing
import Mathlib.AlgebraicTopology.ModelCategory.DerivabilityStructureFibrant
import Mathlib.AlgebraicTopology.Quasicategory.Basic
import Mathlib.AlgebraicTopology.SimplicialCategory.SimplicialObject
import Mathlib.AlgebraicTopology.SimplicialSet.HoFunctorMonoidal
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.GuitartExact.Quotient
import Mathlib.CategoryTheory.Localization.DerivabilityStructure.Derives
import Mathlib.CategoryTheory.Localization.DerivabilityStructure.OfLocalizedEquivalences
import Mathlib.CategoryTheory.Preadditive.Injective.InjectiveObject
import Mathlib.CategoryTheory.Sites.DenseSubsite.InducedTopology
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_AffineZariskiSite_exists_hom_glued_comp_toBase_eq_of_comp_eq

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits Opposite AlgebraicGeometry"

noncomputable section

namespace FormalGAGAFiniteRelSpecMapAux

p2m_open "AlgebraicGeometry.Scheme AlgebraicGeometry.Scheme.AffineZariskiSite"

variable {Y : Scheme.{u}} {F₁ F₂ : Y.AffineZariskiSiteᵒᵖ ⥤ CommRingCat.{u}}
  {α₁ : (toOpensFunctor Y).op ⋙ Y.presheaf ⟶ F₁}
  {α₂ : (toOpensFunctor Y).op ⋙ Y.presheaf ⟶ F₂}
  (H₁ : α₁.Coequifibered) (H₂ : α₂.Coequifibered) (β : F₂ ⟶ F₁)

scoped instance : ((relativeGluingData H₁).functor ⋙ Scheme.forget).IsLocallyDirected :=
  Cover.RelativeGluingData.instIsLocallyDirectedI₀CompFunctorForgetOfIsThin ..

lemma cover_f (U : Y.AffineZariskiSite) :
    (relativeGluingData H₁).cover.f U = colimit.ι (relativeGluingData H₁).functor U := by
  simp

def specMap : (relativeGluingData H₁).functor ⟶ (relativeGluingData H₂).functor :=
  Functor.whiskerRight β.rightOp Scheme.Spec

private def _root_.FormalGAGAFiniteRelSpecMapAux.map : (relativeGluingData H₁).glued ⟶ (relativeGluingData H₂).glued :=
  colimMap (specMap H₁ H₂ β)

p2m_export "FormalGAGAFiniteRelSpecMapAux" "map"
@[reassoc]
lemma ι_map (U : Y.AffineZariskiSite) :
    (relativeGluingData H₁).cover.f U ≫ map H₁ H₂ β =
      Spec.map (β.app (op U)) ≫ (relativeGluingData H₂).cover.f U := by
  rw [cover_f, cover_f, map]
  erw [ι_colimMap]
  rfl

lemma ι_toBase (H : α₁.Coequifibered) (U : Y.AffineZariskiSite) :
    (relativeGluingData H).cover.f U ≫ (relativeGluingData H).toBase =
      Spec.map (α₁.app (op U)) ≫ U.2.fromSpec :=
  colimit.ι_desc _ _

lemma map_unique (φ' : (relativeGluingData H₁).glued ⟶ (relativeGluingData H₂).glued)
    (hφ' : ∀ U : Y.AffineZariskiSite, (relativeGluingData H₁).cover.f U ≫ φ' =
      Spec.map (β.app (op U)) ≫ (relativeGluingData H₂).cover.f U) :
    φ' = map H₁ H₂ β :=
  (relativeGluingData H₁).cover.hom_ext _ _ fun U ↦ (hφ' U).trans (ι_map H₁ H₂ β U).symm

scoped instance isIso_specMap [IsIso β] : IsIso (specMap H₁ H₂ β) := by
  have : ∀ U, IsIso ((specMap H₁ H₂ β).app U) := fun U ↦ by
    dsimp [specMap]
    exact inferInstanceAs (IsIso (Scheme.Spec.map (β.app (op U)).op))
  exact NatIso.isIso_of_isIso_app _

lemma isIso_map (h : IsIso β) : IsIso (map H₁ H₂ β) := by
  dsimp [map]
  infer_instance

variable (hβ : α₂ ≫ β = α₁)
include hβ

lemma map_toBase : map H₁ H₂ β ≫ (relativeGluingData H₂).toBase = (relativeGluingData H₁).toBase := by
  refine (relativeGluingData H₁).cover.hom_ext _ _ fun U ↦ ?_
  have h1 := ι_map H₁ H₂ β U
  have h2 := ι_toBase H₂ U
  have h3 := ι_toBase H₁ U
  rw [← Category.assoc, h1]
  change Spec.map (β.app (op U)) ≫ (relativeGluingData H₂).cover.f U ≫
    (relativeGluingData H₂).toBase = _
  erw [h2]
  rw [h3, ← Spec.map_comp_assoc, ← NatTrans.comp_app, hβ]

end FormalGAGAFiniteRelSpecMapAux
p2m_reactivate "P2MW.S_AlgebraicGeometry_Scheme_AffineZariskiSite_exists_hom_glued_comp_toBase_eq_of_comp_eq.FormalGAGAFiniteRelSpecMapAux"

end
p2m_reactivate "P2MW.S_AlgebraicGeometry_Scheme_AffineZariskiSite_exists_hom_glued_comp_toBase_eq_of_comp_eq.FormalGAGAFiniteRelSpecMapAux"

open FormalGAGAFiniteRelSpecMapAux in
theorem solution
    {Y : Scheme.{u}} {F₁ F₂ : Y.AffineZariskiSiteᵒᵖ ⥤ CommRingCat.{u}}
    {α₁ : (Scheme.AffineZariskiSite.toOpensFunctor Y).op ⋙ Y.presheaf ⟶ F₁}
    {α₂ : (Scheme.AffineZariskiSite.toOpensFunctor Y).op ⋙ Y.presheaf ⟶ F₂}
    (H₁ : α₁.Coequifibered) (H₂ : α₂.Coequifibered) (β : F₂ ⟶ F₁) (hβ : α₂ ≫ β = α₁) :
    ∃ φ : (Scheme.AffineZariskiSite.relativeGluingData H₁).glued ⟶
        (Scheme.AffineZariskiSite.relativeGluingData H₂).glued,
      φ ≫ (Scheme.AffineZariskiSite.relativeGluingData H₂).toBase =
        (Scheme.AffineZariskiSite.relativeGluingData H₁).toBase ∧
      (∀ U : Y.AffineZariskiSite, (Scheme.AffineZariskiSite.relativeGluingData H₁).cover.f U ≫ φ =
        Spec.map (β.app (op U)) ≫
          (Scheme.AffineZariskiSite.relativeGluingData H₂).cover.f U) ∧
      (∀ φ' : (Scheme.AffineZariskiSite.relativeGluingData H₁).glued ⟶
          (Scheme.AffineZariskiSite.relativeGluingData H₂).glued,
        (∀ U : Y.AffineZariskiSite, (Scheme.AffineZariskiSite.relativeGluingData H₁).cover.f U ≫ φ' =
          Spec.map (β.app (op U)) ≫
            (Scheme.AffineZariskiSite.relativeGluingData H₂).cover.f U) → φ' = φ) ∧
      (IsIso β → IsIso φ) :=
  ⟨map H₁ H₂ β, map_toBase H₁ H₂ β hβ, ι_map H₁ H₂ β, map_unique H₁ H₂ β, isIso_map H₁ H₂ β⟩

end S_AlgebraicGeometry_Scheme_AffineZariskiSite_exists_hom_glued_comp_toBase_eq_of_comp_eq
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_AffineZariskiSite_exists_hom_glued_comp_toBase_eq_of_comp_eq.lean
section
set_option autoImplicit false

universe u

open CategoryTheory Opposite AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.AffineZariskiSite.exists_hom_glued_comp_toBase_eq_of_comp_eq
    {Y : Scheme.{u}} {F₁ F₂ : Y.AffineZariskiSiteᵒᵖ ⥤ CommRingCat.{u}}
    {α₁ : (Scheme.AffineZariskiSite.toOpensFunctor Y).op ⋙ Y.presheaf ⟶ F₁}
    {α₂ : (Scheme.AffineZariskiSite.toOpensFunctor Y).op ⋙ Y.presheaf ⟶ F₂}
    (H₁ : α₁.Coequifibered) (H₂ : α₂.Coequifibered) (β : F₂ ⟶ F₁) (hβ : α₂ ≫ β = α₁) :
    ∃ φ : (Scheme.AffineZariskiSite.relativeGluingData H₁).glued ⟶
        (Scheme.AffineZariskiSite.relativeGluingData H₂).glued,
      φ ≫ (Scheme.AffineZariskiSite.relativeGluingData H₂).toBase =
        (Scheme.AffineZariskiSite.relativeGluingData H₁).toBase ∧
      (∀ U : Y.AffineZariskiSite, (Scheme.AffineZariskiSite.relativeGluingData H₁).cover.f U ≫ φ =
        Spec.map (β.app (op U)) ≫ (Scheme.AffineZariskiSite.relativeGluingData H₂).cover.f U) ∧
      (∀ φ' : (Scheme.AffineZariskiSite.relativeGluingData H₁).glued ⟶
          (Scheme.AffineZariskiSite.relativeGluingData H₂).glued,
        (∀ U : Y.AffineZariskiSite, (Scheme.AffineZariskiSite.relativeGluingData H₁).cover.f U ≫ φ' =
          Spec.map (β.app (op U)) ≫ (Scheme.AffineZariskiSite.relativeGluingData H₂).cover.f U) →
        φ' = φ) ∧
      (IsIso β → IsIso φ) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_AffineZariskiSite_exists_hom_glued_comp_toBase_eq_of_comp_eq.solution

end
