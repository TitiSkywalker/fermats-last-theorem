module
public import Definitions.Def_GaloisRep_LocalConditions
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GaloisRepAdic_isOrdinaryAt_of_isEquiv

open scoped TensorProduct

namespace GaloisRepAdic
p2m_export "GaloisRepAdic" "DetIsCyclotomic IsOrdinaryAt IsUnipotentOnInertiaAt IsUnramifiedAt det baseChangeAlong Equiv IsEquiv ρ V"
namespace LCSol
p2m_open "GaloisRepAdic"

variable {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]

theorem isOrdinaryAt_of_isEquiv {ρ₁ ρ₂ : GaloisRepAdic A} (e : ρ₁.IsEquiv ρ₂) {p : ℕ}
    (h : ρ₁.IsOrdinaryAt p) : ρ₂.IsOrdinaryAt p := by
  obtain ⟨e⟩ := e
  intro P hP
  obtain ⟨L, ⟨b, hL⟩, hstab, hinert⟩ := h P hP
  refine ⟨L.map (e.toLinearEquiv : ρ₁.V →ₗ[A] ρ₂.V), ⟨b.map e.toLinearEquiv, ?_⟩, ?_, ?_⟩
  · rw [hL, Submodule.map_span, Set.image_singleton, Module.Basis.map_apply,
      LinearEquiv.coe_coe]
  · intro σ hσ w hw
    obtain ⟨v, hv, rfl⟩ := Submodule.mem_map.mp hw
    rw [LinearEquiv.coe_coe, ← e.map_apply]
    exact Submodule.mem_map_of_mem (hstab σ hσ v hv)
  · intro σ hσ w
    obtain ⟨v, rfl⟩ := e.toLinearEquiv.surjective w
    rw [← e.map_apply, ← map_sub]
    exact Submodule.mem_map_of_mem (hinert σ hσ v)

end GaloisRepAdic.LCSol

theorem solution
    {A : Type} [CommRing A] [IsLocalRing A]
    {ρ₁ ρ₂ : GaloisRepAdic A} (e : ρ₁.IsEquiv ρ₂) {p : ℕ}
    (h : ρ₁.IsOrdinaryAt p) : ρ₂.IsOrdinaryAt p :=
  GaloisRepAdic.LCSol.isOrdinaryAt_of_isEquiv e h

