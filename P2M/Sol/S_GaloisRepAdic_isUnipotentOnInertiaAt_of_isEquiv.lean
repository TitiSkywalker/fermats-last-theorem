module
public import Definitions.Def_GaloisRep_LocalConditions
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GaloisRepAdic_isUnipotentOnInertiaAt_of_isEquiv

open scoped TensorProduct

namespace GaloisRepAdic
p2m_export "GaloisRepAdic" "DetIsCyclotomic IsOrdinaryAt IsUnipotentOnInertiaAt IsUnramifiedAt det baseChangeAlong Equiv IsEquiv ρ V"
namespace LCSol
p2m_open "GaloisRepAdic"

variable {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]

theorem Equiv.eq_conj {ρ₁ ρ₂ : GaloisRepAdic A} (e : Equiv ρ₁ ρ₂)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    ρ₂.ρ σ = e.toLinearEquiv.conj (ρ₁.ρ σ) := by
  refine LinearMap.ext fun y => ?_
  rw [LinearEquiv.conj_apply_apply, e.map_apply, LinearEquiv.apply_symm_apply]

theorem Equiv.charpoly_apply_eq {ρ₁ ρ₂ : GaloisRepAdic A} (e : Equiv ρ₁ ρ₂)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    (ρ₂.ρ σ).charpoly = (ρ₁.ρ σ).charpoly := by
  rw [Equiv.eq_conj e σ, LinearEquiv.charpoly_conj]

theorem isUnipotentOnInertiaAt_of_isEquiv {ρ₁ ρ₂ : GaloisRepAdic A} (e : ρ₁.IsEquiv ρ₂) {q : ℕ}
    (h : ρ₁.IsUnipotentOnInertiaAt q) : ρ₂.IsUnipotentOnInertiaAt q := by
  obtain ⟨e⟩ := e
  intro P hP σ hσ
  rw [Equiv.charpoly_apply_eq e σ]
  exact h P hP σ hσ

end GaloisRepAdic.LCSol

theorem solution
    {A : Type} [CommRing A] [IsLocalRing A]
    {ρ₁ ρ₂ : GaloisRepAdic A} (e : ρ₁.IsEquiv ρ₂) {q : ℕ}
    (h : ρ₁.IsUnipotentOnInertiaAt q) : ρ₂.IsUnipotentOnInertiaAt q :=
  GaloisRepAdic.LCSol.isUnipotentOnInertiaAt_of_isEquiv e h

