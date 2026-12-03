import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Separated
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.SuccPred.Tree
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.ClosedImmersion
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
import Mathlib.CategoryTheory.Limits.Constructions.Over.Basic
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_eq_sum_mul_appLE_of_isSeparated_of_isAffineOpen

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry Opposite TensorProduct

namespace SIS6

theorem opHom_eq {X : Scheme.{u}} {A B : X.Opens} (i j : op A ⟶ op B) : i = j :=
  Quiver.Hom.unop_inj (Subsingleton.elim _ _)

theorem topIso_hom_homOfLE_appTop {X : Scheme.{u}} {U W : X.Opens} (e : W ≤ U) (a : Γ(X, U)) :
    W.topIso.hom ((X.homOfLE e).appTop (U.topIso.inv a)) = X.presheaf.map (homOfLE e).op a := by
  rw [Scheme.homOfLE_appTop]
  simp only [Scheme.Opens.topIso_hom, Scheme.Opens.topIso_inv]
  rw [← CommRingCat.comp_apply, ← CommRingCat.comp_apply]
  change (X.presheaf.map _ ≫ X.presheaf.map _ ≫ X.presheaf.map _) a = _
  rw [← X.presheaf.map_comp, ← X.presheaf.map_comp]
  exact congrArg (fun i => X.presheaf.map i a) (opHom_eq _ _)

theorem topIso_hom_resLE_appTop {X Y : Scheme.{u}} (g : X ⟶ Y) (V : Y.Opens) (W : X.Opens) (e : W ≤ g ⁻¹ᵁ V)
    (b : Γ(Y, V)) :
    W.topIso.hom ((g.resLE V W e).appTop (V.topIso.inv b)) = (g.appLE V W e).hom b := by
  rw [Scheme.Hom.appTop, Scheme.Hom.resLE_app_top]
  simp only [CommRingCat.comp_apply]
  rw [← CommRingCat.comp_apply V.topIso.inv, Iso.inv_hom_id, CommRingCat.id_apply,
    ← CommRingCat.comp_apply W.topIso.inv, Iso.inv_hom_id, CommRingCat.id_apply]

theorem exists_eq_specMap {A R : CommRingCat.{u}} (g : Spec A ⟶ Spec R) :
    ∃ θ : R ⟶ A, Spec.map θ = g := by
  refine ⟨(Scheme.ΓSpecIso R).inv ≫ g.appTop ≫ (Scheme.ΓSpecIso A).hom, ?_⟩
  have h := Scheme.toSpecΓ_naturality g
  rw [← SpecMap_ΓSpecIso_hom, ← SpecMap_ΓSpecIso_hom, ← Spec.map_comp] at h
  rw [Spec.map_comp, ← h, Category.assoc, ← Spec.map_comp, Iso.inv_hom_id, Spec.map_id,
    Category.comp_id]

