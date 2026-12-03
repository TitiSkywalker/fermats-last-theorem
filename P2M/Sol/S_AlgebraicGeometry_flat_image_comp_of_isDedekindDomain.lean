import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.Category.Ring.Epi
import Mathlib.Algebra.Category.Ring.Under.Limits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Integral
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.FaithfullyFlat
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_flat_image_comp_of_isDedekindDomain

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_flat_image_comp_of_isDedekindDomain.AlgebraicGeometry TopologicalSpace Opposite"

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Hom Scheme.Hom.appLE_comp_appLE QuasiCompact Scheme.Hom.toImage_imageι_assoc Spec Scheme Flat isAffineOpen_top Scheme.Hom.appLE_map Scheme.Hom.app_eq_appLE HasRingHomProperty.of_iSup_eq_top HasRingHomProperty Scheme.ΓSpecIso"
namespace FlatImage
p2m_open "AlgebraicGeometry"

theorem isTorsionFree_sections {R : Type u} [CommRing R] {X : Scheme.{u}} (g : X ⟶ Spec (CommRingCat.of R)) [Flat g]
    (W : X.Opens) :
    letI := ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ g.appLE ⊤ W le_top).hom.toAlgebra
    Module.IsTorsionFree R Γ(X, W) := by
  letI algW := ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ g.appLE ⊤ W le_top).hom.toAlgebra

  let ι := {V : X.affineOpens // V.1 ≤ W}
  let U : ι → X.Opens := fun V => V.1.1
  have hcover : W ≤ iSup U := by
    intro x hx
    obtain ⟨_, ⟨V, hV, rfl⟩, hxV, hVW⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open hx W.isOpen
    exact Opens.mem_iSup.mpr ⟨⟨⟨V, hV⟩, hVW⟩, hxV⟩

  letI algV : ∀ V : ι, Algebra R Γ(X, U V) := fun V =>
    ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ g.appLE ⊤ (U V) le_top).hom.toAlgebra
  haveI : ∀ V : ι, Module.Flat R Γ(X, U V) := fun V => by
    have h := g.flat_appLE (isAffineOpen_top _) V.1.2 (le_top : U V ≤ g ⁻¹ᵁ ⊤)
    have h' : ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ g.appLE ⊤ (U V) le_top).hom.Flat :=
      (RingHom.Flat.respectsIso.cancel_left_isIso (Scheme.ΓSpecIso (CommRingCat.of R)).inv (g.appLE ⊤ (U V) le_top)).mpr h
    exact h'

  let ρ : Γ(X, W) → ∀ V : ι, Γ(X, U V) := fun s V => X.presheaf.map (homOfLE V.2).op s
  have hρ : Function.Injective ρ := fun s t h =>
    X.sheaf.eq_of_locally_eq' U W (fun V => homOfLE V.2) hcover s t (fun V => congrFun h V)
  refine hρ.moduleIsTorsionFree ρ ?_
  intro r s
  funext V
  change X.presheaf.map (homOfLE V.2).op (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ g.appLE ⊤ W le_top) r * s) =
    ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ g.appLE ⊤ (U V) le_top) r * X.presheaf.map (homOfLE V.2).op s
  rw [map_mul, ← CommRingCat.comp_apply, Category.assoc, Scheme.Hom.appLE_map]

end AlgebraicGeometry.FlatImage

open AlgebraicGeometry.FlatImage in

theorem solution {R : Type u} [CommRing R] [IsDomain R] [IsDedekindDomain R]
    {X J : Scheme.{u}} (σ : X ⟶ J) [QuasiCompact σ] (f : J ⟶ Spec (CommRingCat.of R)) [Flat (σ ≫ f)] :
    Flat (σ.imageι ≫ f) := by
  let U : J.affineOpens → σ.image.affineOpens := fun V => ⟨σ.imageι ⁻¹ᵁ V.1, V.2.preimage σ.imageι⟩
  refine HasRingHomProperty.of_iSup_eq_top (P := @Flat) U ?_ ?_
  · rw [← top_le_iff]
    intro b _
    obtain ⟨_, ⟨V, hV, rfl⟩, hbV, -⟩ := J.isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ (σ.imageι b)) isOpen_univ
    exact Opens.mem_iSup.mpr ⟨⟨V, hV⟩, hbV⟩
  · intro V

    rw [← RingHom.Flat.respectsIso.cancel_left_isIso (Scheme.ΓSpecIso (CommRingCat.of R)).inv]
    let ψ := (Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ (σ.imageι ≫ f).appLE ⊤ (U V).1 le_top
    letI algB := ψ.hom.toAlgebra
    change Module.Flat R Γ(σ.image, (U V).1)

    have hflat : Flat (σ.toImage ≫ σ.imageι ≫ f) := by rw [Scheme.Hom.toImage_imageι_assoc]; infer_instance
    let W : X.Opens := σ.toImage ⁻¹ᵁ (U V).1
    letI algW := ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ (σ.toImage ≫ σ.imageι ≫ f).appLE ⊤ W le_top).hom.toAlgebra
    haveI : Module.IsTorsionFree R Γ(X, W) := isTorsionFree_sections (σ.toImage ≫ σ.imageι ≫ f) W
    have hinj : Function.Injective (σ.toImage.app (U V).1) := σ.toImage_app_injective V
    haveI : Module.IsTorsionFree R Γ(σ.image, (U V).1) := by
      refine hinj.moduleIsTorsionFree (σ.toImage.app (U V).1) ?_
      intro r s
      change σ.toImage.app (U V).1 (ψ r * s) =
        ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ (σ.toImage ≫ σ.imageι ≫ f).appLE ⊤ W le_top) r * σ.toImage.app (U V).1 s
      rw [map_mul, ← CommRingCat.comp_apply]
      have hc : ψ ≫ σ.toImage.app (U V).1 =
          (Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ (σ.toImage ≫ σ.imageι ≫ f).appLE ⊤ W le_top := by
        change ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ (σ.imageι ≫ f).appLE ⊤ (U V).1 le_top) ≫ σ.toImage.app (U V).1 = _
        rw [Category.assoc, Scheme.Hom.app_eq_appLE, Scheme.Hom.appLE_comp_appLE]
      rw [hc]
    infer_instance

end S_AlgebraicGeometry_flat_image_comp_of_isDedekindDomain
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_flat_image_comp_of_isDedekindDomain.lean
section
universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.flat_image_comp_of_isDedekindDomain
    {R : Type u} [CommRing R] [IsDomain R] [IsDedekindDomain R]
    {X J : Scheme.{u}} (σ : X ⟶ J) [QuasiCompact σ] (f : J ⟶ Spec (CommRingCat.of R)) [Flat (σ ≫ f)] :
    Flat (σ.imageι ≫ f) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_flat_image_comp_of_isDedekindDomain.solution

end
