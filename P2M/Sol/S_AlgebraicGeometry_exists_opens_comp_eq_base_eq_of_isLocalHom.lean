import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.SpreadingOut
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Noetherian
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
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.ChosenPullback
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Sites.Descent.DescentData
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_opens_comp_eq_base_eq_of_isLocalHom

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

universe u

theorem solution
    {X Y Y' : Scheme.{u}} (U : X.Opens) (α : (U : Scheme.{u}) ⟶ Y) (z : X) (hzU : z ∈ U)
    [X.IsGermInjectiveAt z]
    (β : Y' ⟶ Y) [LocallyOfFiniteType β]
    {O : Type u} [CommRing O] [IsLocalRing O]
    (ℓ₀ : Spec (CommRingCat.of O) ⟶ Y) (ℓ : Spec (CommRingCat.of O) ⟶ Y') (hℓ : ℓ ≫ β = ℓ₀)
    (φ : CommRingCat.of O ⟶ X.presheaf.stalk z) [IsLocalHom φ.hom]
    (hφ : Spec.map φ ≫ ℓ₀ = U.fromSpecStalkOfMem z hzU ≫ α) :
    ∃ (U' : X.Opens) (hU' : U' ≤ U) (hzU' : z ∈ U') (α' : (U' : Scheme.{u}) ⟶ Y'),
      α' ≫ β = X.homOfLE hU' ≫ α ∧ α'.base ⟨z, hzU'⟩ = ℓ.base (IsLocalRing.closedPoint O) := by

  haveI : (U : Scheme.{u}).IsGermInjectiveAt (⟨z, hzU⟩ : ↥U) := by
    have hzz : U.ι.base (⟨z, hzU⟩ : ↥U) = z := rfl
    exact (isGermInjectiveAt_iff_of_isOpenImmersion (f := U.ι) (x := (⟨z, hzU⟩ : ↥U))).mp (by rw [hzz]; infer_instance)

  let w : Spec ((U : Scheme.{u}).presheaf.stalk ⟨z, hzU⟩) ⟶ Y' := Spec.map (U.ι.stalkMap ⟨z, hzU⟩) ≫ Spec.map φ ≫ ℓ
  have hUfrom : Spec.map (U.ι.stalkMap ⟨z, hzU⟩) ≫ U.fromSpecStalkOfMem z hzU = (U : Scheme.{u}).fromSpecStalk ⟨z, hzU⟩ := by
    simp only [Scheme.Opens.fromSpecStalkOfMem, Spec.map_inv]
    exact IsIso.hom_inv_id_assoc _ _
  have hw : w ≫ β = (U : Scheme.{u}).fromSpecStalk ⟨z, hzU⟩ ≫ α := by
    simp only [w, Category.assoc, hℓ]
    erw [hφ, ← Category.assoc, hUfrom]
  obtain ⟨W, hzW, g, hg₁, hg₂⟩ := spread_out_of_isGermInjective' α β w hw
  have hzW' : z ∈ U.ι ''ᵁ W := (Scheme.Opens.mem_ι_image_iff (x := (⟨z, hzU⟩ : ↥U))).mpr hzW

  refine ⟨U.ι ''ᵁ W, Scheme.Opens.ι_image_le U W, hzW', (U.ι.isoImage W).inv ≫ g, ?_, ?_⟩
  · rw [Category.assoc, hg₂, ← Category.assoc]
    congr 1
    rw [← cancel_mono U.ι, Category.assoc, Scheme.Hom.isoImage_inv_ι, Scheme.homOfLE_ι]
  ·
    have hpt : ((U.ι.isoImage W).inv ≫ g).base ⟨z, hzW'⟩ = g.base ⟨⟨z, hzU⟩, hzW⟩ := by
      rw [Scheme.Hom.comp_apply]
      congr 1
      have h1 : ((U.ι.isoImage W).inv ≫ W.ι).base ⟨z, hzW'⟩ = ⟨z, hzU⟩ := by
        apply U.ι.isOpenEmbedding.injective
        rw [← Scheme.Hom.comp_apply, Category.assoc, Scheme.Hom.isoImage_inv_ι]
        rfl
      apply W.ι.isOpenEmbedding.injective
      rw [← Scheme.Hom.comp_apply, h1]
      rfl
    rw [hpt]

    have h2 : g.base ⟨⟨z, hzU⟩, hzW⟩ = w.base (IsLocalRing.closedPoint _) := by
      have := congrArg (fun k => k.base (IsLocalRing.closedPoint ((U : Scheme.{u}).presheaf.stalk ⟨z, hzU⟩))) hg₁
      simp only [Scheme.Hom.comp_apply] at this
      rw [this]
      congr 1
      have h4 : (W.fromSpecStalkOfMem ⟨z, hzU⟩ hzW ≫ W.ι).base (IsLocalRing.closedPoint _) = ⟨z, hzU⟩ := by
        rw [Scheme.Opens.fromSpecStalkOfMem_ι]; exact Scheme.fromSpecStalk_closedPoint
      apply W.ι.isOpenEmbedding.injective
      rw [← Scheme.Hom.comp_apply, h4]
      rfl
    rw [h2]
    simp only [w, Scheme.Hom.comp_apply]
    congr 1
    have e1 : (Spec.map (U.ι.stalkMap ⟨z, hzU⟩)).base
        (IsLocalRing.closedPoint ((U : Scheme.{u}).presheaf.stalk ⟨z, hzU⟩)) = IsLocalRing.closedPoint (X.presheaf.stalk z) :=
      IsLocalRing.comap_closedPoint (U.ι.stalkMap ⟨z, hzU⟩).hom
    have e2 : (Spec.map φ).base (IsLocalRing.closedPoint (X.presheaf.stalk z)) = IsLocalRing.closedPoint O :=
      @IsLocalRing.comap_closedPoint _ _ _ _ _ _ φ.hom ‹_›
    rw [e1]
    exact e2

end S_AlgebraicGeometry_exists_opens_comp_eq_base_eq_of_isLocalHom
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_opens_comp_eq_base_eq_of_isLocalHom.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

universe u

theorem AlgebraicGeometry.exists_opens_comp_eq_base_eq_of_isLocalHom
    {X Y Y' : Scheme.{u}} (U : X.Opens) (α : (U : Scheme.{u}) ⟶ Y) (z : X) (hzU : z ∈ U)
    [X.IsGermInjectiveAt z]
    (β : Y' ⟶ Y) [LocallyOfFiniteType β]
    {O : Type u} [CommRing O] [IsLocalRing O]
    (ℓ₀ : Spec (CommRingCat.of O) ⟶ Y) (ℓ : Spec (CommRingCat.of O) ⟶ Y') (hℓ : ℓ ≫ β = ℓ₀)
    (φ : CommRingCat.of O ⟶ X.presheaf.stalk z) [IsLocalHom φ.hom]
    (hφ : Spec.map φ ≫ ℓ₀ = U.fromSpecStalkOfMem z hzU ≫ α) :
    ∃ (U' : X.Opens) (hU' : U' ≤ U) (hzU' : z ∈ U') (α' : (U' : Scheme.{u}) ⟶ Y'),
      α' ≫ β = X.homOfLE hU' ≫ α ∧ α'.base ⟨z, hzU'⟩ = ℓ.base (IsLocalRing.closedPoint O) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_opens_comp_eq_base_eq_of_isLocalHom.solution

end
