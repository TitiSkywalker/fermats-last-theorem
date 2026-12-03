import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.IsIso
import Mathlib.AlgebraicGeometry.PullbackCarrier
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.Category.Ring.LinearAlgebra
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.OpenImmersion
import Mathlib.AlgebraicGeometry.ResidueField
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Shift.Basic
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_bijective_rTensor_residueField_appLE_of_isIso_pullbackMap_fromSpecResidueField

set_option autoImplicit false
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
open TensorProduct

theorem solution
    {X Y Z : Scheme.{0}} (p : Z ⟶ Y) (q : X ⟶ Y) (h : Z ⟶ X) (w : h ≫ q = p)
    (y : Y) (hy : IsIso (pullback.map p (Y.fromSpecResidueField y) q (Y.fromSpecResidueField y) h (𝟙 _) (𝟙 _)
          (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp])))
    (W : Y.Opens) (hW : IsAffineOpen W) (hyW : y ∈ W)
    (U : X.Opens) (hU : IsAffineOpen U) (hUW : U ≤ q ⁻¹ᵁ W) (hhU : IsAffineOpen (h ⁻¹ᵁ U)) :
    letI : Algebra Γ(Y, W) Γ(X, U) := (q.appLE W U hUW).hom.toAlgebra
    letI : Algebra Γ(Y, W) Γ(Z, h ⁻¹ᵁ U) := (q.appLE W U hUW ≫ h.appLE U (h ⁻¹ᵁ U) le_rfl).hom.toAlgebra
    letI : Algebra Γ(Y, W) (Y.residueField y) := (Y.evaluation W y hyW).hom.toAlgebra
    Function.Bijective
      ((AlgHom.mk (h.appLE U (h ⁻¹ᵁ U) le_rfl).hom (fun _ => rfl) :
          Γ(X, U) →ₐ[Γ(Y, W)] Γ(Z, h ⁻¹ᵁ U)).toLinearMap.rTensor (Y.residueField y)) := by
  classical

  letI iRA : Algebra Γ(Y, W) Γ(X, U) := (q.appLE W U hUW).hom.toAlgebra
  letI iRB : Algebra Γ(Y, W) Γ(Z, h ⁻¹ᵁ U) := (q.appLE W U hUW ≫ h.appLE U (h ⁻¹ᵁ U) le_rfl).hom.toAlgebra
  letI iRκ : Algebra Γ(Y, W) (Y.residueField y) := (Y.evaluation W y hyW).hom.toAlgebra
  show Function.Bijective
      ((AlgHom.mk (h.appLE U (h ⁻¹ᵁ U) le_rfl).hom (fun _ => rfl) :
          Γ(X, U) →ₐ[Γ(Y, W)] Γ(Z, h ⁻¹ᵁ U)).toLinearMap.rTensor (Y.residueField y))
  set ψ : Γ(X, U) →ₐ[Γ(Y, W)] Γ(Z, h ⁻¹ᵁ U) := AlgHom.mk (h.appLE U (h ⁻¹ᵁ U) le_rfl).hom (fun _ => rfl) with hψ

  have ea : Spec.map (q.appLE W U hUW) ≫ hW.fromSpec = hU.fromSpec ≫ q := IsAffineOpen.SpecMap_appLE_fromSpec q hW hU hUW
  have eb : Spec.map (h.appLE U (h ⁻¹ᵁ U) le_rfl) ≫ hU.fromSpec = hhU.fromSpec ≫ h :=
    IsAffineOpen.SpecMap_appLE_fromSpec h hU hhU le_rfl
  have ec : Spec.map (Y.evaluation W y hyW) ≫ hW.fromSpec = Y.fromSpecResidueField y := by
    rw [← Scheme.germ_residue, Spec.map_comp, Category.assoc]
    change Spec.map (Y.residue y) ≫ hW.fromSpecStalk hyW = _
    rw [IsAffineOpen.fromSpecStalk_eq_fromSpecStalk]
    rfl
  have hRA : Spec.map (CommRingCat.ofHom (algebraMap Γ(Y, W) Γ(X, U))) = Spec.map (q.appLE W U hUW) := rfl
  have hRκ : Spec.map (CommRingCat.ofHom (algebraMap Γ(Y, W) (Y.residueField y))) = Spec.map (Y.evaluation W y hyW) := rfl
  have hRB : Spec.map (CommRingCat.ofHom (algebraMap Γ(Y, W) Γ(Z, h ⁻¹ᵁ U))) =
      Spec.map (h.appLE U (h ⁻¹ᵁ U) le_rfl) ≫ Spec.map (q.appLE W U hUW) := by
    rw [← Spec.map_comp]; rfl
  have hAB : Spec.map (CommRingCat.ofHom (ψ : Γ(X, U) →+* Γ(Z, h ⁻¹ᵁ U))) = Spec.map (h.appLE U (h ⁻¹ᵁ U) le_rfl) := by
    rw [hψ]; rfl

  set Hy := pullback.map p (Y.fromSpecResidueField y) q (Y.fromSpecResidueField y) h (𝟙 _) (𝟙 _)
      (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp]) with hHy
  set jA : pullback (Spec.map (CommRingCat.ofHom (algebraMap Γ(Y, W) Γ(X, U))))
        (Spec.map (CommRingCat.ofHom (algebraMap Γ(Y, W) (Y.residueField y)))) ⟶ pullback q (Y.fromSpecResidueField y) :=
    pullback.map _ _ _ _ hU.fromSpec (𝟙 _) hW.fromSpec (by rw [hRA, ea]) (by rw [hRκ, ec, Category.id_comp]) with hjA
  set jB : pullback (Spec.map (CommRingCat.ofHom (algebraMap Γ(Y, W) Γ(Z, h ⁻¹ᵁ U))))
        (Spec.map (CommRingCat.ofHom (algebraMap Γ(Y, W) (Y.residueField y)))) ⟶ pullback p (Y.fromSpecResidueField y) :=
    pullback.map _ _ _ _ hhU.fromSpec (𝟙 _) hW.fromSpec
      (by rw [hRB, Category.assoc, ea, ← Category.assoc, eb, Category.assoc, w]) (by rw [hRκ, ec, Category.id_comp]) with hjB
  set g : pullback (Spec.map (CommRingCat.ofHom (algebraMap Γ(Y, W) Γ(Z, h ⁻¹ᵁ U))))
        (Spec.map (CommRingCat.ofHom (algebraMap Γ(Y, W) (Y.residueField y)))) ⟶
      pullback (Spec.map (CommRingCat.ofHom (algebraMap Γ(Y, W) Γ(X, U))))
        (Spec.map (CommRingCat.ofHom (algebraMap Γ(Y, W) (Y.residueField y)))) :=
    pullback.map _ _ _ _ (Spec.map (CommRingCat.ofHom (ψ : Γ(X, U) →+* Γ(Z, h ⁻¹ᵁ U)))) (𝟙 _) (𝟙 _)
      (by rw [Category.comp_id, hRB, hAB, hRA]) (by rw [Category.comp_id, Category.id_comp]) with hg
  have hsq : g ≫ jA = jB ≫ Hy := by
    apply pullback.hom_ext
    · simp only [hg, hjA, hjB, hHy, Category.assoc, pullback.lift_fst, pullback.lift_fst_assoc]
      rw [hAB, eb]
    · simp only [hg, hjA, hjB, hHy, Category.assoc, pullback.lift_snd, Category.comp_id]

  haveI : IsIso Hy := hy
  have hgopen : IsOpenImmersion g := by
    haveI : IsOpenImmersion (g ≫ jA) := by rw [hsq]; infer_instance
    exact IsOpenImmersion.of_comp g jA

  have hgsurj : Function.Surjective g := by
    intro x
    haveI : Surjective Hy := ((isIso_iff_isOpenImmersion_and_surjective Hy).1 hy).2
    obtain ⟨z, hz⟩ := Hy.surjective (jA x)

    have hxU : (pullback.fst q (Y.fromSpecResidueField y)) (jA x) ∈ (U : Set X) := by
      rw [← IsAffineOpen.range_fromSpec hU]
      have hr : jA x ∈ Set.range jA := ⟨x, rfl⟩
      rw [hjA, Scheme.Pullback.range_map] at hr
      exact hr.1
    have hzU : (pullback.fst p (Y.fromSpecResidueField y)) z ∈ (h ⁻¹ᵁ U : Set Z) := by
      show h ((pullback.fst p (Y.fromSpecResidueField y)) z) ∈ (U : Set X)
      have hc : (pullback.fst p (Y.fromSpecResidueField y) ≫ h) z = (Hy ≫ pullback.fst q (Y.fromSpecResidueField y)) z := by
        rw [hHy, pullback.lift_fst]
      rw [Scheme.Hom.comp_apply, Scheme.Hom.comp_apply, hz] at hc
      rw [hc]; exact hxU
    have hzr : z ∈ Set.range jB := by
      rw [hjB, Scheme.Pullback.range_map, IsAffineOpen.range_fromSpec]
      refine ⟨hzU, ?_⟩
      simp
    obtain ⟨b, rfl⟩ := hzr
    refine ⟨b, jA.isOpenEmbedding.injective ?_⟩
    rw [← Scheme.Hom.comp_apply, hsq, Scheme.Hom.comp_apply, hz]
  have hgiso : IsIso g := (isIso_iff_isOpenImmersion_and_surjective g).2 ⟨hgopen, ⟨hgsurj⟩⟩

  set T : Γ(X, U) ⊗[Γ(Y, W)] Y.residueField y →ₐ[Γ(Y, W)] Γ(Z, h ⁻¹ᵁ U) ⊗[Γ(Y, W)] Y.residueField y :=
    Algebra.TensorProduct.map ψ (AlgHom.id Γ(Y, W) (Y.residueField y)) with hT
  have hconj : (pullbackSpecIso Γ(Y, W) Γ(Z, h ⁻¹ᵁ U) (Y.residueField y)).hom ≫
      Spec.map (CommRingCat.ofHom T.toRingHom) ≫ (pullbackSpecIso Γ(Y, W) Γ(X, U) (Y.residueField y)).inv = g := by
    apply pullback.hom_ext
    · have eL : g ≫ pullback.fst _ _ = pullback.fst _ _ ≫ Spec.map (CommRingCat.ofHom (ψ : Γ(X, U) →+* Γ(Z, h ⁻¹ᵁ U))) := by
        simp only [hg, pullback.lift_fst]
      rw [eL, ← pullbackSpecIso_hom_fst Γ(Y, W) Γ(Z, h ⁻¹ᵁ U) (Y.residueField y), Category.assoc, Category.assoc,
        Category.assoc, pullbackSpecIso_inv_fst, ← Spec.map_comp, ← CommRingCat.ofHom_comp, ← Spec.map_comp,
        ← CommRingCat.ofHom_comp]
      congr 3
    · have eR : g ≫ pullback.snd _ _ = pullback.snd _ _ := by
        simp only [hg, pullback.lift_snd, Category.comp_id]
      rw [eR, ← pullbackSpecIso_hom_snd Γ(Y, W) Γ(Z, h ⁻¹ᵁ U) (Y.residueField y), Category.assoc, Category.assoc,
        pullbackSpecIso_inv_snd, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
      congr 3
      ext k
      simp [hT, Algebra.TensorProduct.includeRight_apply, Algebra.TensorProduct.map_tmul]
  have hSpecT : IsIso (Spec.map (CommRingCat.ofHom T.toRingHom)) := by
    have : Spec.map (CommRingCat.ofHom T.toRingHom) =
        (pullbackSpecIso Γ(Y, W) Γ(Z, h ⁻¹ᵁ U) (Y.residueField y)).inv ≫ g ≫
          (pullbackSpecIso Γ(Y, W) Γ(X, U) (Y.residueField y)).hom := by
      rw [← hconj]; simp
    rw [this]; infer_instance

  have hTiso : IsIso (CommRingCat.ofHom T.toRingHom) := by
    haveI : IsIso (Scheme.Spec.map (CommRingCat.ofHom T.toRingHom).op) := hSpecT
    haveI := Spec.fullyFaithful.isIso_of_isIso_map (CommRingCat.ofHom T.toRingHom).op
    exact isIso_unop (CommRingCat.ofHom T.toRingHom).op
  have hTbij : Function.Bijective T.toRingHom := by
    simpa using ConcreteCategory.bijective_of_isIso (CommRingCat.ofHom T.toRingHom)
  have hfun : ⇑(ψ.toLinearMap.rTensor (Y.residueField y)) = ⇑T := by
    funext x
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul a k => simp [hT, Algebra.TensorProduct.map_tmul]
    | add a b ha hb => simp only [map_add, ha, hb]
  rw [hfun]
  exact hTbij

end S_AlgebraicGeometry_bijective_rTensor_residueField_appLE_of_isIso_pullbackMap_fromSpecResidueField
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_bijective_rTensor_residueField_appLE_of_isIso_pullbackMap_fromSpecResidueField.lean
section
set_option autoImplicit false
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
open TensorProduct

theorem AlgebraicGeometry.bijective_rTensor_residueField_appLE_of_isIso_pullbackMap_fromSpecResidueField
    {X Y Z : Scheme.{0}} (p : Z ⟶ Y) (q : X ⟶ Y) (h : Z ⟶ X) (w : h ≫ q = p)
    (y : Y) (hy : IsIso (pullback.map p (Y.fromSpecResidueField y) q (Y.fromSpecResidueField y) h (𝟙 _) (𝟙 _)
          (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp])))
    (W : Y.Opens) (hW : IsAffineOpen W) (hyW : y ∈ W)
    (U : X.Opens) (hU : IsAffineOpen U) (hUW : U ≤ q ⁻¹ᵁ W) (hhU : IsAffineOpen (h ⁻¹ᵁ U)) :
    letI : Algebra Γ(Y, W) Γ(X, U) := (q.appLE W U hUW).hom.toAlgebra
    letI : Algebra Γ(Y, W) Γ(Z, h ⁻¹ᵁ U) := (q.appLE W U hUW ≫ h.appLE U (h ⁻¹ᵁ U) le_rfl).hom.toAlgebra
    letI : Algebra Γ(Y, W) (Y.residueField y) := (Y.evaluation W y hyW).hom.toAlgebra
    Function.Bijective
      ((AlgHom.mk (h.appLE U (h ⁻¹ᵁ U) le_rfl).hom (fun _ => rfl) :
          Γ(X, U) →ₐ[Γ(Y, W)] Γ(Z, h ⁻¹ᵁ U)).toLinearMap.rTensor (Y.residueField y)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_bijective_rTensor_residueField_appLE_of_isIso_pullbackMap_fromSpecResidueField.solution

end
