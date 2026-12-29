module
public import Definitions.Def_GaloisRep_LocalConditions
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GaloisRepAdic_isUnipotentOnInertiaAt_baseChangeAlong

open scoped TensorProduct

namespace GaloisRepAdic
p2m_export "GaloisRepAdic" "DetIsCyclotomic IsOrdinaryAt IsUnipotentOnInertiaAt IsUnramifiedAt det baseChangeAlong Equiv IsEquiv ρ V"
namespace LCSol
p2m_open "GaloisRepAdic"

variable {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]

theorem charpoly_apply_baseChangeAlong (φ : A →+* B) (hφ : IsLocalHom φ) (ρ : GaloisRepAdic A)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    ((ρ.baseChangeAlong φ hφ).ρ σ).charpoly = (ρ.ρ σ).charpoly.map φ := by
  letI : Algebra A B := φ.toAlgebra
  show ((ρ.ρ σ).baseChange B).charpoly = (ρ.ρ σ).charpoly.map (algebraMap A B)
  exact LinearMap.charpoly_baseChange (ρ.ρ σ) B

theorem isUnipotentOnInertiaAt_baseChangeAlong (φ : A →+* B) (hφ : IsLocalHom φ)
    (ρ : GaloisRepAdic A) {q : ℕ} (h : ρ.IsUnipotentOnInertiaAt q) :
    (ρ.baseChangeAlong φ hφ).IsUnipotentOnInertiaAt q := by
  intro P hP σ hσ
  rw [charpoly_apply_baseChangeAlong, h P hP σ hσ, Polynomial.map_pow, Polynomial.map_sub,
    Polynomial.map_X, Polynomial.map_one]

end GaloisRepAdic.LCSol

theorem solution
    {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]
    (φ : A →+* B) (hφ : IsLocalHom φ)
    (ρ : GaloisRepAdic A) {q : ℕ} (h : ρ.IsUnipotentOnInertiaAt q) :
    (ρ.baseChangeAlong φ hφ).IsUnipotentOnInertiaAt q :=
  GaloisRepAdic.LCSol.isUnipotentOnInertiaAt_baseChangeAlong φ hφ ρ h

