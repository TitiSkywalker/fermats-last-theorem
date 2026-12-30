module
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_M4aHerbrand_AdeleTopologyFacts
public import Definitions.Def_AutomorphicForm_SmoothingKernel
public import Theorems.Thm_AdelicDock_isCompact_and_isOpen_localLevelOne
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_isOpen_forall_apply_mul_iotaGL_mul_eq

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace IwasawaGL3

open Matrix

section Algebra

variable {F : Type*} [Field F]

def tv (i j : Fin 3) (h : i ≠ j) (c : F) : GL (Fin 3) F where
  val := Matrix.transvection i j c
  inv := Matrix.transvection i j (-c)
  val_inv := by rw [Matrix.transvection_mul_transvection_same i j h, add_neg_cancel, Matrix.transvection_zero]
  inv_val := by rw [Matrix.transvection_mul_transvection_same i j h, neg_add_cancel, Matrix.transvection_zero]

@[scoped simp] theorem coe_tv (i j : Fin 3) (h : i ≠ j) (c : F) :
    ((tv i j h c : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) = Matrix.transvection i j c := rfl

@[scoped simp] theorem coe_inv_tv (i j : Fin 3) (h : i ≠ j) (c : F) :
    (((tv i j h c)⁻¹ : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) = Matrix.transvection i j (-c) := rfl

end Algebra

section Valued

variable {F : Type*} [Field F] {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀] (w : Valuation F Γ₀)

end Valued

section Topology

variable {F : Type*} [Field F] [TopologicalSpace F] [IsTopologicalRing F]

end Topology

end IwasawaGL3
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_isOpen_forall_apply_mul_iotaGL_mul_eq.IwasawaGL3"

namespace SmoothVectorTopology

end SmoothVectorTopology
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_isOpen_forall_apply_mul_iotaGL_mul_eq.IwasawaGL3"

namespace LanglandsTunnell
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "diagonal3 diagonal3_coe halfModulus3 torusChar3 principalSeries3 isLocallyConstant_of_mem_principalSeries3 apply_upperUnipotent3_mul_of_mem_principalSeries3 apply_diagonal3_mul_of_mem_principalSeries3 coefficientFn upperUnipotent3 upperUnipotent3_coe embedMat2 iotaGL LocalGL3"
namespace SmoothVector
p2m_open "LanglandsTunnell.CubicInduction LanglandsTunnell"

p2m_open "LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_exists_isOpen_forall_apply_mul_iotaGL_mul_eq.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_exists_isOpen_forall_apply_mul_iotaGL_mul_eq.IwasawaGL3 P2MW.S_LanglandsTunnell_CubicInduction_exists_isOpen_forall_apply_mul_iotaGL_mul_eq.SmoothVectorTopology"

variable (v : HeightOneSpectrum (𝓞 ℚ))

variable {v}

end LanglandsTunnell.CubicInduction.SmoothVector
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_isOpen_forall_apply_mul_iotaGL_mul_eq.IwasawaGL3"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_isOpen_forall_apply_mul_iotaGL_mul_eq.IwasawaGL3"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_isOpen_forall_apply_mul_iotaGL_mul_eq.IwasawaGL3"

open AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory LanglandsTunnell.TateLocal NumberField.TateGlobal UnramifiedWhittaker LanglandsTunnell.Converse

open scoped nonZeroDivisors