theorem main {R₀ : CommRingCat.{u}} {X Y : Scheme.{u}} (q : Y ⟶ Spec R₀) [IsSeparated q]
    (g : X ⟶ Y) (U : X.Opens) (hU : IsAffineOpen U) (V : Y.Opens) (hV : IsAffineOpen V)
    (c : Γ(X, U ⊓ g ⁻¹ᵁ V)) :
    ∃ (n : ℕ) (a : Fin n → Γ(X, U)) (b : Fin n → Γ(Y, V)),
      c = ∑ k, (X.presheaf.map (homOfLE (inf_le_left : U ⊓ g ⁻¹ᵁ V ≤ U)).op).hom (a k) *
            (g.appLE V (U ⊓ g ⁻¹ᵁ V) inf_le_right).hom (b k) := by
  classical
  set A : CommRingCat.{u} := Γ(X, U) with hA
  set B : CommRingCat.{u} := Γ(Y, V) with hB

  obtain ⟨θU, hθU⟩ := exists_eq_specMap ((hU.fromSpec ≫ g) ≫ q)
  obtain ⟨θV, hθV⟩ := exists_eq_specMap (hV.fromSpec ≫ q)
  letI algA : Algebra R₀ A := θU.hom.toAlgebra
  letI algB : Algebra R₀ B := θV.hom.toAlgebra
  have eU : (hU.fromSpec ≫ g) ≫ q = Spec.map (CommRingCat.ofHom (algebraMap R₀ A)) := by
    rw [← hθU]; rfl
  have eV : hV.fromSpec ≫ q = Spec.map (CommRingCat.ofHom (algebraMap R₀ B)) := by
    rw [← hθV]; rfl

  have hP0 : IsPullback (X.homOfLE (inf_le_left : U ⊓ g ⁻¹ᵁ V ≤ U)) (g.resLE V (U ⊓ g ⁻¹ᵁ V) inf_le_right)
      (U.ι ≫ g) V.ι := by
    have s := isPullback_opens_inf U (g ⁻¹ᵁ V)
    have t := (isPullback_morphismRestrict g V).flip
    exact s.paste_vert t
  have hP : IsPullback (X.homOfLE (inf_le_left : U ⊓ g ⁻¹ᵁ V ≤ U) ≫ hU.isoSpec.hom)
      (g.resLE V (U ⊓ g ⁻¹ᵁ V) inf_le_right ≫ hV.isoSpec.hom) (hU.fromSpec ≫ g) hV.fromSpec :=
    hP0.of_iso (Iso.refl _) hU.isoSpec hV.isoSpec (Iso.refl _)
      (by simp) (by simp) (by simp [IsAffineOpen.isoSpec_hom]) (by simp [IsAffineOpen.isoSpec_hom])

  set ψ := pullback.mapDesc (hU.fromSpec ≫ g) hV.fromSpec q with hψ
  haveI : IsClosedImmersion ψ := inferInstance
  set F : ↑(U ⊓ g ⁻¹ᵁ V) ⟶ Spec (.of (A ⊗[R₀] B)) :=
    hP.isoPullback.hom ≫ ψ ≫ (pullback.congrHom eU eV).hom ≫ (pullbackSpecIso R₀ A B).hom with hF
  haveI hFci : IsClosedImmersion F := inferInstance
  obtain ⟨-, hsurj⟩ := IsClosedImmersion.isAffine_surjective_of_isAffine F

  have hF1 : F ≫ Spec.map (CommRingCat.ofHom Algebra.TensorProduct.includeLeftRingHom) =
      X.homOfLE inf_le_left ≫ hU.isoSpec.hom := by
    rw [hF, hψ]
    simp only [Category.assoc, pullbackSpecIso_hom_fst, pullback.congrHom_hom,
      pullback.lift_fst, pullback.lift_fst_assoc, Category.comp_id, IsPullback.isoPullback_hom_fst]
  have hF2 : F ≫ Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight (R := R₀) (A := A) (B := B) : B →+* A ⊗[R₀] B)) =
      g.resLE V (U ⊓ g ⁻¹ᵁ V) inf_le_right ≫ hV.isoSpec.hom := by
    rw [hF, hψ]
    simp only [Category.assoc, pullbackSpecIso_hom_snd, pullback.congrHom_hom,
      pullback.lift_snd, pullback.lift_snd_assoc, Category.comp_id, IsPullback.isoPullback_hom_snd]

  set Φ : A ⊗[R₀] B →+* Γ(X, U ⊓ g ⁻¹ᵁ V) :=
    ((Scheme.ΓSpecIso (.of (A ⊗[R₀] B))).inv ≫ F.appTop ≫ (U ⊓ g ⁻¹ᵁ V).topIso.hom).hom with hΦ
  have hΦU : ∀ a : A, Φ (a ⊗ₜ[R₀] (1 : B)) = X.presheaf.map (homOfLE inf_le_left).op a := by
    intro a
    have h1 : (Scheme.ΓSpecIso (.of (A ⊗[R₀] B))).inv (a ⊗ₜ[R₀] (1 : B)) =
        (Spec.map (CommRingCat.ofHom Algebra.TensorProduct.includeLeftRingHom)).appTop
          ((Scheme.ΓSpecIso A).inv a) := by
      rw [← CommRingCat.comp_apply (Scheme.ΓSpecIso A).inv, ← Scheme.ΓSpecIso_inv_naturality,
        CommRingCat.comp_apply]
      rfl
    have h2 : F.appTop ((Spec.map (CommRingCat.ofHom Algebra.TensorProduct.includeLeftRingHom)).appTop
          ((Scheme.ΓSpecIso A).inv a)) = (X.homOfLE inf_le_left).appTop (hU.isoSpec.hom.appTop ((Scheme.ΓSpecIso A).inv a)) := by
      rw [← CommRingCat.comp_apply, ← Scheme.Hom.comp_appTop, hF1, Scheme.Hom.comp_appTop,
        CommRingCat.comp_apply]
    have h3 : hU.isoSpec.hom.appTop ((Scheme.ΓSpecIso A).inv a) = U.topIso.inv a := by
      rw [IsAffineOpen.isoSpec_hom_appTop, CommRingCat.comp_apply, ← CommRingCat.comp_apply (Scheme.ΓSpecIso A).inv,
        Iso.inv_hom_id, CommRingCat.id_apply]
    simp only [hΦ, CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply]
    rw [h1, h2, h3]
    exact topIso_hom_homOfLE_appTop _ a
  have hΦV : ∀ b : B, Φ ((1 : A) ⊗ₜ[R₀] b) = (g.appLE V (U ⊓ g ⁻¹ᵁ V) inf_le_right).hom b := by
    intro b
    have h1 : (Scheme.ΓSpecIso (.of (A ⊗[R₀] B))).inv ((1 : A) ⊗ₜ[R₀] b) =
        (Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight (R := R₀) (A := A) (B := B) : B →+* A ⊗[R₀] B))).appTop
          ((Scheme.ΓSpecIso B).inv b) := by
      rw [← CommRingCat.comp_apply (Scheme.ΓSpecIso B).inv, ← Scheme.ΓSpecIso_inv_naturality,
        CommRingCat.comp_apply]
      rfl
    have h2 : F.appTop ((Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight (R := R₀) (A := A) (B := B) : B →+* A ⊗[R₀] B))).appTop
          ((Scheme.ΓSpecIso B).inv b)) =
        (g.resLE V (U ⊓ g ⁻¹ᵁ V) inf_le_right).appTop (hV.isoSpec.hom.appTop ((Scheme.ΓSpecIso B).inv b)) := by
      rw [← CommRingCat.comp_apply, ← Scheme.Hom.comp_appTop, hF2, Scheme.Hom.comp_appTop,
        CommRingCat.comp_apply]
    have h3 : hV.isoSpec.hom.appTop ((Scheme.ΓSpecIso B).inv b) = V.topIso.inv b := by
      rw [IsAffineOpen.isoSpec_hom_appTop, CommRingCat.comp_apply, ← CommRingCat.comp_apply (Scheme.ΓSpecIso B).inv,
        Iso.inv_hom_id, CommRingCat.id_apply]
    simp only [hΦ, CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply]
    rw [h1, h2, h3]
    exact topIso_hom_resLE_appTop g V _ _ b

  obtain ⟨s, hs⟩ := hsurj ((U ⊓ g ⁻¹ᵁ V).topIso.inv c)
  set t : A ⊗[R₀] B := (Scheme.ΓSpecIso (.of (A ⊗[R₀] B))).hom s with ht
  have hc : Φ t = c := by
    simp only [hΦ, ht, CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply]
    rw [← CommRingCat.comp_apply (Scheme.ΓSpecIso _).hom, Iso.hom_inv_id, CommRingCat.id_apply, hs,
      ← CommRingCat.comp_apply, Iso.inv_hom_id, CommRingCat.id_apply]
  obtain ⟨S, hS⟩ := TensorProduct.exists_finset t
  refine ⟨S.card, fun i => (S.equivFin.symm i).1.1, fun i => (S.equivFin.symm i).1.2, ?_⟩
  rw [← hc, hS, map_sum]
  rw [← Finset.sum_coe_sort S]
  rw [← Fintype.sum_equiv S.equivFin.symm
    (fun i => (X.presheaf.map (homOfLE (inf_le_left : U ⊓ g ⁻¹ᵁ V ≤ U)).op).hom (S.equivFin.symm i).1.1 *
      (g.appLE V (U ⊓ g ⁻¹ᵁ V) inf_le_right).hom (S.equivFin.symm i).1.2)
    (fun p => Φ (p.1.1 ⊗ₜ[R₀] p.1.2)) ?_]
  intro i
  rw [← hΦU, ← hΦV, ← map_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]

