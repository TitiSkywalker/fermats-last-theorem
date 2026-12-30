module

public import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
public import Mathlib.Data.Int.ModEq
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.FieldSimp
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_exists_variableChange_eq_shortModel

open WeierstrassCurve

namespace LayerESol

section E3

variable {W W' : WeierstrassCurve ℤ} {n : ℤ}

private theorem b₂_modEq_of_modEq (h₁ : W'.a₁ ≡ W.a₁ [ZMOD n]) (h₂ : W'.a₂ ≡ W.a₂ [ZMOD n]) :
    W'.b₂ ≡ W.b₂ [ZMOD n] :=
  (h₁.pow 2).add (h₂.mul_left 4)

private theorem b₄_modEq_of_modEq (h₁ : W'.a₁ ≡ W.a₁ [ZMOD n]) (h₃ : W'.a₃ ≡ W.a₃ [ZMOD n])
    (h₄ : W'.a₄ ≡ W.a₄ [ZMOD n]) : W'.b₄ ≡ W.b₄ [ZMOD n] :=
  (h₄.mul_left 2).add (h₁.mul h₃)

private theorem b₆_modEq_of_modEq (h₃ : W'.a₃ ≡ W.a₃ [ZMOD n]) (h₆ : W'.a₆ ≡ W.a₆ [ZMOD n]) :
    W'.b₆ ≡ W.b₆ [ZMOD n] :=
  (h₃.pow 2).add (h₆.mul_left 4)

private theorem b₈_modEq_of_modEq (h₁ : W'.a₁ ≡ W.a₁ [ZMOD n]) (h₂ : W'.a₂ ≡ W.a₂ [ZMOD n])
    (h₃ : W'.a₃ ≡ W.a₃ [ZMOD n]) (h₄ : W'.a₄ ≡ W.a₄ [ZMOD n]) (h₆ : W'.a₆ ≡ W.a₆ [ZMOD n]) :
    W'.b₈ ≡ W.b₈ [ZMOD n] :=
  (((((h₁.pow 2).mul h₆).add ((h₂.mul_left 4).mul h₆)).sub ((h₁.mul h₃).mul h₄)).add
    (h₂.mul (h₃.pow 2))).sub (h₄.pow 2)

end E3

section E5

theorem exists_variableChange_eq_shortModel {K : Type*} [Field K] [CharZero K]
    (W : WeierstrassCurve K) :
    ∃ C : VariableChange K, C • W = ⟨0, 0, 0, -27 * W.c₄, -54 * W.c₆⟩ := by
  haveI : Invertible (2 : K) := invertibleOfNonzero (by norm_num)
  haveI : Invertible (3 : K) := invertibleOfNonzero (by norm_num)
  obtain ⟨C₀, hC₀⟩ := W.exists_variableChange_isShortNF
  set S := C₀ • W with hS
  haveI := hC₀

  have h4 : S.a₄ = -((C₀.u : K)⁻¹) ^ 4 * W.c₄ / 48 := by
    have h := S.c₄_of_isShortNF
    rw [hS, variableChange_c₄, Units.val_inv_eq_inv_val] at h
    rw [hS]
    linear_combination h / 48
  have h6 : S.a₆ = -((C₀.u : K)⁻¹) ^ 6 * W.c₆ / 864 := by
    have h := S.c₆_of_isShortNF
    rw [hS, variableChange_c₆, Units.val_inv_eq_inv_val] at h
    rw [hS]
    linear_combination h / 864
  have h6u : (6 : K) ≠ 0 := by norm_num

  refine ⟨⟨(Units.mk0 (6 : K) h6u * C₀.u)⁻¹, 0, 0, 0⟩ * C₀, ?_⟩
  rw [mul_smul, ← hS]
  ext
  · simp [variableChange_a₁]
  · simp [variableChange_a₂]
  · simp [variableChange_a₃]
  · rw [variableChange_a₄, S.a₁_of_isShortNF, S.a₂_of_isShortNF, S.a₃_of_isShortNF, h4, inv_inv,
      Units.val_mul, Units.val_mk0]
    field_simp
    ring
  · rw [variableChange_a₆, S.a₁_of_isShortNF, S.a₂_of_isShortNF, S.a₃_of_isShortNF, h6, inv_inv,
      Units.val_mul, Units.val_mk0]
    field_simp
    ring

end E5

end LayerESol

theorem solution {K : Type*} [Field K] [CharZero K] (W : WeierstrassCurve K) : ∃ C : WeierstrassCurve.VariableChange K, C • W = ⟨0, 0, 0, -27 * W.c₄, -54 * W.c₆⟩ :=
  LayerESol.exists_variableChange_eq_shortModel W

end S_WeierstrassCurve_exists_variableChange_eq_shortModel
end P2MW
end

-- merged from Theorems/Thm_WeierstrassCurve_exists_variableChange_eq_shortModel.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.exists_variableChange_eq_shortModel {K : Type*} [Field K] [CharZero K] (W : WeierstrassCurve K) : ∃ C : WeierstrassCurve.VariableChange K, C • W = ⟨0, 0, 0, -27 * W.c₄, -54 * W.c₆⟩ := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_variableChange_eq_shortModel.solution

end
