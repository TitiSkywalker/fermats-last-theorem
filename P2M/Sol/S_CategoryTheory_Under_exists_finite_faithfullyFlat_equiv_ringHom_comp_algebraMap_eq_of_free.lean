import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Quiv
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Mon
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
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.CoherenceLemmas
import Mathlib.CategoryTheory.PathCategory.MorphismProperty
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CategoryTheory_Under_exists_finite_faithfullyFlat_equiv_ringHom_comp_algebraMap_eq_of_free

set_option autoImplicit false

p2m_open "CategoryTheory TensorProduct CategoryTheory.Limits"

namespace S4Sol

variable (R₀ : Type) [CommRing R₀] (H : Type) [CommRing H] [Algebra R₀ H] (W : Type) [CommRing W] [Algebra R₀ W]

noncomputable abbrev coc (B' : Under (CommRingCat.of R₀)) (b : Under.mk (CommRingCat.ofHom (algebraMap R₀ W)) ⟶ B')
    (χ : {χ : H →+* B'.right // χ.comp (algebraMap R₀ H) = B'.hom.hom}) :
    PushoutCocone (CommRingCat.ofHom (algebraMap R₀ W)) (CommRingCat.ofHom (algebraMap R₀ H)) :=
  PushoutCocone.mk (W := B'.right) b.right (CommRingCat.ofHom χ.1) (by
    have h1 : CommRingCat.ofHom (algebraMap R₀ W) ≫ b.right = B'.hom := Under.w b
    rw [h1, ← CommRingCat.ofHom_comp, χ.2, CommRingCat.ofHom_hom])

end S4Sol