end SIS6

theorem solution
    {R : Type u} [CommRing R] {X Y : Scheme.{u}} (q : Y ⟶ Spec (CommRingCat.of R)) [IsSeparated q]
    (g : X ⟶ Y) (U : X.Opens) (hU : IsAffineOpen U) (V : Y.Opens) (hV : IsAffineOpen V)
    (t : Γ(X, U ⊓ g ⁻¹ᵁ V)) :
    ∃ (n : ℕ) (a : Fin n → Γ(X, U)) (b : Fin n → Γ(Y, V)),
      t = ∑ k, (X.presheaf.map (homOfLE (inf_le_left : U ⊓ g ⁻¹ᵁ V ≤ U)).op).hom (a k) *
            (g.appLE V (U ⊓ g ⁻¹ᵁ V) inf_le_right).hom (b k) :=
  SIS6.main q g U hU V hV t

end S_AlgebraicGeometry_exists_eq_sum_mul_appLE_of_isSeparated_of_isAffineOpen
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_eq_sum_mul_appLE_of_isSeparated_of_isAffineOpen.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

universe u

theorem AlgebraicGeometry.exists_eq_sum_mul_appLE_of_isSeparated_of_isAffineOpen
    {R : Type u} [CommRing R] {X Y : Scheme.{u}} (q : Y ⟶ Spec (CommRingCat.of R)) [IsSeparated q]
    (g : X ⟶ Y) (U : X.Opens) (hU : IsAffineOpen U) (V : Y.Opens) (hV : IsAffineOpen V)
    (t : Γ(X, U ⊓ g ⁻¹ᵁ V)) :
    ∃ (n : ℕ) (a : Fin n → Γ(X, U)) (b : Fin n → Γ(Y, V)),
      t = ∑ k, (X.presheaf.map (homOfLE (inf_le_left : U ⊓ g ⁻¹ᵁ V ≤ U)).op).hom (a k) *
            (g.appLE V (U ⊓ g ⁻¹ᵁ V) inf_le_right).hom (b k) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_eq_sum_mul_appLE_of_isSeparated_of_isAffineOpen.solution

end
