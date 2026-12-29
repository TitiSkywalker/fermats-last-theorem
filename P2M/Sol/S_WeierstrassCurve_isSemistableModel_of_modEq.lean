module
public import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
public import Mathlib.Data.Int.ModEq
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.FieldSimp
public import Definitions.Def_FLTPrelim_Modularity
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_isSemistableModel_of_modEq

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

theorem c4_modEq_of_modEq (h₁ : W'.a₁ ≡ W.a₁ [ZMOD n]) (h₂ : W'.a₂ ≡ W.a₂ [ZMOD n])
    (h₃ : W'.a₃ ≡ W.a₃ [ZMOD n]) (h₄ : W'.a₄ ≡ W.a₄ [ZMOD n]) :
    W'.c₄ ≡ W.c₄ [ZMOD n] :=
  ((b₂_modEq_of_modEq h₁ h₂).pow 2).sub ((b₄_modEq_of_modEq h₁ h₃ h₄).mul_left 24)

theorem Delta_modEq_of_modEq (h₁ : W'.a₁ ≡ W.a₁ [ZMOD n]) (h₂ : W'.a₂ ≡ W.a₂ [ZMOD n])
    (h₃ : W'.a₃ ≡ W.a₃ [ZMOD n]) (h₄ : W'.a₄ ≡ W.a₄ [ZMOD n]) (h₆ : W'.a₆ ≡ W.a₆ [ZMOD n]) :
    W'.Δ ≡ W.Δ [ZMOD n] :=
  have hb₂ := b₂_modEq_of_modEq h₁ h₂
  have hb₄ := b₄_modEq_of_modEq h₁ h₃ h₄
  have hb₆ := b₆_modEq_of_modEq h₃ h₆
  have hb₈ := b₈_modEq_of_modEq h₁ h₂ h₃ h₄ h₆
  ((((hb₂.pow 2).neg.mul hb₈).sub ((hb₄.pow 3).mul_left 8)).sub ((hb₆.pow 2).mul_left 27)).add
    (((hb₂.mul_left 9).mul hb₄).mul hb₆)

theorem not_dvd_c4_of_dvd_Delta_iff_of_modEq {p : ℤ} (h₁ : W'.a₁ ≡ W.a₁ [ZMOD p])
    (h₂ : W'.a₂ ≡ W.a₂ [ZMOD p]) (h₃ : W'.a₃ ≡ W.a₃ [ZMOD p]) (h₄ : W'.a₄ ≡ W.a₄ [ZMOD p])
    (h₆ : W'.a₆ ≡ W.a₆ [ZMOD p]) :
    (p ∣ W'.Δ → ¬ p ∣ W'.c₄) ↔ (p ∣ W.Δ → ¬ p ∣ W.c₄) := by
  rw [(Delta_modEq_of_modEq h₁ h₂ h₃ h₄ h₆).dvd_iff, (c4_modEq_of_modEq h₁ h₂ h₃ h₄).dvd_iff]

end E3

section E5

end E5

theorem isSemistableModel_of_modEq {W W' : WeierstrassCurve ℤ} {n : ℤ} (hW : W.IsSemistableModel)
    (h₁ : W'.a₁ ≡ W.a₁ [ZMOD n]) (h₂ : W'.a₂ ≡ W.a₂ [ZMOD n]) (h₃ : W'.a₃ ≡ W.a₃ [ZMOD n])
    (h₄ : W'.a₄ ≡ W.a₄ [ZMOD n]) (h₆ : W'.a₆ ≡ W.a₆ [ZMOD n])
    (haway : ∀ p : ℕ, p.Prime → ¬ (p : ℤ) ∣ n → (p : ℤ) ∣ W'.c₄ → ¬ (p : ℤ) ∣ W'.c₆) :
    W'.IsSemistableModel := by
  intro p hp hpΔ hpc₄
  by_cases hpn : (p : ℤ) ∣ n
  · have key := (not_dvd_c4_of_dvd_Delta_iff_of_modEq (h₁.of_dvd hpn) (h₂.of_dvd hpn) (h₃.of_dvd hpn)
      (h₄.of_dvd hpn) (h₆.of_dvd hpn)).mpr (hW p hp)
    exact key hpΔ hpc₄
  · have hpZ : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hp
    refine haway p hp hpn hpc₄ (hpZ.dvd_of_dvd_pow (n := 2) ?_)
    have hrel := W'.c_relation
    rw [show W'.c₆ ^ 2 = W'.c₄ ^ 3 - 1728 * W'.Δ by linear_combination hrel]
    exact dvd_sub (dvd_pow hpc₄ three_ne_zero) (hpΔ.mul_left 1728)

end LayerESol

theorem solution {W W' : WeierstrassCurve ℤ} {n : ℤ} (hW : W.IsSemistableModel) (h₁ : W'.a₁ ≡ W.a₁ [ZMOD n]) (h₂ : W'.a₂ ≡ W.a₂ [ZMOD n]) (h₃ : W'.a₃ ≡ W.a₃ [ZMOD n]) (h₄ : W'.a₄ ≡ W.a₄ [ZMOD n]) (h₆ : W'.a₆ ≡ W.a₆ [ZMOD n]) (haway : ∀ p : ℕ, p.Prime → ¬ (p : ℤ) ∣ n → (p : ℤ) ∣ W'.c₄ → ¬ (p : ℤ) ∣ W'.c₆) : W'.IsSemistableModel :=
  LayerESol.isSemistableModel_of_modEq hW h₁ h₂ h₃ h₄ h₆ haway
