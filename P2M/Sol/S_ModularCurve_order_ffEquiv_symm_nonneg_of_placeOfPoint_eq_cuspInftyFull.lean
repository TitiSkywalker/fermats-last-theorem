module
public import Definitions.Def_ModularCurve_QAdicPlace
public import Definitions.Def_AlgebraicCurve_CurveModel
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_order_ffEquiv_symm_nonneg_of_placeOfPoint_eq_cuspInftyFull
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

variable {p M x}

theorem order_qexp_nonneg (hx : M.placeOfPoint x = ModularCurve.cuspInftyFull p) (g : M.C.presheaf.stalk x.1) :
    0 ≤ (qexp p M x g).order := by
  have hmem : M.ffEquiv.symm (algebraMap (M.C.presheaf.stalk x.1) M.C.functionField g) ∈
      (M.placeOfPoint x).toValuationSubring.toSubring := by
    rw [← M.range_stalk_eq x]
    exact ⟨g, rfl⟩
  rw [hx, ModularCurve.cuspInftyFull_toValuationSubring] at hmem
  exact (ModularCurve.mem_qIntegersBar_iff (L := ℚ) (F := ModularCurve.modularFunctionFieldFull p)).mp hmem

end CuspExpansion
end ModularCurve
end

theorem solution
    (p : ℕ) [NeZero p]
    (M : AlgebraicCurve.CurveModel ℚ ↥(ModularCurve.modularFunctionFieldFull p))
    (x : closedPoints M.C) (hx : M.placeOfPoint x = ModularCurve.cuspInftyFull p)
    (g : M.C.presheaf.stalk x.1) :
    0 ≤ (((M.ffEquiv.symm (algebraMap (M.C.presheaf.stalk x.1) M.C.functionField g) :
        ↥(ModularCurve.modularFunctionFieldFull p)) : LaurentSeries ℚ)).order :=
  ModularCurve.CuspExpansion.order_qexp_nonneg hx g
