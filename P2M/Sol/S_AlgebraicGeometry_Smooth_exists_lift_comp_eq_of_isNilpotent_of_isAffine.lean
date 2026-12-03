import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.RingTheory.RingHom.LocallyStandardSmooth
import Mathlib.RingTheory.Smooth.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Smooth_exists_lift_comp_eq_of_isNilpotent_of_isAffine

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

namespace SmoothNilpLiftAffine

theorem ring_lift {R A : CommRingCat.{u}} (φ : R ⟶ A) (hφ : φ.hom.FormallySmooth)
    {C : Type u} [CommRing C] (J : Ideal C) (hJ : IsNilpotent J)
    (τ : R ⟶ CommRingCat.of C) (ξ₀ : A ⟶ CommRingCat.of (C ⧸ J))
    (h : φ ≫ ξ₀ = τ ≫ CommRingCat.ofHom (Ideal.Quotient.mk J)) :
    ∃ ψ : A ⟶ CommRingCat.of C, φ ≫ ψ = τ ∧ ψ ≫ CommRingCat.ofHom (Ideal.Quotient.mk J) = ξ₀ := by
  letI : Algebra R A := φ.hom.toAlgebra
  letI : Algebra R C := τ.hom.toAlgebra
  haveI : Algebra.FormallySmooth R A := hφ
  let g : C →ₐ[R] C ⧸ J := Ideal.Quotient.mkₐ R J
  have hg : Function.Surjective g := Ideal.Quotient.mkₐ_surjective R J
  have hg' : IsNilpotent (RingHom.ker (g : C →+* C ⧸ J)) := by
    rw [Ideal.Quotient.mkₐ_ker]; exact hJ
  let f₀ : A →ₐ[R] C ⧸ J :=
    { ξ₀.hom with
      commutes' := fun r => by
        change ξ₀.hom (φ.hom r) = Ideal.Quotient.mk J (τ.hom r)
        rw [← CommRingCat.comp_apply, h]
        rfl }
  let ψ := Algebra.FormallySmooth.liftOfSurjective f₀ g hg hg'
  refine ⟨CommRingCat.ofHom ψ.toRingHom, ?_, ?_⟩
  · ext r
    change ψ (φ.hom r) = τ.hom r
    exact ψ.commutes r
  · ext a
    change g (ψ a) = ξ₀.hom a
    exact Algebra.FormallySmooth.liftOfSurjective_apply f₀ g hg hg' a

theorem spec_lift {R A : CommRingCat.{u}} (φ : R ⟶ A) (hφ : φ.hom.FormallySmooth)
    {C : Type u} [CommRing C] (J : Ideal C) (hJ : IsNilpotent J)
    (t : Spec (CommRingCat.of C) ⟶ Spec R) (x₀ : Spec (CommRingCat.of (C ⧸ J)) ⟶ Spec A)
    (hx₀ : x₀ ≫ Spec.map φ = Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J)) ≫ t) :
    ∃ x : Spec (CommRingCat.of C) ⟶ Spec A,
      x ≫ Spec.map φ = t ∧ Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J)) ≫ x = x₀ := by
  let τ : R ⟶ CommRingCat.of C := Spec.preimage t
  have hτ : Spec.map τ = t := Spec.map_preimage t
  let ξ₀ : A ⟶ CommRingCat.of (C ⧸ J) := Spec.preimage x₀
  have hξ₀ : Spec.map ξ₀ = x₀ := Spec.map_preimage x₀
  have h : φ ≫ ξ₀ = τ ≫ CommRingCat.ofHom (Ideal.Quotient.mk J) := by
    rw [← Spec.map_inj, Spec.map_comp, Spec.map_comp, hξ₀, hτ]
    exact hx₀
  obtain ⟨ψ, h1, h2⟩ := ring_lift φ hφ J hJ τ ξ₀ h
  refine ⟨Spec.map ψ, ?_, ?_⟩
  · rw [← Spec.map_comp, h1, hτ]
  · rw [← Spec.map_comp, h2, hξ₀]

end SmoothNilpLiftAffine

theorem solution
    {X S : Scheme.{u}} [IsAffine X] [IsAffine S] (f : X ⟶ S) [Smooth f]
    {C : Type u} [CommRing C] (J : Ideal C) (hJ : IsNilpotent J)
    (t : Spec (CommRingCat.of C) ⟶ S) (x₀ : Spec (CommRingCat.of (C ⧸ J)) ⟶ X)
    (hx₀ : x₀ ≫ f = Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J)) ≫ t) :
    ∃ x : Spec (CommRingCat.of C) ⟶ X, x ≫ f = t ∧ Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J)) ≫ x = x₀ := by

  have hs : Smooth f := inferInstance
  rw [HasRingHomProperty.iff_of_isAffine (P := @Smooth)] at hs
  have hφ : (f.appTop).hom.FormallySmooth := hs.formallySmooth
  have hx₀' : (x₀ ≫ X.isoSpec.hom) ≫ Spec.map f.appTop =
      Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J)) ≫ (t ≫ S.isoSpec.hom) := by
    rw [Category.assoc, Scheme.isoSpec_hom_naturality, ← Category.assoc, hx₀, Category.assoc]
  obtain ⟨y, hy1, hy2⟩ :=
    SmoothNilpLiftAffine.spec_lift f.appTop hφ J hJ (t ≫ S.isoSpec.hom) (x₀ ≫ X.isoSpec.hom) hx₀'
  refine ⟨y ≫ X.isoSpec.inv, ?_, ?_⟩
  · rw [Category.assoc, ← Scheme.isoSpec_inv_naturality, ← Category.assoc, hy1, Category.assoc,
      Iso.hom_inv_id, Category.comp_id]
  · rw [← Category.assoc, hy2, Category.assoc, Iso.hom_inv_id, Category.comp_id]

end S_AlgebraicGeometry_Smooth_exists_lift_comp_eq_of_isNilpotent_of_isAffine
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Smooth_exists_lift_comp_eq_of_isNilpotent_of_isAffine.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.Smooth.exists_lift_comp_eq_of_isNilpotent_of_isAffine
    {X S : Scheme.{u}} [IsAffine X] [IsAffine S] (f : X ⟶ S) [Smooth f]
    {C : Type u} [CommRing C] (J : Ideal C) (hJ : IsNilpotent J)
    (t : Spec (CommRingCat.of C) ⟶ S) (x₀ : Spec (CommRingCat.of (C ⧸ J)) ⟶ X)
    (hx₀ : x₀ ≫ f = Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J)) ≫ t) :
    ∃ x : Spec (CommRingCat.of C) ⟶ X, x ≫ f = t ∧ Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J)) ≫ x = x₀ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Smooth_exists_lift_comp_eq_of_isNilpotent_of_isAffine.solution

end
