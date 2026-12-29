module
public import Mathlib
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_ellipticNet_four

set_option autoImplicit false

open Polynomial

local macro "eval_simp" : tactic =>
  `(tactic| simp only [eval_C, eval_X, eval_neg, eval_add, eval_sub, eval_mul, eval_pow,
    eval_ofNat, eval_zero, eval_one, evalEval])

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "Affine preΨ'_one preΨ'_even ΨSq_ofNat preΨ'_four b_relation preΨ'_two Φ_ofNat Ψ₃ b₂ ΨSq_three Ψ₂Sq preΨ'_odd preΨ₄ Φ_four preΨ' ΨSq ΨSq_four b₆ b₈ preΨ'_three b₄ Φ_three"
p2m_open "WeierstrassCurve"

variable {R : Type*} [CommRing R] (W : WeierstrassCurve R)

private lemma _root_.WeierstrassCurve.preΨ'_five_eq : W.preΨ' 5 = W.preΨ₄ * W.Ψ₂Sq ^ 2 - W.Ψ₃ ^ 3 := by
  rw [show (5 : ℕ) = 2 * (0 + 2) + 1 by rfl, preΨ'_odd]
  simp

p2m_export "WeierstrassCurve" "preΨ'_five_eq"
private lemma _root_.WeierstrassCurve.preΨ'_six_eq :
    W.preΨ' 6 = W.Ψ₃ * (W.preΨ₄ * W.Ψ₂Sq ^ 2 - W.Ψ₃ ^ 3 - W.preΨ₄ ^ 2) := by
  rw [show (6 : ℕ) = 2 * (0 + 3) by rfl, preΨ'_even]
  simp only [Nat.reduceAdd, preΨ'_one, preΨ'_two, preΨ'_three, preΨ'_four, W.preΨ'_five_eq,
    one_pow, one_mul]
  ring

p2m_export "WeierstrassCurve" "preΨ'_six_eq"
private lemma _root_.WeierstrassCurve.ΨSq_five_eq : W.ΨSq 5 = (W.preΨ₄ * W.Ψ₂Sq ^ 2 - W.Ψ₃ ^ 3) ^ 2 := by
  rw [show (5 : ℤ) = ((5 : ℕ) : ℤ) by rfl, ΨSq_ofNat, W.preΨ'_five_eq,
    if_neg (by decide : ¬Even (5 : ℕ)), mul_one]

p2m_export "WeierstrassCurve" "ΨSq_five_eq"
private lemma _root_.WeierstrassCurve.Φ_five_eq :
    W.Φ 5 = X * (W.preΨ₄ * W.Ψ₂Sq ^ 2 - W.Ψ₃ ^ 3) ^ 2 -
      W.Ψ₃ * (W.preΨ₄ * W.Ψ₂Sq ^ 2 - W.Ψ₃ ^ 3 - W.preΨ₄ ^ 2) * W.preΨ₄ * W.Ψ₂Sq := by
  rw [show (5 : ℤ) = ((4 : ℕ) + 1 : ℤ) by rfl, Φ_ofNat, show (4 : ℕ) + 1 = 5 by rfl,
    show (4 : ℕ) + 2 = 6 by rfl, if_pos (by decide : Even (4 : ℕ)),
    if_pos (by decide : Even (4 : ℕ)), preΨ'_four, W.preΨ'_five_eq, W.preΨ'_six_eq]
  ring

p2m_export "WeierstrassCurve" "Φ_five_eq"
end WeierstrassCurve

p2m_open "WeierstrassCurve P2MW.S_WeierstrassCurve_ellipticNet_four.WeierstrassCurve"