open S4Sol in
theorem solution
    (R₀ : Type) [CommRing R₀] (H : Type) [CommRing H] [Algebra R₀ H] [Module.Finite R₀ H] [Module.Free R₀ H] [Nontrivial H]
    (W : Type) [CommRing W] [Algebra R₀ W] :
    ∃ (C₁ : Type) (_ : CommRing C₁) (_ : Algebra R₀ C₁) (_ : Algebra W C₁) (_ : IsScalarTower R₀ W C₁),
      Module.Finite W C₁ ∧ Module.FaithfullyFlat W C₁ ∧
      ∃ e : ∀ (B' : Under (CommRingCat.of R₀)) (b : Under.mk (CommRingCat.ofHom (algebraMap R₀ W)) ⟶ B'),
          {χ : H →+* B'.right // χ.comp (algebraMap R₀ H) = B'.hom.hom} ≃
            {g : Under.mk (CommRingCat.ofHom (algebraMap R₀ C₁)) ⟶ B' //
              Under.homMk (U := Under.mk (CommRingCat.ofHom (algebraMap R₀ W)))
                  (V := Under.mk (CommRingCat.ofHom (algebraMap R₀ C₁)))
                  (CommRingCat.ofHom (algebraMap W C₁)) (by ext r; exact (IsScalarTower.algebraMap_apply R₀ W C₁ r).symm) ≫ g = b},
        ∀ (B' B'' : Under (CommRingCat.of R₀)) (b : Under.mk (CommRingCat.ofHom (algebraMap R₀ W)) ⟶ B')
          (ψ : B' ⟶ B'') (χ : {χ : H →+* B'.right // χ.comp (algebraMap R₀ H) = B'.hom.hom}),
          ((e B'' (b ≫ ψ)) ⟨ψ.right.hom.comp χ.1, by rw [RingHom.comp_assoc, χ.2, ← CommRingCat.hom_comp, Under.w ψ]⟩).1 =
            ((e B' b) χ).1 ≫ ψ := by

  let hc := CommRingCat.pushoutCoconeIsColimit R₀ W H
  have hinl : (CommRingCat.pushoutCocone R₀ W H).inl = CommRingCat.ofHom (algebraMap W (W ⊗[R₀] H)) := by
    rw [CommRingCat.pushoutCocone_inl]
  have halg : CommRingCat.ofHom (algebraMap R₀ (W ⊗[R₀] H)) =
      CommRingCat.ofHom (algebraMap R₀ W) ≫ (CommRingCat.pushoutCocone R₀ W H).inl := by
    rw [hinl]; ext r; exact IsScalarTower.algebraMap_apply R₀ W (W ⊗[R₀] H) r
  refine ⟨W ⊗[R₀] H, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩

  have fwd_w : ∀ (B' : Under (CommRingCat.of R₀)) (b : Under.mk (CommRingCat.ofHom (algebraMap R₀ W)) ⟶ B')
      (χ : {χ : H →+* B'.right // χ.comp (algebraMap R₀ H) = B'.hom.hom}),
      (Under.mk (CommRingCat.ofHom (algebraMap R₀ (W ⊗[R₀] H)))).hom ≫ hc.desc (coc R₀ H W B' b χ) = B'.hom := by
    intro B' b χ
    show CommRingCat.ofHom (algebraMap R₀ (W ⊗[R₀] H)) ≫ hc.desc (coc R₀ H W B' b χ) = B'.hom
    rw [halg]
    erw [Category.assoc, hc.fac (coc R₀ H W B' b χ) WalkingSpan.left]
    exact Under.w b
  let fwd : ∀ (B' : Under (CommRingCat.of R₀)) (b : Under.mk (CommRingCat.ofHom (algebraMap R₀ W)) ⟶ B')
      (χ : {χ : H →+* B'.right // χ.comp (algebraMap R₀ H) = B'.hom.hom}),
      (Under.mk (CommRingCat.ofHom (algebraMap R₀ (W ⊗[R₀] H))) ⟶ B') :=
    fun B' b χ => Under.homMk (hc.desc (coc R₀ H W B' b χ)) (fwd_w B' b χ)
  have fwd_right : ∀ (B' : Under (CommRingCat.of R₀)) (b : Under.mk (CommRingCat.ofHom (algebraMap R₀ W)) ⟶ B')
      (χ : {χ : H →+* B'.right // χ.comp (algebraMap R₀ H) = B'.hom.hom}),
      (fwd B' b χ).right = hc.desc (coc R₀ H W B' b χ) := fun _ _ _ => rfl
  have fwd_cond : ∀ (B' : Under (CommRingCat.of R₀)) (b : Under.mk (CommRingCat.ofHom (algebraMap R₀ W)) ⟶ B')
      (χ : {χ : H →+* B'.right // χ.comp (algebraMap R₀ H) = B'.hom.hom}),
      Under.homMk (U := Under.mk (CommRingCat.ofHom (algebraMap R₀ W)))
      (V := Under.mk (CommRingCat.ofHom (algebraMap R₀ (W ⊗[R₀] H))))
      (CommRingCat.ofHom (algebraMap W (W ⊗[R₀] H))) (by ext r; exact (IsScalarTower.algebraMap_apply R₀ W (W ⊗[R₀] H) r).symm) ≫
        fwd B' b χ = b := by
    intro B' b χ
    apply Under.UnderMorphism.ext
    rw [Under.comp_right]
    show CommRingCat.ofHom (algebraMap W (W ⊗[R₀] H)) ≫ (fwd B' b χ).right = b.right
    rw [fwd_right, ← hinl]
    exact hc.fac (coc R₀ H W B' b χ) WalkingSpan.left

  have bwd_cond : ∀ (B' : Under (CommRingCat.of R₀)) (g : Under.mk (CommRingCat.ofHom (algebraMap R₀ (W ⊗[R₀] H))) ⟶ B'),
      (g.right.hom.comp (Algebra.TensorProduct.includeRight : H →ₐ[R₀] W ⊗[R₀] H).toRingHom).comp (algebraMap R₀ H) =
        B'.hom.hom := by
    intro B' g
    have := Under.w g
    rw [← this]
    show (g.right.hom.comp _).comp _ = g.right.hom.comp (algebraMap R₀ (W ⊗[R₀] H))
    rw [RingHom.comp_assoc]; congr 1; ext r
    exact (Algebra.TensorProduct.includeRight : H →ₐ[R₀] W ⊗[R₀] H).commutes r
  refine ⟨fun B' b => { toFun := fun χ => ⟨fwd B' b χ, fwd_cond B' b χ⟩,
                        invFun := fun g => ⟨g.1.right.hom.comp (Algebra.TensorProduct.includeRight : H →ₐ[R₀] W ⊗[R₀] H).toRingHom,
                          bwd_cond B' g.1⟩,
                        left_inv := ?_, right_inv := ?_ }, ?_⟩
  · intro χ
    apply Subtype.ext
    have h1 : (CommRingCat.pushoutCocone R₀ W H).inr ≫ hc.desc (coc R₀ H W B' b χ) = (coc R₀ H W B' b χ).inr :=
      hc.fac (coc R₀ H W B' b χ) WalkingSpan.right
    have h2 := congrArg CommRingCat.Hom.hom h1
    simp only [CommRingCat.pushoutCocone_inr, PushoutCocone.mk_inr, CommRingCat.hom_comp, CommRingCat.hom_ofHom] at h2
    exact h2
  · intro g
    apply Subtype.ext
    apply Under.UnderMorphism.ext
    rw [fwd_right]
    have hg : CommRingCat.ofHom (algebraMap W (W ⊗[R₀] H)) ≫ g.1.right = b.right := by
      have := congrArg CommaMorphism.right g.2
      simp only [Under.comp_right, Under.homMk_right] at this
      exact this
    apply PushoutCocone.IsColimit.hom_ext hc
    · erw [hc.fac (coc R₀ H W B' b _) WalkingSpan.left, hinl]
      exact hg.symm
    · erw [hc.fac (coc R₀ H W B' b _) WalkingSpan.right]
      rw [CommRingCat.pushoutCocone_inr]
      rfl
  · intro B' B'' b ψ χ

    have nat : (fwd B'' (b ≫ ψ) ⟨ψ.right.hom.comp χ.1, by rw [RingHom.comp_assoc, χ.2, ← CommRingCat.hom_comp, Under.w ψ]⟩).right =
        (fwd B' b χ).right ≫ ψ.right := by
      rw [fwd_right, fwd_right]
      apply PushoutCocone.IsColimit.hom_ext hc
      · erw [hc.fac (coc R₀ H W B'' (b ≫ ψ) _) WalkingSpan.left]
        erw [← Category.assoc, hc.fac (coc R₀ H W B' b χ) WalkingSpan.left]
        rfl
      · erw [hc.fac (coc R₀ H W B'' (b ≫ ψ) _) WalkingSpan.right]
        erw [← Category.assoc, hc.fac (coc R₀ H W B' b χ) WalkingSpan.right]
        rfl
    apply Under.UnderMorphism.ext
    rw [Under.comp_right]
    exact nat

end S_CategoryTheory_Under_exists_finite_faithfullyFlat_equiv_ringHom_comp_algebraMap_eq_of_free
end P2MW

-- merged from Theorems/Thm_CategoryTheory_Under_exists_finite_faithfullyFlat_equiv_ringHom_comp_algebraMap_eq_of_free.lean
section
set_option autoImplicit false

open CategoryTheory TensorProduct

theorem CategoryTheory.Under.exists_finite_faithfullyFlat_equiv_ringHom_comp_algebraMap_eq_of_free
    (R₀ : Type) [CommRing R₀] (H : Type) [CommRing H] [Algebra R₀ H] [Module.Finite R₀ H] [Module.Free R₀ H] [Nontrivial H]
    (W : Type) [CommRing W] [Algebra R₀ W] :
    ∃ (C₁ : Type) (_ : CommRing C₁) (_ : Algebra R₀ C₁) (_ : Algebra W C₁) (_ : IsScalarTower R₀ W C₁),
      Module.Finite W C₁ ∧ Module.FaithfullyFlat W C₁ ∧
      ∃ e : ∀ (B' : Under (CommRingCat.of R₀)) (b : Under.mk (CommRingCat.ofHom (algebraMap R₀ W)) ⟶ B'),
          {χ : H →+* B'.right // χ.comp (algebraMap R₀ H) = B'.hom.hom} ≃
            {g : Under.mk (CommRingCat.ofHom (algebraMap R₀ C₁)) ⟶ B' //
              Under.homMk (U := Under.mk (CommRingCat.ofHom (algebraMap R₀ W)))
                  (V := Under.mk (CommRingCat.ofHom (algebraMap R₀ C₁)))
                  (CommRingCat.ofHom (algebraMap W C₁)) (by ext r; exact (IsScalarTower.algebraMap_apply R₀ W C₁ r).symm) ≫ g = b},
        ∀ (B' B'' : Under (CommRingCat.of R₀)) (b : Under.mk (CommRingCat.ofHom (algebraMap R₀ W)) ⟶ B')
          (ψ : B' ⟶ B'') (χ : {χ : H →+* B'.right // χ.comp (algebraMap R₀ H) = B'.hom.hom}),
          ((e B'' (b ≫ ψ)) ⟨ψ.right.hom.comp χ.1, by rw [RingHom.comp_assoc, χ.2, ← CommRingCat.hom_comp, Under.w ψ]⟩).1 =
            ((e B' b) χ).1 ≫ ψ := by p2m_exact_reverting @_root_.P2MW.S_CategoryTheory_Under_exists_finite_faithfullyFlat_equiv_ringHom_comp_algebraMap_eq_of_free.solution

end
