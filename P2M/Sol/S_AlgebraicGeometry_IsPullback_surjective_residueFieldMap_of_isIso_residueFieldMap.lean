import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.PullbackCarrier
import Mathlib.AlgebraicTopology.ModelCategory.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.Basic
import Mathlib.CategoryTheory.Enriched.Limits.HasConicalTerminal
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Galois.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.HasIterationOfShape
import Mathlib.CategoryTheory.Pi.Monoidal
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.CategoryTheory.RegularCategory.Basic
import Mathlib.CategoryTheory.Sites.LocalSite
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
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
import Mathlib.Order.CompletePartialOrder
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Ring.LinearAlgebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.ResidueField
import Mathlib.AlgebraicTopology.ModelCategory.Instances
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.Subobject
import Mathlib.CategoryTheory.Abelian.Transfer
import Mathlib.CategoryTheory.Adjunction.AdjointFunctorTheorems
import Mathlib.CategoryTheory.Adjunction.Triple
import Mathlib.CategoryTheory.Enriched.Limits.HasConicalProducts
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Elements
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.Basic
import Mathlib.CategoryTheory.Presentable.CardinalFilteredPresentation
import Mathlib.CategoryTheory.SingleObj
import Mathlib.CategoryTheory.Sites.Coherent.Basic
import Mathlib.CategoryTheory.Sites.GlobalSections
import Mathlib.CategoryTheory.Sites.Point.Skyscraper
import Mathlib.CategoryTheory.Triangulated.TriangleShift
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Interval.Set.InitialSeg
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_IsPullback_surjective_residueFieldMap_of_isIso_residueFieldMap

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {P X T S : Scheme.{u}} {fst : P ⟶ X} {snd : P ⟶ T} {f : X ⟶ S} {g : T ⟶ S}
    (H : IsPullback fst snd f g) (t : ↥P) [IsIso (f.residueFieldMap (fst.base t))] :
    Function.Surjective (snd.residueFieldMap t).hom := by
  classical

  let e := H.isoPullback
  let t₀ : ↥(pullback f g) := e.hom.base t
  have hfst : (pullback.fst f g).base t₀ = fst.base t := by
    show (e.hom ≫ pullback.fst f g).base t = _
    rw [H.isoPullback_hom_fst]
  have hsnd : snd = e.hom ≫ pullback.snd f g := (H.isoPullback_hom_snd).symm
  haveI hiso : IsIso (f.residueFieldMap ((pullback.fst f g).base t₀)) := by rw [hfst]; infer_instance

  suffices key : Function.Surjective ((pullback.snd f g).residueFieldMap t₀).hom by
    rw [hsnd, Scheme.residueFieldMap_comp]
    show Function.Surjective ((e.hom.residueFieldMap t).hom.comp ((pullback.snd f g).residueFieldMap t₀).hom)
    haveI : IsIso (e.hom.residueFieldMap t) := inferInstance
    exact ((ConcreteCategory.bijective_of_isIso (e.hom.residueFieldMap t)).2).comp key

  let T₀ := Scheme.Pullback.Triplet.ofPoint t₀
  haveI : IsIso (f.residueFieldMap T₀.x) := hiso
  haveI : IsIso ((S.residueFieldCongr T₀.hx).inv ≫ f.residueFieldMap T₀.x) := inferInstance
  haveI hinr : IsIso T₀.tensorInr := by
    show IsIso (pushout.inr _ _)
    infer_instance

  let ρ : T.residueField T₀.y ⟶ (pullback f g).residueField t₀ := T₀.tensorInr ≫ Scheme.Pullback.ofPointTensor t₀
  have hρ : ρ = (pullback.snd f g).residueFieldMap t₀ := pushout.inr_desc _ _ _
  rw [← hρ]
  let u : Spec (T.residueField T₀.y) ⟶ pullback f g := Spec.map (inv T₀.tensorInr) ≫ T₀.SpecTensorTo
  have h1 : Spec.map ρ = Spec.map (Scheme.Pullback.ofPointTensor t₀) ≫ Spec.map T₀.tensorInr := Spec.map_comp _ _
  have h2 : Spec.map T₀.tensorInr ≫ Spec.map (inv T₀.tensorInr) = 𝟙 _ := by
    have h := congrArg Spec.map (IsIso.inv_hom_id T₀.tensorInr)
    have h' : Spec.map (inv T₀.tensorInr ≫ T₀.tensorInr) = Spec.map T₀.tensorInr ≫ Spec.map (inv T₀.tensorInr) :=
      Spec.map_comp _ _
    rw [← h', h]
    exact Spec.map_id _
  have hu : Spec.map ρ ≫ u = (pullback f g).fromSpecResidueField t₀ := by
    show Spec.map ρ ≫ (Spec.map (inv T₀.tensorInr) ≫ T₀.SpecTensorTo) = _
    rw [h1, Category.assoc, ← Category.assoc (Spec.map T₀.tensorInr), h2, Category.id_comp]
    exact Scheme.Pullback.ofPointTensor_SpecTensorTo t₀

  obtain ⟨⟨t', ψ⟩, hψ⟩ : ∃ q : Σ x : ↥(pullback f g), (pullback f g).residueField x ⟶ CommRingCat.of (T.residueField T₀.y),
      Spec.map q.2 ≫ (pullback f g).fromSpecResidueField q.1 = u :=
    ⟨Scheme.SpecToEquivOfField _ _ u, (Scheme.SpecToEquivOfField _ _).left_inv u⟩
  have heq : (Scheme.SpecToEquivOfField _ (pullback f g)).symm ⟨t', ψ ≫ ρ⟩ =
      (Scheme.SpecToEquivOfField _ (pullback f g)).symm ⟨t₀, 𝟙 _⟩ := by
    show Spec.map (ψ ≫ ρ) ≫ (pullback f g).fromSpecResidueField t' = Spec.map (𝟙 _) ≫ (pullback f g).fromSpecResidueField t₀
    rw [Spec.map_comp, Category.assoc, hψ, hu, Spec.map_id, Category.id_comp]
  have hinj := (Scheme.SpecToEquivOfField _ (pullback f g)).symm.injective heq
  rw [Scheme.SpecToEquivOfField_eq_iff] at hinj
  obtain ⟨e', he'⟩ := hinj
  dsimp only at he'

  have hfun : ∀ w, ρ.hom (ψ.hom w) = ((pullback f g).residueFieldCongr e').hom.hom w := fun w => by
    have hw := congrArg (fun χ => χ.hom w) he'
    simp at hw
    exact hw
  intro z
  refine ⟨ψ.hom (((pullback f g).residueFieldCongr e').inv.hom z), ?_⟩
  show ρ.hom (ψ.hom _) = z
  rw [hfun, ← RingHom.comp_apply, ← CommRingCat.hom_comp, Iso.inv_hom_id, CommRingCat.hom_id, RingHom.id_apply]

end S_AlgebraicGeometry_IsPullback_surjective_residueFieldMap_of_isIso_residueFieldMap
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_IsPullback_surjective_residueFieldMap_of_isIso_residueFieldMap.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.IsPullback.surjective_residueFieldMap_of_isIso_residueFieldMap
    {P X T S : Scheme.{u}} {fst : P ⟶ X} {snd : P ⟶ T} {f : X ⟶ S} {g : T ⟶ S}
    (H : IsPullback fst snd f g) (t : ↥P) [IsIso (f.residueFieldMap (fst.base t))] :
    Function.Surjective (snd.residueFieldMap t).hom := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_IsPullback_surjective_residueFieldMap_of_isIso_residueFieldMap.solution

end
