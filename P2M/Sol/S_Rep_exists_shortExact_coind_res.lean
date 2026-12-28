module

public import Mathlib
public import P2M.Sol.S_Rep_finiteDimensional_coind_and_finrank_coind_eq_index_mul
public import P2M.Sol.S_Rep_exists_level_coind_apply_eq_self
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_exists_shortExact_coind_res

set_option autoImplicit false
set_option maxHeartbeats 1600000

universe u

open CategoryTheory

theorem solution {k G : Type u} [Field k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (S : Subgroup G) [S.FiniteIndex]
    (hS : ∃ F₀ : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F₀ ∧ F₀.fixingSubgroup.comap r ≤ S)
    (N : Rep.{u} k G) [FiniteDimensional k N]
    (hsm : ∀ n : N, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s : G, r s ∈ F.fixingSubgroup → N.ρ s n = n) :
    ∃ (Q : Rep.{u} k G) (φ : N ⟶ Rep.coind S.subtype (Rep.res S.subtype N))
      (ψ : Rep.coind S.subtype (Rep.res S.subtype N) ⟶ Q),
      Function.Injective φ.hom ∧ Function.Surjective ψ.hom ∧
      (∀ b, ψ.hom b = 0 ↔ ∃ a : N, φ.hom a = b) ∧
      FiniteDimensional k Q ∧ FiniteDimensional k (Rep.coind S.subtype (Rep.res S.subtype N)) ∧
      (∀ m : Rep.coind S.subtype (Rep.res S.subtype N), ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ),
          FiniteDimensional ℚ F ∧ ∀ s : G, r s ∈ F.fixingSubgroup → (Rep.coind S.subtype (Rep.res S.subtype N)).ρ s m = m) ∧
      (∀ m : Q, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ),
          FiniteDimensional ℚ F ∧ ∀ s : G, r s ∈ F.fixingSubgroup → Q.ρ s m = m) := by
  classical
  let NS : Rep.{u} k S := Rep.res S.subtype N
  let I : Rep.{u} k G := Rep.coind S.subtype NS
  haveI : FiniteDimensional k NS := ‹FiniteDimensional k N›

  obtain ⟨hfdI, -⟩ := Rep.finiteDimensional_coind_and_finrank_coind_eq_index_mul S NS
  have hsmI : ∀ m : I, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ),
      FiniteDimensional ℚ F ∧ ∀ s : G, r s ∈ F.fixingSubgroup → I.ρ s m = m :=
    Rep.exists_level_coind_apply_eq_self r S hS NS (fun n => by
      obtain ⟨F, hF, h⟩ := hsm n
      exact ⟨F, hF, fun s hs => h s hs⟩)

  let φ : N ⟶ I := Rep.resCoindToHom S.subtype N NS (𝟙 NS)
  have hφ : ∀ (n : N) (g : G), (φ.hom n).1 g = N.ρ g n := fun _ _ => rfl
  have hφinj : Function.Injective φ.hom := by
    intro a b h
    have h1 := congrArg (fun f : I => f.1 1) h
    simp only [hφ, map_one] at h1
    exact h1

  let W : Submodule k I := LinearMap.range φ.hom.toLinearMap
  have le_comap : ∀ g : G, W ≤ W.comap (I.ρ g) := by
    rintro g _ ⟨n, rfl⟩
    exact ⟨N.ρ g n, Rep.hom_comm_apply φ g n⟩
  let Q : Rep.{u} k G := Rep.of (I.ρ.quotient W le_comap)
  let ψ : I ⟶ Q := Rep.ofHom (W.mkQ.intertwiningMap_of_isIntertwiningMap
    I.ρ (I.ρ.quotient W le_comap) (fun _ _ => rfl))
  have hψ : ∀ b : I, ψ.hom b = Submodule.Quotient.mk b := fun _ => rfl
  haveI := hfdI
  refine ⟨Q, φ, ψ, hφinj, ?_, ?_, ?_, hfdI, hsmI, ?_⟩
  ·
    intro c
    induction c using Submodule.Quotient.induction_on with | _ b => exact ⟨b, rfl⟩
  ·
    intro b
    rw [hψ, Submodule.Quotient.mk_eq_zero]
    exact ⟨fun ⟨a, ha⟩ => ⟨a, ha⟩, fun ⟨a, ha⟩ => ⟨a, ha⟩⟩
  ·
    show FiniteDimensional k (I ⧸ W)
    infer_instance
  ·
    intro c
    induction c using Submodule.Quotient.induction_on with | _ b =>
    obtain ⟨F, hF, h⟩ := hsmI b
    refine ⟨F, hF, fun s hs => ?_⟩
    show Submodule.Quotient.mk (I.ρ s b) = Submodule.Quotient.mk b
    rw [h s hs]

end S_Rep_exists_shortExact_coind_res
end P2MW
end

-- merged from Theorems/Thm_Rep_exists_shortExact_coind_res.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] groupCohomology.normal_comap_fixingSubgroup groupCohomology.finiteIndex_comap_fixingSubgroup
attribute [-simp] groupCohomology.continuousH2ToH2_mk

set_option autoImplicit false

universe u

open CategoryTheory
theorem Rep.exists_shortExact_coind_res {k G : Type u} [Field k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (S : Subgroup G) [S.FiniteIndex]
    (hS : ∃ F₀ : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F₀ ∧ F₀.fixingSubgroup.comap r ≤ S)
    (N : Rep.{u} k G) [FiniteDimensional k N]
    (hsm : ∀ n : N, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s : G, r s ∈ F.fixingSubgroup → N.ρ s n = n) :
    ∃ (Q : Rep.{u} k G) (φ : N ⟶ Rep.coind S.subtype (Rep.res S.subtype N))
      (ψ : Rep.coind S.subtype (Rep.res S.subtype N) ⟶ Q),
      Function.Injective φ.hom ∧ Function.Surjective ψ.hom ∧
      (∀ b, ψ.hom b = 0 ↔ ∃ a : N, φ.hom a = b) ∧
      FiniteDimensional k Q ∧ FiniteDimensional k (Rep.coind S.subtype (Rep.res S.subtype N)) ∧
      (∀ m : Rep.coind S.subtype (Rep.res S.subtype N), ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ),
          FiniteDimensional ℚ F ∧ ∀ s : G, r s ∈ F.fixingSubgroup → (Rep.coind S.subtype (Rep.res S.subtype N)).ρ s m = m) ∧
      (∀ m : Q, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ),
          FiniteDimensional ℚ F ∧ ∀ s : G, r s ∈ F.fixingSubgroup → Q.ρ s m = m) := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_shortExact_coind_res.solution

end
