module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_isIcoSymmetry_icoT

open RubinSilverberg

theorem solution {K : Type*} [Field K] [CharZero K] : IsIcoSymmetry (icoT : Matrix (Fin 2) (Fin 2) K) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp [icoT]
  · intro n d; simp [icoT, kleinVHom]; ring
  · intro n d; simp [icoT, kleinHHom]; ring
  · intro n d; simp [icoT, kleinTHom]; ring
  · intro u hV hden
    have hu : u ≠ 0 := by
      rintro rfl; apply hV; simp [kleinV]
    have hf : u ^ 10 + 11 * u ^ 5 - 1 ≠ 0 := by
      intro h; apply hV; simp [kleinV, h]
    have hm : moeb (icoT : Matrix (Fin 2) (Fin 2) K) u = -u⁻¹ := by
      simp [moeb, icoT]
    have hd : moebDen (icoT : Matrix (Fin 2) (Fin 2) K) u = -u := by
      simp [moebDen, icoT]
    have hT : kleinT (-u⁻¹) = kleinT u / u ^ 30 := by
      unfold kleinT; field_simp; ring
    have hfi : (-u⁻¹) ^ 10 + 11 * (-u⁻¹) ^ 5 - 1 = -(u ^ 10 + 11 * u ^ 5 - 1) / u ^ 10 := by
      field_simp; ring
    have hG : 57 * (-u⁻¹) ^ 15 - 247 * (-u⁻¹) ^ 10 - 171 * (-u⁻¹) ^ 5 - 1
        = -(u ^ 15 - 171 * u ^ 10 + 247 * u ^ 5 + 57) / u ^ 15 := by
      field_simp; ring
    have hΓ : (-u⁻¹) ^ 15 - 171 * (-u⁻¹) ^ 10 + 247 * (-u⁻¹) ^ 5 + 57
        = (57 * u ^ 15 - 247 * u ^ 10 - 171 * u ^ 5 - 1) / u ^ 15 := by
      field_simp; ring
    rw [hm, hd]
    simp only [icoT, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_fin_one]
    unfold rsBeta rsGamma
    rw [hT, hfi, hG, hΓ]
    constructor
    · field_simp
      ring
    · field_simp
      ring
