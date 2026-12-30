module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Matrix_exists_natCard_eq_pow_two_mul_of_module_zmod

set_option autoImplicit false

open scoped Quaternion

namespace ASM21
namespace M2

variable {ℓ : ℕ}

def e (ℓ : ℕ) : Matrix (Fin 2) (Fin 2) (ZMod ℓ) := !![1, 0; 0, 0]

def f (ℓ : ℕ) : Matrix (Fin 2) (Fin 2) (ZMod ℓ) := !![0, 0; 0, 1]

def w (ℓ : ℕ) : Matrix (Fin 2) (Fin 2) (ZMod ℓ) := !![0, 1; 1, 0]

theorem e_add_f : e ℓ + f ℓ = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [e, f]
theorem e_mul_e : e ℓ * e ℓ = e ℓ := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [e, Matrix.mul_apply]
theorem f_mul_e : f ℓ * e ℓ = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [e, f, Matrix.mul_apply]
theorem w_mul_w : w ℓ * w ℓ = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [w, Matrix.mul_apply, Fin.sum_univ_two]
theorem e_mul_w : e ℓ * w ℓ = w ℓ * f ℓ := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [w, e, f, Matrix.mul_apply, Fin.sum_univ_two]

end ASM21.M2

namespace ASM21
namespace M2

section module
variable {ℓ : ℕ} (V : Type) [AddCommGroup V] [Module (Matrix (Fin 2) (Fin 2) (ZMod ℓ)) V]

private def sc (c : ZMod ℓ) (v : V) : V := (algebraMap (ZMod ℓ) (Matrix (Fin 2) (Fin 2) (ZMod ℓ)) c) • v

theorem e_add_f_smul (v : V) : e ℓ • v + f ℓ • v = v := by rw [← add_smul, e_add_f, one_smul]
theorem e_e (v : V) : e ℓ • (e ℓ • v) = e ℓ • v := by rw [← mul_smul, e_mul_e]
theorem f_e (v : V) : f ℓ • (e ℓ • v) = 0 := by rw [← mul_smul, f_mul_e, zero_smul]
theorem w_w (v : V) : w ℓ • (w ℓ • v) = v := by rw [← mul_smul, w_mul_w, one_smul]
theorem e_w (v : V) : e ℓ • (w ℓ • v) = w ℓ • (f ℓ • v) := by rw [← mul_smul, e_mul_w, mul_smul]

theorem e_w_of_e {v : V} (hv : e ℓ • v = v) : e ℓ • (w ℓ • v) = 0 := by
  rw [e_w, ← hv, f_e, smul_zero]
def split : V ≃ {v : V // e ℓ • v = v} × {v : V // e ℓ • v = v} where
  toFun v := (⟨e ℓ • v, e_e V v⟩, ⟨e ℓ • (w ℓ • v), e_e V _⟩)
  invFun p := (p.1 : V) + w ℓ • (p.2 : V)
  left_inv v := by
    show e ℓ • v + w ℓ • (e ℓ • (w ℓ • v)) = v
    rw [e_w, w_w, e_add_f_smul]
  right_inv p := by
    obtain ⟨⟨x, hx⟩, ⟨y, hy⟩⟩ := p
    simp only [Prod.mk.injEq, Subtype.mk.injEq]
    refine ⟨?_, ?_⟩
    · rw [smul_add, hx, e_w_of_e V hy, add_zero]
    · rw [smul_add, smul_add, e_w_of_e V hx, zero_add, w_w, hy]

end module

end ASM21.M2

namespace ASM21
namespace M2A
open ASM21.M2

variable {ℓ : ℕ}

theorem exists_natCard_eq_pow (ℓ : ℕ) [Fact ℓ.Prime] (W : Type) [AddCommGroup W] [Finite W] (hW : ∀ w : W, ℓ • w = 0) :
    ∃ n : ℕ, Nat.card W = ℓ ^ n := by
  have hp : IsPGroup ℓ (Multiplicative W) := by
    intro g
    refine ⟨1, ?_⟩
    rw [pow_one]
    change Multiplicative.ofAdd ((ℓ : ℕ) • Multiplicative.toAdd g) = Multiplicative.ofAdd 0
    rw [hW]
  obtain ⟨n, hn⟩ := IsPGroup.iff_card.1 hp
  exact ⟨n, by rw [← hn]; exact Nat.card_congr Multiplicative.ofAdd⟩

variable (V : Type) [AddCommGroup V] [Module (Matrix (Fin 2) (Fin 2) (ZMod ℓ)) V]

def eFixed : AddSubgroup V where
  carrier := {v | e ℓ • v = v}
  zero_mem' := smul_zero _
  add_mem' := by intro u v hu hv; show e ℓ • (u + v) = u + v; rw [smul_add, hu, hv]
  neg_mem' := by intro v hv; show e ℓ • (-v) = -v; rw [smul_neg, hv]

theorem nsmul_eq_zero [Fact ℓ.Prime] (v : V) : ℓ • v = 0 := by
  have h : ((ℓ : ℕ) : Matrix (Fin 2) (Fin 2) (ZMod ℓ)) = 0 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp
  rw [← Nat.cast_smul_eq_nsmul (Matrix (Fin 2) (Fin 2) (ZMod ℓ)) ℓ v, h, zero_smul]

theorem main [Fact ℓ.Prime] [Finite V] : ∃ k : ℕ, Nat.card V = ℓ ^ (2 * k) := by
  classical
  have hsplit : Nat.card V = Nat.card (eFixed V (ℓ := ℓ)) * Nat.card (eFixed V (ℓ := ℓ)) := by
    rw [Nat.card_congr (split V (ℓ := ℓ)), Nat.card_prod]; rfl
  haveI : Finite (eFixed V (ℓ := ℓ)) := inferInstance
  obtain ⟨j, hj⟩ := exists_natCard_eq_pow ℓ (eFixed V (ℓ := ℓ)) (fun w => by
    apply Subtype.ext
    show ((ℓ • w : eFixed V (ℓ := ℓ)) : V) = 0
    rw [AddSubgroup.coe_nsmul]; exact nsmul_eq_zero V (w : V))
  exact ⟨j, by rw [hsplit, hj, ← pow_add, two_mul]⟩

end ASM21.M2A

theorem solution
    (ℓ : ℕ) [Fact ℓ.Prime] (V : Type) [AddCommGroup V] [Module (Matrix (Fin 2) (Fin 2) (ZMod ℓ)) V] [Finite V] :
    ∃ k : ℕ, Nat.card V = ℓ ^ (2 * k) := by
  exact ASM21.M2A.main V

end S_Matrix_exists_natCard_eq_pow_two_mul_of_module_zmod
end P2MW
end

-- merged from Theorems/Thm_Matrix_exists_natCard_eq_pow_two_mul_of_module_zmod.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Quaternion

theorem Matrix.exists_natCard_eq_pow_two_mul_of_module_zmod
    (ℓ : ℕ) [Fact ℓ.Prime] (V : Type) [AddCommGroup V] [Module (Matrix (Fin 2) (Fin 2) (ZMod ℓ)) V] [Finite V] :
    ∃ k : ℕ, Nat.card V = ℓ ^ (2 * k) := by p2m_exact_reverting @_root_.P2MW.S_Matrix_exists_natCard_eq_pow_two_mul_of_module_zmod.solution

end
