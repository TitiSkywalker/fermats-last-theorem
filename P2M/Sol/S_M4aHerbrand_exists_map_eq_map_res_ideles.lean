module

public import Mathlib
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_NumberField_PlaceDecompositionAction
public import Definitions.Def_NumberField_ArchimedeanIdeleModule
public import Definitions.Def_NumberField_SIdeleModule
public import Definitions.Def_ExtCitation_LocalLevel_FundamentalClass
public import P2M.Sol.S_groupCohomology_nonempty_linearEquiv_of_iso_res_mulEquiv
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_M4aHerbrand_exists_map_eq_map_res_ideles
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000
p2m_open "CategoryTheory NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_exists_map_eq_map_res_ideles.M4aHerbrand"
open scoped NumberField.PlaceDecomp

namespace M4aHerbrand
namespace XPrimeExistsProof
p2m_open "M4aHerbrand"

theorem map_eq_map_of_hom_eq {k G H : Type} [CommRing k] [Group G] [Group H] {A : Rep k H} {B : Rep k G}
    (f : G →* H) (φ₁ φ₂ : Rep.res f A ⟶ B) (hφ : ∀ a : A, φ₁.hom a = φ₂.hom a) (n : ℕ) :
    groupCohomology.map f φ₁ n = groupCohomology.map f φ₂ n := by
  obtain rfl : φ₁ = φ₂ := by
    ext a
    exact hφ a
  rfl

end M4aHerbrand.XPrimeExistsProof

theorem solution
    (E F : Type) [Field E] [NumberField E] [Field F] [NumberField F] [Algebra E F] [IsGalois E F]
    (H : Subgroup (F ≃ₐ[E] F))
    [MulDistribMulAction (F ≃ₐ[E] F) (AdeleRing (𝓞 F) F)ˣ]
    [MulDistribMulAction (F ≃ₐ[↥(IntermediateField.fixedField H)] F) (AdeleRing (𝓞 F) F)ˣ]
    (Θ : ↥H ≃* (F ≃ₐ[↥(IntermediateField.fixedField H)] F))
    (ψ : Rep.res Θ.toMonoidHom (Rep.ofMulDistribMulAction (F ≃ₐ[↥(IntermediateField.fixedField H)] F) (AdeleRing (𝓞 F) F)ˣ) ⟶
      Rep.res H.subtype (Rep.ofMulDistribMulAction (F ≃ₐ[E] F) (AdeleRing (𝓞 F) F)ˣ))
    (hψ : ∀ y, ψ.hom y = y)
    (x : groupCohomology (Rep.ofMulDistribMulAction (F ≃ₐ[E] F) (AdeleRing (𝓞 F) F)ˣ) 2) :
    ∃ x' : groupCohomology (Rep.ofMulDistribMulAction (F ≃ₐ[↥(IntermediateField.fixedField H)] F) (AdeleRing (𝓞 F) F)ˣ) 2,
      (groupCohomology.map Θ.toMonoidHom ψ 2).hom x' =
        (groupCohomology.map H.subtype (𝟙 (Rep.res H.subtype (Rep.ofMulDistribMulAction (F ≃ₐ[E] F) (AdeleRing (𝓞 F) F)ˣ))) 2).hom x := by

  let A := Rep.res H.subtype (Rep.ofMulDistribMulAction (F ≃ₐ[E] F) (AdeleRing (𝓞 F) F)ˣ)
  let B := Rep.ofMulDistribMulAction (F ≃ₐ[↥(IntermediateField.fixedField H)] F) (AdeleRing (𝓞 F) F)ˣ
  have hcomm : ∀ (g : ↥H) (a : A), A.ρ g a = (Rep.res Θ.toMonoidHom B).ρ g a := fun g a => by
    have h := Rep.hom_comm_apply ψ g a
    rw [hψ, hψ] at h
    exact h.symm
  let eq : A.ρ.Equiv (Rep.res Θ.toMonoidHom B).ρ :=
    Representation.Equiv.mk (LinearEquiv.refl ℤ A.V) (fun g => LinearMap.ext fun a => hcomm g a)
  let φ : A ≅ Rep.res Θ.toMonoidHom B := Rep.mkIso eq
  obtain ⟨e, he⟩ := groupCohomology.nonempty_linearEquiv_of_iso_res_mulEquiv Θ A B φ 2
  refine ⟨e ((groupCohomology.map H.subtype (𝟙 A) 2).hom x), ?_⟩
  have hmap : groupCohomology.map Θ.toMonoidHom ψ 2 = groupCohomology.map Θ.toMonoidHom φ.inv 2 :=
    M4aHerbrand.XPrimeExistsProof.map_eq_map_of_hom_eq Θ.toMonoidHom ψ φ.inv (fun a => by rw [hψ]; rfl) 2
  rw [hmap, ← he, LinearEquiv.symm_apply_apply]

end S_M4aHerbrand_exists_map_eq_map_res_ideles
end P2MW
end

-- merged from Theorems/Thm_M4aHerbrand_exists_map_eq_map_res_ideles.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
set_option maxHeartbeats 1600000
open CategoryTheory NumberField IsDedekindDomain M4aHerbrand
open scoped NumberField.PlaceDecomp

theorem M4aHerbrand.exists_map_eq_map_res_ideles
    (E F : Type) [Field E] [NumberField E] [Field F] [NumberField F] [Algebra E F] [IsGalois E F]
    (H : Subgroup (F ≃ₐ[E] F))
    [MulDistribMulAction (F ≃ₐ[E] F) (AdeleRing (𝓞 F) F)ˣ]
    [MulDistribMulAction (F ≃ₐ[↥(IntermediateField.fixedField H)] F) (AdeleRing (𝓞 F) F)ˣ]
    (Θ : ↥H ≃* (F ≃ₐ[↥(IntermediateField.fixedField H)] F))
    (ψ : Rep.res Θ.toMonoidHom (Rep.ofMulDistribMulAction (F ≃ₐ[↥(IntermediateField.fixedField H)] F) (AdeleRing (𝓞 F) F)ˣ) ⟶
      Rep.res H.subtype (Rep.ofMulDistribMulAction (F ≃ₐ[E] F) (AdeleRing (𝓞 F) F)ˣ))
    (hψ : ∀ y, ψ.hom y = y)
    (x : groupCohomology (Rep.ofMulDistribMulAction (F ≃ₐ[E] F) (AdeleRing (𝓞 F) F)ˣ) 2) :
    ∃ x' : groupCohomology (Rep.ofMulDistribMulAction (F ≃ₐ[↥(IntermediateField.fixedField H)] F) (AdeleRing (𝓞 F) F)ˣ) 2,
      (groupCohomology.map Θ.toMonoidHom ψ 2).hom x' =
        (groupCohomology.map H.subtype (𝟙 (Rep.res H.subtype (Rep.ofMulDistribMulAction (F ≃ₐ[E] F) (AdeleRing (𝓞 F) F)ˣ))) 2).hom x := by p2m_exact_reverting @_root_.P2MW.S_M4aHerbrand_exists_map_eq_map_res_ideles.solution

end
