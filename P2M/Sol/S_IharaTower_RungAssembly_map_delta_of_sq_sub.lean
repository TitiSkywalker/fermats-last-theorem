module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IharaTower_RungAssembly_map_delta_of_sq_sub

set_option autoImplicit false

theorem solution {𝒪 : Type} [CommRing 𝒪] {T : Type} [CommRing T] [Algebra 𝒪 T]
    (πT : T →ₐ[𝒪] 𝒪) (a t Δ : T) (p nu nl nq n1 : ℕ)
    (hnu : nu = 1) (hnl : nl = 1) (hnq : nq = p + 1) (hn1 : n1 = p + 1)
    (hαq : a * a - t * a + algebraMap 𝒪 T (p : 𝒪) = 0)
    (hΔ : Δ = a ^ 2 * (algebraMap 𝒪 T (nu : 𝒪) * t) - a * (algebraMap 𝒪 T (nq : 𝒪) + algebraMap 𝒪 T (n1 : 𝒪))
        + algebraMap 𝒪 T (nl : 𝒪) * t) :
    πT Δ = (πT a - πT (t - a)) * (πT a ^ 2 - 1) := by
  subst hnu hnl hnq hn1 hΔ
  have hab : πT a * πT (t - a) = p := by
    have h := congrArg πT hαq
    simp only [map_add, map_sub, map_mul, map_zero, Algebra.algebraMap_self, AlgHom.commutes] at h
    rw [map_sub]
    linear_combination -h
  simp only [map_sub, map_mul, map_add, map_pow, AlgHom.commutes, map_natCast, Nat.cast_add, map_one] at hab ⊢
  linear_combination (2 * πT a) * hab

end S_IharaTower_RungAssembly_map_delta_of_sq_sub
end P2MW
end

-- merged from Theorems/Thm_IharaTower_RungAssembly_map_delta_of_sq_sub.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem IharaTower.RungAssembly.map_delta_of_sq_sub {𝒪 : Type} [CommRing 𝒪] {T : Type} [CommRing T] [Algebra 𝒪 T]
    (πT : T →ₐ[𝒪] 𝒪) (a t Δ : T) (p nu nl nq n1 : ℕ)
    (hnu : nu = 1) (hnl : nl = 1) (hnq : nq = p + 1) (hn1 : n1 = p + 1)
    (hαq : a * a - t * a + algebraMap 𝒪 T (p : 𝒪) = 0)
    (hΔ : Δ = a ^ 2 * (algebraMap 𝒪 T (nu : 𝒪) * t) - a * (algebraMap 𝒪 T (nq : 𝒪) + algebraMap 𝒪 T (n1 : 𝒪))
        + algebraMap 𝒪 T (nl : 𝒪) * t) :
    πT Δ = (πT a - πT (t - a)) * (πT a ^ 2 - 1) := by p2m_exact_reverting @_root_.P2MW.S_IharaTower_RungAssembly_map_delta_of_sq_sub.solution

end
