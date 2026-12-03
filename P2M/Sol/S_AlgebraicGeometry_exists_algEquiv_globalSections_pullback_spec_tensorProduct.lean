import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Pullbacks
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Bicategory.Span.Basic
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
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib.AlgebraicGeometry.Gluing
import Mathlib.AlgebraicGeometry.Modules.Presheaf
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
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.Monoidal.Cartesian.Over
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
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_algEquiv_globalSections_pullback_spec_tensorProduct
set_option Elab.async false
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct

theorem solution
    {R : Type u} [CommRing R] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [IsAffine X]
    (S : Type u) [CommRing S] [Algebra R S] :
    letI : Algebra R Γ(X, ⊤) := ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop).hom.toAlgebra
    letI : Algebra S Γ(pullback f (Spec.map (CommRingCat.ofHom (algebraMap R S))), ⊤) :=
      ((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫
        (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap R S)))).appTop).hom.toAlgebra
    ∃ e : S ⊗[R] Γ(X, ⊤) ≃ₐ[S] Γ(pullback f (Spec.map (CommRingCat.ofHom (algebraMap R S))), ⊤),
      ∀ a : Γ(X, ⊤), e (1 ⊗ₜ a) =
        (pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R S)))).appTop a := by
  classical
  set g := Spec.map (CommRingCat.ofHom (algebraMap R S)) with hg
  letI algA : Algebra R Γ(X, ⊤) := ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop).hom.toAlgebra
  letI algP : Algebra S Γ(pullback f g, ⊤) :=
    ((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫ (pullback.snd f g).appTop).hom.toAlgebra

  set φ : CommRingCat.of R ⟶ Γ(X, ⊤) := (Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop with hφ
  have hφ' : CommRingCat.ofHom (algebraMap R Γ(X, ⊤)) = φ := by
    rw [hφ]; rfl
  set f₀ : Spec Γ(X, ⊤) ⟶ Spec (CommRingCat.of R) := Spec.map (CommRingCat.ofHom (algebraMap R Γ(X, ⊤))) with hf₀
  have hf : f = X.isoSpec.hom ≫ f₀ := by
    have h1 := Scheme.isoSpec_hom_naturality f

    have h2 : (Spec (CommRingCat.of R)).isoSpec.hom = Spec.map (Scheme.ΓSpecIso (CommRingCat.of R)).hom := by
      rw [Scheme.isoSpec_hom, SpecMap_ΓSpecIso_hom]
    rw [h2] at h1
    rw [hf₀, hφ', hφ, Spec.map_comp, ← Category.assoc, h1, Category.assoc, ← Spec.map_comp, Iso.inv_hom_id,
      Spec.map_id, Category.comp_id]

  let ε : pullback f g ≅ Spec (CommRingCat.of (Γ(X, ⊤) ⊗[R] S)) :=
    (asIso (pullback.map f g f₀ g X.isoSpec.hom (𝟙 _) (𝟙 _)
      (by rw [Category.comp_id, hf]) (by rw [Category.comp_id, Category.id_comp]))) ≪≫
      pullbackSpecIso R Γ(X, ⊤) S
  have hε_fst : ε.hom ≫ Spec.map (CommRingCat.ofHom Algebra.TensorProduct.includeLeftRingHom) =
      pullback.fst f g ≫ X.isoSpec.hom := by
    simp only [ε, Iso.trans_hom, asIso_hom, Category.assoc]
    rw [show (pullbackSpecIso R Γ(X, ⊤) S).hom ≫
        Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom : Γ(X, ⊤) →+* Γ(X, ⊤) ⊗[R] S)) =
        pullback.fst f₀ g from pullbackSpecIso_hom_fst R Γ(X, ⊤) S, pullback.lift_fst]
  have hε_snd : ε.hom ≫ Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight.toRingHom :
      S →+* Γ(X, ⊤) ⊗[R] S)) = pullback.snd f g := by
    have h0 := pullbackSpecIso_hom_snd R Γ(X, ⊤) S
    simp only [ε, Iso.trans_hom, asIso_hom, Category.assoc]
    rw [show (pullbackSpecIso R Γ(X, ⊤) S).hom ≫
        Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight.toRingHom : S →+* Γ(X, ⊤) ⊗[R] S)) =
        pullback.snd f₀ g from h0, pullback.lift_snd, Category.comp_id]

  let Ψ : CommRingCat.of (Γ(X, ⊤) ⊗[R] S) ≅ Γ(pullback f g, ⊤) :=
    (Scheme.ΓSpecIso (CommRingCat.of (Γ(X, ⊤) ⊗[R] S))).symm ≪≫ Scheme.Γ.mapIso ε.op
  have hΨ : Ψ.hom = (Scheme.ΓSpecIso (CommRingCat.of (Γ(X, ⊤) ⊗[R] S))).inv ≫ ε.hom.appTop := rfl

  have hΨ_left : CommRingCat.ofHom Algebra.TensorProduct.includeLeftRingHom ≫ Ψ.hom = (pullback.fst f g).appTop := by
    have h := congrArg Scheme.Hom.appTop hε_fst
    rw [Scheme.Hom.comp_appTop, Scheme.Hom.comp_appTop, Scheme.isoSpec_hom, Scheme.toSpecΓ_appTop] at h

    have hn := Scheme.ΓSpecIso_inv_naturality (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom :
      Γ(X, ⊤) →+* Γ(X, ⊤) ⊗[R] S))

    rw [hΨ, ← Category.assoc, hn, Category.assoc, h, ← Category.assoc]
    show ((Scheme.ΓSpecIso Γ(X, ⊤)).inv ≫ (Scheme.ΓSpecIso Γ(X, ⊤)).hom) ≫ _ = _
    rw [Iso.inv_hom_id, Category.id_comp]
  have hΨ_right : CommRingCat.ofHom (Algebra.TensorProduct.includeRight.toRingHom : S →+* Γ(X, ⊤) ⊗[R] S) ≫ Ψ.hom =
      (Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫ (pullback.snd f g).appTop := by
    have h := congrArg Scheme.Hom.appTop hε_snd
    rw [Scheme.Hom.comp_appTop] at h
    have hn := Scheme.ΓSpecIso_inv_naturality (CommRingCat.ofHom (Algebra.TensorProduct.includeRight.toRingHom :
      S →+* Γ(X, ⊤) ⊗[R] S))
    rw [hΨ, ← Category.assoc, hn, Category.assoc, h]

  let ΨE : (Γ(X, ⊤) ⊗[R] S) ≃+* Γ(pullback f g, ⊤) := Ψ.commRingCatIsoToRingEquiv
  have hΨE : ∀ z, ΨE z = Ψ.hom z := fun _ => rfl
  let E : (S ⊗[R] Γ(X, ⊤)) ≃+* Γ(pullback f g, ⊤) :=
    (Algebra.TensorProduct.comm R S Γ(X, ⊤)).toRingEquiv.trans ΨE
  have hE : ∀ (s : S) (a : Γ(X, ⊤)), E (s ⊗ₜ[R] a) = Ψ.hom (a ⊗ₜ[R] s) := fun _ _ => rfl
  have hleft : ∀ a : Γ(X, ⊤), Ψ.hom (a ⊗ₜ[R] (1 : S)) = (pullback.fst f g).appTop a := by
    intro a
    have := CommRingCat.hom_ext_iff.mp hΨ_left
    exact congrFun (congrArg DFunLike.coe this) a ▸ rfl
  have hright : ∀ s : S, Ψ.hom ((1 : Γ(X, ⊤)) ⊗ₜ[R] s) = algebraMap S Γ(pullback f g, ⊤) s := by
    intro s
    have := CommRingCat.hom_ext_iff.mp hΨ_right
    exact congrFun (congrArg DFunLike.coe this) s ▸ rfl
  refine ⟨AlgEquiv.ofRingEquiv (f := E) (fun s => ?_), fun a => ?_⟩
  · rw [Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply, hE, hright]
  · show E ((1 : S) ⊗ₜ[R] a) = _
    rw [hE, hleft]

end S_AlgebraicGeometry_exists_algEquiv_globalSections_pullback_spec_tensorProduct
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_algEquiv_globalSections_pullback_spec_tensorProduct.lean
section
set_option Elab.async false
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct

theorem AlgebraicGeometry.exists_algEquiv_globalSections_pullback_spec_tensorProduct
    {R : Type u} [CommRing R] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [IsAffine X]
    (S : Type u) [CommRing S] [Algebra R S] :
    letI : Algebra R Γ(X, ⊤) := ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop).hom.toAlgebra
    letI : Algebra S Γ(pullback f (Spec.map (CommRingCat.ofHom (algebraMap R S))), ⊤) :=
      ((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫
        (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap R S)))).appTop).hom.toAlgebra
    ∃ e : S ⊗[R] Γ(X, ⊤) ≃ₐ[S] Γ(pullback f (Spec.map (CommRingCat.ofHom (algebraMap R S))), ⊤),
      ∀ a : Γ(X, ⊤), e (1 ⊗ₜ a) =
        (pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap R S)))).appTop a := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_algEquiv_globalSections_pullback_spec_tensorProduct.solution

end
