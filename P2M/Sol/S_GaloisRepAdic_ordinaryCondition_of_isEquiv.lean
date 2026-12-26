module
public import Definitions.Def_GaloisRep_LocalConditions
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GaloisRepAdic_ordinaryCondition_of_isEquiv

open scoped TensorProduct

namespace GaloisRepAdic
p2m_export "GaloisRepAdic" "DetIsCyclotomic IsOrdinaryAt IsUnipotentOnInertiaAt IsUnramifiedAt det baseChangeAlong Equiv IsEquiv ρ V"
namespace LCSol
p2m_open "GaloisRepAdic"

variable {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]

theorem Equiv.conj_eq {ρ₁ ρ₂ : GaloisRepAdic A} (e : Equiv ρ₁ ρ₂)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    ρ₂.ρ σ = (e.toLinearEquiv : ρ₁.V →ₗ[A] ρ₂.V) ∘ₗ ρ₁.ρ σ ∘ₗ
      (e.toLinearEquiv.symm : ρ₂.V →ₗ[A] ρ₁.V) := by
  refine LinearMap.ext fun y => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.coe_coe,
    e.map_apply, LinearEquiv.apply_symm_apply]

theorem Equiv.det_apply_eq {ρ₁ ρ₂ : GaloisRepAdic A} (e : Equiv ρ₁ ρ₂)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    LinearMap.det (ρ₂.ρ σ) = LinearMap.det (ρ₁.ρ σ) := by
  rw [Equiv.conj_eq e σ, LinearMap.det_conj]

theorem detIsCyclotomic_of_isEquiv {ρ₁ ρ₂ : GaloisRepAdic A} (e : ρ₁.IsEquiv ρ₂) {p : ℕ}
    (h : ρ₁.DetIsCyclotomic p) : ρ₂.DetIsCyclotomic p := by
  obtain ⟨e⟩ := e
  refine ⟨h.1, fun n σ a hσ => ?_⟩
  rw [Equiv.det_apply_eq e σ]
  exact h.2 n σ a hσ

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

theorem isUnramifiedAt_of_isEquiv {ρ₁ ρ₂ : GaloisRepAdic A} (e : ρ₁.IsEquiv ρ₂) {q : ℕ}
    (h : ρ₁.IsUnramifiedAt q) : ρ₂.IsUnramifiedAt q := by
  obtain ⟨e⟩ := e
  intro P hP σ hσ
  refine LinearMap.ext fun w => ?_
  obtain ⟨v, rfl⟩ := e.toLinearEquiv.surjective w
  rw [← e.map_apply, h P hP σ hσ, Module.End.one_apply, Module.End.one_apply]

theorem ordinaryCondition_of_isEquiv (𝒪 : Type) [CommRing 𝒪] [Algebra 𝒪 A]
    {ρ₁ ρ₂ : GaloisRepAdic A} (e : ρ₁.IsEquiv ρ₂) {p : ℕ} {S : Finset ℕ}
    (h : GaloisRep.ordinaryCondition 𝒪 p S ρ₁) : GaloisRep.ordinaryCondition 𝒪 p S ρ₂ := by
  obtain ⟨h₁, h₂, h₃⟩ := h
  exact ⟨detIsCyclotomic_of_isEquiv e h₁, isOrdinaryAt_of_isEquiv e h₂,
    fun q hq hqS => isUnramifiedAt_of_isEquiv e (h₃ q hq hqS)⟩

end GaloisRepAdic.LCSol

theorem solution
    {A : Type} [CommRing A] [IsLocalRing A]
    (𝒪 : Type) [CommRing 𝒪] [Algebra 𝒪 A]
    {ρ₁ ρ₂ : GaloisRepAdic A} (e : ρ₁.IsEquiv ρ₂) {p : ℕ} {S : Finset ℕ}
    (h : GaloisRep.ordinaryCondition 𝒪 p S ρ₁) : GaloisRep.ordinaryCondition 𝒪 p S ρ₂ :=
  GaloisRepAdic.LCSol.ordinaryCondition_of_isEquiv 𝒪 e h

