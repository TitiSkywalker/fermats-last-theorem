module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_Order
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
public import Theorems.Thm_QuaternionAlgebra_norm_trd_le_one_of_forall_isUnit_of_norm_nrd_le_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_QuaternionAlgebra_norm_nrd_add_le_max_of_forall_isUnit

set_option autoImplicit false

open scoped Quaternion

namespace QuatVal

variable {p : ℕ} [Fact p.Prime] {a b : ℚ_[p]}

open QuaternionAlgebra

theorem nrd_mul (x y : ℍ[ℚ_[p], a, b]) : nrd (x * y) = nrd x * nrd y := by
  obtain ⟨x₀, x₁, x₂, x₃⟩ := x
  obtain ⟨y₀, y₁, y₂, y₃⟩ := y
  simp only [QuaternionAlgebra.mk_mul_mk, nrd_mk]
  ring

theorem nrd_add (x y : ℍ[ℚ_[p], a, b]) : nrd (x + y) = nrd x + nrd y + trd (x * star y) := by
  obtain ⟨x₀, x₁, x₂, x₃⟩ := x
  obtain ⟨y₀, y₁, y₂, y₃⟩ := y
  simp only [QuaternionAlgebra.mk_add_mk, QuaternionAlgebra.star_mk, QuaternionAlgebra.mk_mul_mk, nrd_mk, trd_mk]
  ring

theorem nrd_ne_zero_of_isUnit {x : ℍ[ℚ_[p], a, b]} (hx : IsUnit x) : nrd x ≠ 0 := by
  obtain ⟨u, rfl⟩ := hx
  intro h0
  have h1 : nrd ((u : ℍ[ℚ_[p], a, b]) * (↑u⁻¹ : ℍ[ℚ_[p], a, b])) = 1 := by rw [Units.mul_inv, nrd_one]
  rw [nrd_mul, h0, zero_mul] at h1
  exact zero_ne_one h1

theorem norm_nrd_add_le_one (hdiv : ∀ x : ℍ[ℚ_[p], a, b], x ≠ 0 → IsUnit x)
    {x y : ℍ[ℚ_[p], a, b]} (hx : ‖nrd x‖ ≤ 1) (hy : ‖nrd y‖ ≤ 1) : ‖nrd (x + y)‖ ≤ 1 := by
  have hxy : ‖nrd (x * star y)‖ ≤ 1 := by
    rw [nrd_mul, nrd_star, norm_mul]
    exact mul_le_one₀ hx (norm_nonneg _) hy
  have htrd := QuaternionAlgebra.norm_trd_le_one_of_forall_isUnit_of_norm_nrd_le_one p a b hdiv (x * star y) hxy
  rw [nrd_add]
  refine le_trans (IsUltrametricDist.norm_add_le_max _ _) (max_le (le_trans (IsUltrametricDist.norm_add_le_max _ _) (max_le hx hy)) htrd)

theorem norm_nrd_add_le_max (hdiv : ∀ x : ℍ[ℚ_[p], a, b], x ≠ 0 → IsUnit x)
    (x y : ℍ[ℚ_[p], a, b]) : ‖nrd (x + y)‖ ≤ max ‖nrd x‖ ‖nrd y‖ := by

  wlog hle : ‖nrd x‖ ≤ ‖nrd y‖ generalizing x y
  · rw [add_comm, max_comm]; exact this y x (le_of_not_ge hle)
  rw [max_eq_right hle]
  by_cases hy0 : y = 0
  · subst hy0
    rw [nrd_zero, norm_zero] at hle
    have hx0 : ‖nrd x‖ = 0 := le_antisymm hle (norm_nonneg _)
    rw [add_zero, nrd_zero, norm_zero, hx0]
  obtain ⟨u, rfl⟩ := hdiv y hy0
  have hu0 : nrd (u : ℍ[ℚ_[p], a, b]) ≠ 0 := nrd_ne_zero_of_isUnit u.isUnit
  have hnu : ‖nrd (u : ℍ[ℚ_[p], a, b])‖ ≠ 0 := norm_ne_zero_iff.mpr hu0

  have hfac : x + (u : ℍ[ℚ_[p], a, b]) = (u : ℍ[ℚ_[p], a, b]) * ((↑u⁻¹ : ℍ[ℚ_[p], a, b]) * x + 1) := by
    rw [mul_add, ← mul_assoc, Units.mul_inv, one_mul, mul_one]
  have h1 : ‖nrd ((↑u⁻¹ : ℍ[ℚ_[p], a, b]) * x)‖ ≤ 1 := by
    have hinv : nrd (↑u⁻¹ : ℍ[ℚ_[p], a, b]) * nrd (u : ℍ[ℚ_[p], a, b]) = 1 := by
      rw [← nrd_mul, Units.inv_mul, nrd_one]
    rw [nrd_mul, norm_mul]
    have : ‖nrd (↑u⁻¹ : ℍ[ℚ_[p], a, b])‖ = ‖nrd (u : ℍ[ℚ_[p], a, b])‖⁻¹ := by
      rw [← norm_inv]; congr 1; exact eq_inv_of_mul_eq_one_left hinv
    rw [this, inv_mul_le_iff₀ (lt_of_le_of_ne (norm_nonneg _) hnu.symm), mul_one]
    exact hle
  have h2 := norm_nrd_add_le_one hdiv h1 (by rw [nrd_one, norm_one])
  rw [hfac, nrd_mul, norm_mul]
  exact mul_le_of_le_one_right (norm_nonneg _) h2

end QuatVal

theorem solution
    (p : ℕ) [Fact p.Prime] (a b : ℚ_[p])
    (hdiv : ∀ x : ℍ[ℚ_[p], a, b], x ≠ 0 → IsUnit x)
    (x y : ℍ[ℚ_[p], a, b]) :
    ‖QuaternionAlgebra.nrd (x + y)‖ ≤ max ‖QuaternionAlgebra.nrd x‖ ‖QuaternionAlgebra.nrd y‖ :=
  QuatVal.norm_nrd_add_le_max hdiv x y
