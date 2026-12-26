module
public import Definitions.Def_GaloisRep_LocalConditions
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GaloisRepAdic_detIsCyclotomic_baseChangeAlong

open scoped TensorProduct

namespace GaloisRepAdic
p2m_export "GaloisRepAdic" "DetIsCyclotomic IsOrdinaryAt IsUnipotentOnInertiaAt IsUnramifiedAt det baseChangeAlong Equiv IsEquiv ρ V"
namespace LCSol
p2m_open "GaloisRepAdic"

variable {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]

theorem det_apply_baseChangeAlong (φ : A →+* B) (hφ : IsLocalHom φ) (ρ : GaloisRepAdic A)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    LinearMap.det ((ρ.baseChangeAlong φ hφ).ρ σ) = φ (LinearMap.det (ρ.ρ σ)) := by
  letI : Algebra A B := φ.toAlgebra
  show LinearMap.det ((ρ.ρ σ).baseChange B) = algebraMap A B (LinearMap.det (ρ.ρ σ))
  exact LinearMap.det_baseChange (ρ.ρ σ)

theorem detIsCyclotomic_baseChangeAlong (φ : A →+* B) (hφ : IsLocalHom φ) (ρ : GaloisRepAdic A)
    {p : ℕ} (h : ρ.DetIsCyclotomic p) : (ρ.baseChangeAlong φ hφ).DetIsCyclotomic p := by
  refine ⟨?_, fun n σ a hσ => ?_⟩
  · have hp : φ (p : A) ∈ IsLocalRing.maximalIdeal B := map_nonunit φ (p : A) h.1
    rwa [map_natCast] at hp
  · rw [det_apply_baseChangeAlong, Ideal.mem_span_singleton]
    have hdvd := map_dvd φ (Ideal.mem_span_singleton.mp (h.2 n σ a hσ))
    rwa [map_natCast, map_sub, map_natCast] at hdvd

end GaloisRepAdic.LCSol

theorem solution
    {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]
    (φ : A →+* B) (hφ : IsLocalHom φ) (ρ : GaloisRepAdic A)
    {p : ℕ} (h : ρ.DetIsCyclotomic p) : (ρ.baseChangeAlong φ hφ).DetIsCyclotomic p :=
  GaloisRepAdic.LCSol.detIsCyclotomic_baseChangeAlong φ hφ ρ h

