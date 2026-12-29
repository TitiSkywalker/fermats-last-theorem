module
public import Definitions.Def_ModularCurve_QAdicPlace
public import Definitions.Def_AlgebraicCurve_CurveModel
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_coeff_zero_ffEquiv_symm_eq_zero_of_mem_maximalIdeal_of_placeOfPoint_eq_cuspInftyFull
set_option autoImplicit false
noncomputable section
open AlgebraicGeometry
namespace ModularCurve
p2m_export "ModularCurve" "qIntegersBar mem_qIntegersBar_iff isUnit_qIntegersBar_iff cuspInftyFull cuspInftyFull_toValuationSubring modularFunctionFieldFull"
p2m_open "ModularCurve"
namespace CuspExpansion

variable (p : ℕ) [NeZero p] (M : AlgebraicCurve.CurveModel ℚ ↥(ModularCurve.modularFunctionFieldFull p))
  (x : closedPoints M.C)

def qexp : M.C.presheaf.stalk x.1 →+* LaurentSeries ℚ :=
  ((SubringClass.subtype (ModularCurve.modularFunctionFieldFull p)).comp M.ffEquiv.symm.toRingHom).comp
    (algebraMap (M.C.presheaf.stalk x.1) M.C.functionField)

theorem qexp_apply (g : M.C.presheaf.stalk x.1) :
    qexp p M x g = ((M.ffEquiv.symm (algebraMap (M.C.presheaf.stalk x.1) M.C.functionField g) :
      ↥(ModularCurve.modularFunctionFieldFull p)) : LaurentSeries ℚ) := rfl

variable {p M x}

theorem order_qexp_nonneg (hx : M.placeOfPoint x = ModularCurve.cuspInftyFull p) (g : M.C.presheaf.stalk x.1) :
    0 ≤ (qexp p M x g).order := by
  have hmem : M.ffEquiv.symm (algebraMap (M.C.presheaf.stalk x.1) M.C.functionField g) ∈
      (M.placeOfPoint x).toValuationSubring.toSubring := by
    rw [← M.range_stalk_eq x]
    exact ⟨g, rfl⟩
  rw [hx, ModularCurve.cuspInftyFull_toValuationSubring] at hmem
  exact (ModularCurve.mem_qIntegersBar_iff (L := ℚ) (F := ModularCurve.modularFunctionFieldFull p)).mp hmem

theorem isUnit_of_order_qexp_eq_zero (hx : M.placeOfPoint x = ModularCurve.cuspInftyFull p)
    {g : M.C.presheaf.stalk x.1} (hg0 : qexp p M x g ≠ 0) (horder : (qexp p M x g).order = 0) : IsUnit g := by
  set G : ↥(ModularCurve.modularFunctionFieldFull p) :=
    M.ffEquiv.symm (algebraMap (M.C.presheaf.stalk x.1) M.C.functionField g) with hG
  have hGmem : G ∈ ModularCurve.qIntegersBar ℚ (ModularCurve.modularFunctionFieldFull p) :=
    (ModularCurve.mem_qIntegersBar_iff (L := ℚ)).mpr (order_qexp_nonneg hx g)
  have hGne : G ≠ 0 := fun h => hg0 (by rw [qexp_apply, ← hG, h]; rfl)
  have hunit : IsUnit (⟨G, hGmem⟩ : ModularCurve.qIntegersBar ℚ (ModularCurve.modularFunctionFieldFull p)) :=
    (ModularCurve.isUnit_qIntegersBar_iff (L := ℚ) hGne).mpr horder
  obtain ⟨w, hw⟩ := hunit.exists_right_inv
  have hwmem : (w : ↥(ModularCurve.modularFunctionFieldFull p)) ∈ (M.placeOfPoint x).toValuationSubring.toSubring := by
    rw [hx, ModularCurve.cuspInftyFull_toValuationSubring]
    exact w.2
  rw [← M.range_stalk_eq x] at hwmem
  obtain ⟨h, hh⟩ := hwmem
  have hw' : (G : ↥(ModularCurve.modularFunctionFieldFull p)) * (w : ↥(ModularCurve.modularFunctionFieldFull p)) = 1 := by
    have := congrArg (fun z : ModularCurve.qIntegersBar ℚ (ModularCurve.modularFunctionFieldFull p) =>
      (z : ↥(ModularCurve.modularFunctionFieldFull p))) hw
    exact this
  have hh' : M.ffEquiv.symm (algebraMap (M.C.presheaf.stalk x.1) M.C.functionField h) =
      (w : ↥(ModularCurve.modularFunctionFieldFull p)) := hh
  refine isUnit_iff_exists_inv.mpr ⟨h, ?_⟩
  apply FaithfulSMul.algebraMap_injective (M.C.presheaf.stalk x.1) M.C.functionField
  apply M.ffEquiv.symm.injective
  rw [map_mul, map_mul, map_one, map_one, hh', ← hG]
  exact hw'

theorem coeff_zero_qexp_eq_zero_of_mem (hx : M.placeOfPoint x = ModularCurve.cuspInftyFull p)
    {g : M.C.presheaf.stalk x.1} (hg : g ∈ IsLocalRing.maximalIdeal (M.C.presheaf.stalk x.1)) :
    (qexp p M x g).coeff 0 = 0 := by
  by_contra h0
  have hg0 : qexp p M x g ≠ 0 := fun h => h0 (by rw [h]; rfl)
  have horder : (qexp p M x g).order = 0 :=
    le_antisymm (HahnSeries.order_le_of_coeff_ne_zero h0) (order_qexp_nonneg hx g)
  exact (IsLocalRing.mem_maximalIdeal _).mp hg (isUnit_of_order_qexp_eq_zero hx hg0 horder)

end CuspExpansion
end ModularCurve
end

theorem solution
    (p : ℕ) [NeZero p]
    (M : AlgebraicCurve.CurveModel ℚ ↥(ModularCurve.modularFunctionFieldFull p))
    (x : closedPoints M.C) (hx : M.placeOfPoint x = ModularCurve.cuspInftyFull p)
    (g : M.C.presheaf.stalk x.1)
    (hg : g ∈ IsLocalRing.maximalIdeal (M.C.presheaf.stalk x.1)) :
    (((M.ffEquiv.symm (algebraMap (M.C.presheaf.stalk x.1) M.C.functionField g) :
        ↥(ModularCurve.modularFunctionFieldFull p)) : LaurentSeries ℚ)).coeff 0 = 0 :=
  ModularCurve.CuspExpansion.coeff_zero_qexp_eq_zero_of_mem hx hg
