module

public import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
public import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
public import Mathlib.RingTheory.LaurentSeries
public import Theorems.Thm_ModularForm_exists_degeneracy_Gamma0
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularForm_exists_gamma0_qExpansion_div_eq_E4_cube_div_discriminant

open UpperHalfPlane
open scoped MatrixGroups

namespace SolJJ0Aux

private theorem gamma0_one_eq_top : CongruenceSubgroup.Gamma0 1 = ⊤ := by
  ext A
  simp [eq_iff_true_of_subsingleton]

private theorem gamma0_one_coe :
    ((CongruenceSubgroup.Gamma0 1 : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) = 𝒮ℒ := by
  simp [gamma0_one_eq_top, MonoidHom.range_eq_map]

private theorem heckeDiagMatrix_one : ModularForm.heckeDiagMatrix 1 = 1 := by
  apply Units.ext
  simp [Matrix.one_fin_two]

private noncomputable def e4cube : ModularForm (CongruenceSubgroup.Gamma0 1) 12 :=
  ModularForm.mcast (by norm_num) (ModularForm.E₄.pow 3) gamma0_one_coe

private noncomputable def delta1 : ModularForm (CongruenceSubgroup.Gamma0 1) 12 :=
  ModularForm.mcast rfl (CuspForm.toModularFormₗ CuspForm.discriminant) gamma0_one_coe

private theorem coe_e4cube : ⇑e4cube = ⇑(ModularForm.E₄.pow 3) := rfl

private theorem coe_delta1 : ⇑delta1 = ModularForm.discriminant := rfl

end SolJJ0Aux

theorem solution (ℓ : ℕ) [NeZero ℓ] : ∃ G H : ModularForm (CongruenceSubgroup.Gamma0 ℓ) 12,
    H ≠ 0 ∧ ((qExpansion 1 (G : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ) /
      ((qExpansion 1 (H : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ) =
    (((qExpansion 1 (ModularForm.E₄ : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ) ^ 3 /
      ((qExpansion 1 (ModularForm.discriminant : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ)) := by
  obtain ⟨G, hG⟩ := ModularForm.exists_degeneracy_Gamma0
    (show 1 * 1 ∣ ℓ by simp) SolJJ0Aux.e4cube
  obtain ⟨H, hH⟩ := ModularForm.exists_degeneracy_Gamma0
    (show 1 * 1 ∣ ℓ by simp) SolJJ0Aux.delta1
  have hGfun : ⇑G = ⇑(ModularForm.E₄.pow 3) := by
    rw [hG, SolJJ0Aux.heckeDiagMatrix_one]
    funext τ
    rw [one_smul]
    rfl
  have hHfun : ⇑H = ModularForm.discriminant := by
    rw [hH, SolJJ0Aux.heckeDiagMatrix_one]
    funext τ
    rw [one_smul]
    rfl
  refine ⟨G, H, ?_, ?_⟩
  · intro h0
    refine ModularForm.discriminant_ne_zero UpperHalfPlane.I ?_
    rw [← hHfun, h0]
    simp
  · have hqG : qExpansion 1 (G : ℍ → ℂ) = (qExpansion 1 (ModularForm.E₄ : ℍ → ℂ)) ^ 3 := by
      rw [hGfun]
      exact ModularForm.qExpansion_pow one_pos one_mem_strictPeriods_SL ModularForm.E₄ 3
    have hqH : qExpansion 1 (H : ℍ → ℂ) = qExpansion 1 (ModularForm.discriminant : ℍ → ℂ) := by
      rw [hHfun]
    rw [hqG, hqH, PowerSeries.coe_pow]

end S_ModularForm_exists_gamma0_qExpansion_div_eq_E4_cube_div_discriminant
end P2MW
end

-- merged from Theorems/Thm_ModularForm_exists_gamma0_qExpansion_div_eq_E4_cube_div_discriminant.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

open UpperHalfPlane
theorem ModularForm.exists_gamma0_qExpansion_div_eq_E4_cube_div_discriminant (ℓ : ℕ) [NeZero ℓ] : ∃ G H : ModularForm (CongruenceSubgroup.Gamma0 ℓ) 12, H ≠ 0 ∧ ((qExpansion 1 (G : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ) / ((qExpansion 1 (H : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ) = (((qExpansion 1 (ModularForm.E₄ : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ) ^ 3 / ((qExpansion 1 (ModularForm.discriminant : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ)) := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_exists_gamma0_qExpansion_div_eq_E4_cube_div_discriminant.solution

end
