module
public import Mathlib
public import Definitions.Def_ModularCurve_DRModelPackage
public import Definitions.Def_ModularCurve_DRModelLegTwoInput
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroGroupCut
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicGeometry_IdealSheafModule
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivOfPoint
public import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_ModularCurve_NodeDepth
public import Definitions.Def_ModularCurve_LevelOneGlueData
public import Definitions.Def_ModularCurve_JWidth
public import Definitions.Def_ModularCurve_ModularUnit
public import Definitions.Def_ModularCurve_DRResolvedModelPackageV4
public import Definitions.Def_AlgebraicGeometry_RelPicardThetaBundle
public import Theorems.Thm_ModularCurve_deg_eq_one_modularFunctionFieldBar
public import Theorems.Thm_AlgebraicCurve_Divisor_degree_eq_sum
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_DRModelPackage_sum_coef_eq_zero_and_exists_degZero_mapDomain_of_equiv_support
attribute [-instance] AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt ModularCurve.PhiGen.instNeZeroPhiGenCosetA
attribute [-simp] AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian ModularCurve AlgebraicGeometry.RelPicard AlgebraicGeometry.SmoothProperCurve AlgebraicCurve"

open IsLocalRing ModularCurve.PlaceSpecialization

set_option maxHeartbeats 3200000 in

theorem solution
    (p : ℕ) [Fact p.Prime] (𝔛 : DRModelPackage p)
    (eLT : JZero (1 * p) ≃+ JZero p)
    (ePl : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)) ≃ Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar p))
    (hePl : ∀ (D₁ : ↥(Divisor.degZero (K := AlgebraicClosure ℚ) (F := ↥(modularFunctionFieldBar (1 * p)))))
        (D₂ : ↥(Divisor.degZero (K := AlgebraicClosure ℚ) (F := ↥(modularFunctionFieldBar p)))),
      (D₂ : Divisor (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar p)) =
          Finsupp.mapDomain ePl (D₁ : Divisor (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))) →
      eLT (Pic0.mk D₁) = Pic0.mk D₂)
    (D₀ : ↥(Divisor.degZero (K := AlgebraicClosure ℚ) (F := ↥(modularFunctionFieldBar (1 * p)))))
    (m : ℕ) (idx : Fin m ≃ ↥((D₀ : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p))).support))
    (coef : Fin m → ℤ)
    (hcoef : ∀ j, coef j = (D₀ : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p)))
      (idx j : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)))) :
    (∑ j, coef j) = 0 ∧
    ∃ Dx : ↥(Divisor.degZero (K := AlgebraicClosure ℚ) (F := ↥(modularFunctionFieldBar p))),
      (Dx : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar p)) =
        ∑ j, Finsupp.single (𝔛.Mη.pointEquivPlace ((𝔛.Mη.pointEquivPlace).symm
          (ePl (idx j : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)))))) (coef j) ∧
      eLT (Pic0.mk D₀) = Pic0.mk Dx := by
  haveI : NeZero (1 * p) := ⟨by rw [one_mul]; exact (Fact.out : p.Prime).ne_zero⟩
  haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩

  have hsum : (∑ j, coef j) = 0 := by
    have hdeg : Divisor.degree (D₀ : Divisor (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))) = 0 := D₀.2
    rw [Divisor.degree_eq_sum] at hdeg
    have h1 : ∑ v ∈ (D₀ : Divisor (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))).support,
        (D₀ : Divisor (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))) v * (v.deg : ℤ)
        = ∑ v ∈ (D₀ : Divisor (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))).support,
          (D₀ : Divisor (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))) v := by
      refine Finset.sum_congr rfl fun v _ => ?_
      rw [deg_eq_one_modularFunctionFieldBar (1 * p) v]; simp
    rw [h1, ← Finset.sum_coe_sort] at hdeg
    rw [← hdeg]
    exact Fintype.sum_equiv idx _ _ (fun j => hcoef j)
  refine ⟨hsum, ?_⟩

  let Dxv : Divisor (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar p) :=
    ∑ j, Finsupp.single (𝔛.Mη.pointEquivPlace ((𝔛.Mη.pointEquivPlace).symm
      (ePl (idx j : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)))))) (coef j)
  have hDxv : Dxv = Finsupp.mapDomain ePl (D₀ : Divisor (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))) := by
    simp only [Dxv, Equiv.apply_symm_apply]
    rw [Finsupp.mapDomain, Finsupp.sum,
      ← Finset.sum_coe_sort (D₀ : Divisor (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))).support
        (fun a => Finsupp.single (ePl a) ((D₀ : Divisor (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))) a))]
    exact Fintype.sum_equiv idx
      (fun j => Finsupp.single (ePl (idx j : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)))) (coef j))
      (fun i => Finsupp.single (ePl (i : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))))
        ((D₀ : Divisor (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))) i))
      (fun j => by simp only [hcoef j])
  have hdeg2 : Divisor.degree Dxv = 0 := by
    simp only [Dxv, map_sum, Divisor.degree_single, deg_eq_one_modularFunctionFieldBar p, Nat.cast_one, mul_one]
    exact hsum
  exact ⟨⟨Dxv, hdeg2⟩, rfl, hePl D₀ ⟨Dxv, hdeg2⟩ hDxv⟩
