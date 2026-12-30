module

public import Mathlib
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_SupersingularModuli
public import Definitions.Def_ModularCurve_FullLevelJacobian
public import Definitions.Def_DrinfeldCurve_CoordRing
public import Definitions.Def_DrinfeldCurve_LocalChart
public import Definitions.Def_DrinfeldCurve_FunctionField
public import Definitions.Def_ModularCurve_FullLevelLevelAutAt
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Definitions.Def_AlgebraicCurve_ConstantReduction
public import Definitions.Def_ModularCurve_JqCoeff
public import P2M.Sol.S_AlgebraicGeometry_isReduced_of_smooth_of_field
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_FormallySmooth_isReduced_quotient_map_of_isMaximal_of_finitePresentation

set_option autoImplicit false
set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

open CategoryTheory AlgebraicGeometry IsLocalRing AlgebraicCurve.TwoChartIntegralModel

open scoped MatrixGroups

theorem solution
    (A B : Type) [CommRing A] [CommRing B] [Algebra A B]
    [Algebra.FormallySmooth A B] [Algebra.FinitePresentation A B]
    (I : Ideal A) (hI : I.IsMaximal) :
    IsReduced (B ⧸ Ideal.map (algebraMap A B) I) := by
  haveI : I.IsMaximal := hI
  letI instK : Field (A ⧸ I) := Ideal.Quotient.field I
  have hs : Algebra.Smooth (A ⧸ I) (TensorProduct A (A ⧸ I) B) :=
    ⟨inferInstance, inferInstance⟩
  have hφ : (CommRingCat.ofHom (algebraMap (A ⧸ I) (TensorProduct A (A ⧸ I) B))).hom.Smooth := by
    rw [CommRingCat.hom_ofHom, RingHom.smooth_algebraMap]
    exact hs
  have hS : AlgebraicGeometry.Smooth
      (Spec.map (CommRingCat.ofHom (algebraMap (A ⧸ I) (TensorProduct A (A ⧸ I) B)))) :=
    (HasRingHomProperty.Spec_iff (P := @AlgebraicGeometry.Smooth)).mpr hφ
  have hred : AlgebraicGeometry.IsReduced (Spec (CommRingCat.of (TensorProduct A (A ⧸ I) B))) :=
    AlgebraicGeometry.isReduced_of_smooth_of_field (K := A ⧸ I)
      (Spec.map (CommRingCat.ofHom (algebraMap (A ⧸ I) (TensorProduct A (A ⧸ I) B))))
  have hC : _root_.IsReduced (TensorProduct A (A ⧸ I) B) :=
    (AlgebraicGeometry.affine_isReduced_iff (CommRingCat.of (TensorProduct A (A ⧸ I) B))).mp hred
  exact isReduced_of_injective (Algebra.TensorProduct.quotIdealMapEquivQuotTensor B I)
    (Algebra.TensorProduct.quotIdealMapEquivQuotTensor B I).injective

end S_Algebra_FormallySmooth_isReduced_quotient_map_of_isMaximal_of_finitePresentation
end P2MW
end

-- merged from Theorems/Thm_Algebra_FormallySmooth_isReduced_quotient_map_of_isMaximal_of_finitePresentation.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 400000

open CategoryTheory AlgebraicGeometry IsLocalRing AlgebraicCurve.TwoChartIntegralModel

open scoped MatrixGroups

theorem Algebra.FormallySmooth.isReduced_quotient_map_of_isMaximal_of_finitePresentation
    (A B : Type) [CommRing A] [CommRing B] [Algebra A B]
    [Algebra.FormallySmooth A B] [Algebra.FinitePresentation A B]
    (I : Ideal A) (hI : I.IsMaximal) :
    IsReduced (B ⧸ Ideal.map (algebraMap A B) I) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_FormallySmooth_isReduced_quotient_map_of_isMaximal_of_finitePresentation.solution

end
