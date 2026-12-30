module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Matrix_isUnit_of_isUnit_map_of_le_jacobson_bot

set_option autoImplicit false

universe u v

theorem solution
    {S : Type u} [CommRing S] {n : Type v} [Fintype n] [DecidableEq n]
    (𝔫 : Ideal S) (h𝔫 : 𝔫 ≤ (⊥ : Ideal S).jacobson)
    (A : Matrix n n S) (hA : IsUnit (A.map (Ideal.Quotient.mk 𝔫))) :
    IsUnit A := by
  rw [Matrix.isUnit_iff_isUnit_det] at hA ⊢
  rw [← RingHom.mapMatrix_apply, ← RingHom.map_det] at hA

  obtain ⟨b, hb⟩ := hA.exists_right_inv
  obtain ⟨b, rfl⟩ := Ideal.Quotient.mk_surjective b
  rw [← map_mul, ← map_one (Ideal.Quotient.mk 𝔫), Ideal.Quotient.eq] at hb
  have hu : IsUnit (A.det * b) := Ideal.isUnit_of_sub_one_mem_jacobson_bot _ (h𝔫 hb)
  exact isUnit_of_mul_isUnit_left hu

end S_Matrix_isUnit_of_isUnit_map_of_le_jacobson_bot
end P2MW
end

-- merged from Theorems/Thm_Matrix_isUnit_of_isUnit_map_of_le_jacobson_bot.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v

theorem Matrix.isUnit_of_isUnit_map_of_le_jacobson_bot
    {S : Type u} [CommRing S] {n : Type v} [Fintype n] [DecidableEq n]
    (𝔫 : Ideal S) (h𝔫 : 𝔫 ≤ (⊥ : Ideal S).jacobson)
    (A : Matrix n n S) (hA : IsUnit (A.map (Ideal.Quotient.mk 𝔫))) :
    IsUnit A := by p2m_exact_reverting @_root_.P2MW.S_Matrix_isUnit_of_isUnit_map_of_le_jacobson_bot.solution

end
