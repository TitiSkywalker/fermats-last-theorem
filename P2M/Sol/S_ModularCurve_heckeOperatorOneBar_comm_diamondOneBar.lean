module
public import Mathlib
public import Definitions.Def_ModularCurve_X1HeckeModule
public import Theorems.Thm_ModularCurve_exists_algEquiv_intertwinesAlong_diamondAutBar
public import P2M.Sol.S_ModularCurve_exists_mvPolynomial_mul_aeval_fricke_eq_of_qExpansion_coeff_mem
public import P2M.Sol.S_ModularCurve_exists_ratCast_qExpansion_slash_of_mem_Gamma0
public import P2M.Sol.S_PowerSeries_mem_range_map_of_monic_of_mul_mem_range
public import P2M.Sol.S_WLight_exists_monicRel_j_K_of_mdifferentiable_frickeQuotient
public import Theorems.Thm_ModularCurve_exists_algEquiv_laurentBaseChange_cover
public import Theorems.Thm_AlgebraicCurve_SemilinearAut_pic0_correspondence_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_heckeOperatorOneBar_comm_diamondOneBar
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

open AlgebraicCurve AlgebraicCurve.SemilinearAut ModularCurve

theorem solution (M : ℕ) [NeZero M] (ℓ : Nat.Primes) (d : ℕ) :
    ModularCurve.heckeOperatorOneBar M ℓ * ModularCurve.diamondOneBar M d =
      ModularCurve.diamondOneBar M d * ModularCurve.heckeOperatorOneBar M ℓ := by
  haveI hℓ : NeZero (ℓ : ℕ) := ⟨ℓ.2.ne_zero⟩
  apply LinearMap.ext
  intro x
  simp only [Module.End.mul_apply, heckeOperatorOneBar_apply]
  by_cases h : HeckeInputsOneAlong (AlgebraicClosure ℚ) M ℓ
  · obtain ⟨h0, hα, hβ, hP, hfin, hFI, hN⟩ := h
    rw [heckeOperatorOneAlong_eq h0 hα hβ hFI hfin hN]
    obtain ⟨τ, hτα, hτβ⟩ := exists_algEquiv_intertwinesAlong_diamondAutBar M ℓ d
    exact SemilinearAut.pic0_correspondence_smul (heckeBetaOneBar (AlgebraicClosure ℚ) M ℓ)
      (heckeAlphaOneBar (AlgebraicClosure ℚ) M ℓ) hβ hα hFI hfin hN hτβ hτα x
  · rw [heckeOperatorOneAlong_of_not h]
    simp
