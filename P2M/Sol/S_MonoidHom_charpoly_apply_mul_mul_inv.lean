module
public import Mathlib.LinearAlgebra.Charpoly.ToMatrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_MonoidHom_charpoly_apply_mul_mul_inv

theorem solution {R : Type*} {M : Type*} {G : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M] [Group G] (ρ : G →* Module.End R M) (σ τ : G) : (ρ (τ * σ * τ⁻¹)).charpoly = (ρ σ).charpoly := by
  let e : M ≃ₗ[R] M := LinearMap.GeneralLinearGroup.toLinearEquiv (ρ.toHomUnits τ)
  have he : e.conj (ρ σ) = ρ (τ * σ * τ⁻¹) := by
    rw [map_mul, map_mul]
    rfl
  rw [← he, LinearEquiv.charpoly_conj]
