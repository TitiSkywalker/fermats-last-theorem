module

public import Mathlib.RingTheory.Ideal.Maps
public import Mathlib.Algebra.Module.LocalizedModule.Basic
public import Mathlib.RingTheory.Localization.Defs
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IharaLemma_isLocalizedModule_comap_primeCompl

theorem solution {Λ B : Type*} [CommRing Λ] [CommRing B] [Algebra Λ B]
    (hπ : Function.Surjective (algebraMap Λ B))
    (𝔭 : Ideal B) [𝔭.IsPrime]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N] [Module B M] [Module B N] [Module Λ M] [Module Λ N]
    [IsScalarTower Λ B M] [IsScalarTower Λ B N]
    (f : M →ₗ[B] N) [IsLocalizedModule 𝔭.primeCompl f] :
    IsLocalizedModule (𝔭.comap (algebraMap Λ B)).primeCompl (f.restrictScalars Λ) := by
  have key : Algebra.algebraMapSubmonoid B (𝔭.comap (algebraMap Λ B)).primeCompl = 𝔭.primeCompl := by
    ext b; constructor
    · rintro ⟨t, ht, rfl⟩; exact ht
    · intro hb; obtain ⟨t, rfl⟩ := hπ b; exact ⟨t, hb, rfl⟩
  haveI : IsLocalizedModule (Algebra.algebraMapSubmonoid B (𝔭.comap (algebraMap Λ B)).primeCompl) f := by
    rw [key]; infer_instance

  constructor
  · intro s
    have h := IsLocalizedModule.map_units f ⟨algebraMap Λ B s,
      Algebra.mem_algebraMapSubmonoid_of_mem s⟩
    have hfun : ⇑(algebraMap B (Module.End B N) (algebraMap Λ B ↑s)) =
        ⇑(algebraMap Λ (Module.End Λ N) ↑s) := by
      funext x; rw [Module.algebraMap_end_apply, Module.algebraMap_end_apply, algebraMap_smul]
    rw [Module.End.isUnit_iff] at h ⊢
    rwa [hfun] at h
  · intro y
    obtain ⟨⟨x, ⟨_, s, hs, rfl⟩⟩, e⟩ := IsLocalizedModule.surj
      (Algebra.algebraMapSubmonoid B (𝔭.comap (algebraMap Λ B)).primeCompl) f y
    refine ⟨⟨x, ⟨s, hs⟩⟩, ?_⟩
    simpa [Submonoid.smul_def] using e
  · intro x₁ x₂ e
    obtain ⟨⟨_, s, hs, rfl⟩, hc⟩ := IsLocalizedModule.exists_of_eq
      (S := Algebra.algebraMapSubmonoid B (𝔭.comap (algebraMap Λ B)).primeCompl) (f := f) e
    refine ⟨⟨s, hs⟩, ?_⟩
    simpa [Submonoid.smul_def] using hc

end S_IharaLemma_isLocalizedModule_comap_primeCompl
end P2MW
end

-- merged from Theorems/Thm_IharaLemma_isLocalizedModule_comap_primeCompl.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem IharaLemma.isLocalizedModule_comap_primeCompl {Λ B : Type*} [CommRing Λ] [CommRing B] [Algebra Λ B]
    (hπ : Function.Surjective (algebraMap Λ B))
    (𝔭 : Ideal B) [𝔭.IsPrime]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N] [Module B M] [Module B N] [Module Λ M] [Module Λ N]
    [IsScalarTower Λ B M] [IsScalarTower Λ B N]
    (f : M →ₗ[B] N) [IsLocalizedModule 𝔭.primeCompl f] :
    IsLocalizedModule (𝔭.comap (algebraMap Λ B)).primeCompl (f.restrictScalars Λ) := by p2m_exact_reverting @_root_.P2MW.S_IharaLemma_isLocalizedModule_comap_primeCompl.solution

end
