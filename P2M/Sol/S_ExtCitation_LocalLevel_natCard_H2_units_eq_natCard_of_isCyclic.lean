module

public import Mathlib
public import Definitions.Def_ExtCitation_LocalLevelResidues
public import Theorems.Thm_ExtCitation_LocalLevel_exists_valuation_units_Kw
public import Theorems.Thm_ExtCitation_LocalLevel_exists_subgroup_units_forall_isMulCocycle
public import P2M.Sol.S_groupCohomology_natCard_H2_ofMulDistribMulAction_eq_of_valuation
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ExtCitation_LocalLevel_natCard_H2_units_eq_natCard_of_isCyclic

set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 1600000
open ExtCitation.LocalLevel IsLocalRing groupCohomology

theorem solution (q : ℕ) [Fact q.Prime]
    (L : IntermediateField ℚ_[q] (PadicAlgCl q)) [FiniteDimensional ℚ_[q] L]
    (G : Type) [Group G] [Finite G] [IsCyclic G] [MulSemiringAction G L] [FaithfulSMul G L]
    (hG : ∀ (g : G) (x : ℚ_[q]), g • algebraMap ℚ_[q] L x = algebraMap ℚ_[q] L x)
    [MulDistribMulAction G (↥L)ˣ]
    (hcompat : ∀ (g : G) (u : (↥L)ˣ), ((g • u : (↥L)ˣ) : L) = g • (u : L)) :
    Nat.card (groupCohomology.H2 (Rep.ofMulDistribMulAction G (↥L)ˣ)) = Nat.card G := by
  classical

  obtain ⟨v, hvsurj, hvker, hvinv, -⟩ := ExtCitation.LocalLevel.exists_valuation_units_Kw q L

  obtain ⟨U, V, hUmem, -, hVU, hVG, hVfin, -, hV1, hV2⟩ :=
    ExtCitation.LocalLevel.exists_subgroup_units_forall_isMulCocycle q L G hG hcompat
  haveI := hVfin

  let σ : G → (L ≃ₐ[ℚ_[q]] L) := fun g =>
    AlgEquiv.ofRingEquiv (f := MulSemiringAction.toRingEquiv G L g) (fun x => hG g x)
  have hσ : ∀ (g : G) (x : L), σ g x = g • x := fun _ _ => rfl
  have hvG : ∀ (g : G) (x : (↥L)ˣ), v (g • x) = v x := by
    intro g x
    have hmap : Units.map (σ g : L →* L) x = g • x := Units.ext (by
      rw [Units.coe_map, hcompat]; rfl)
    rw [← hmap]
    exact hvinv (σ g) x
  have hU : ∀ x : (↥L)ˣ, x ∈ U ↔ v x = 1 := fun x => by rw [hUmem, hvker]

  have h90 : ∀ f : G → (↥L)ˣ, IsMulCocycle₁ f → IsMulCoboundary₁ f := by
    intro f hf
    let e := FixedPoints.toAlgAutMulEquiv G L
    have he : ∀ (g : G) (x : L), e g x = g • x := fun _ _ => rfl
    have hsmul : ∀ (τ : L ≃ₐ[FixedPoints.subfield G L] L) (u : (↥L)ˣ),
        τ • u = e.symm τ • u := fun τ u => Units.ext (by
      rw [hcompat, ← he, MulEquiv.apply_symm_apply]; rfl)
    have hf' : IsMulCocycle₁ (f ∘ e.symm) := fun τ₁ τ₂ => by
      simp only [Function.comp_apply, map_mul, hsmul]
      exact hf _ _
    obtain ⟨x, hx⟩ := isMulCoboundary₁_of_isMulCocycle₁_of_aut_to_units (f ∘ e.symm) hf'
    refine ⟨x, fun g => ?_⟩
    have := hx (e g)
    rwa [hsmul, Function.comp_apply, MulEquiv.symm_apply_apply] at this
  exact groupCohomology.natCard_H2_ofMulDistribMulAction_eq_of_valuation v hvsurj hvG U V hU hVU hVG
    hV1 hV2 h90

end S_ExtCitation_LocalLevel_natCard_H2_units_eq_natCard_of_isCyclic
end P2MW
end

-- merged from Theorems/Thm_ExtCitation_LocalLevel_natCard_H2_units_eq_natCard_of_isCyclic.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] IsLocalRing.principalUnits_zero

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
open ExtCitation.LocalLevel IsLocalRing groupCohomology
theorem ExtCitation.LocalLevel.natCard_H2_units_eq_natCard_of_isCyclic (q : ℕ) [Fact q.Prime]
    (L : IntermediateField ℚ_[q] (PadicAlgCl q)) [FiniteDimensional ℚ_[q] L]
    (G : Type) [Group G] [Finite G] [IsCyclic G] [MulSemiringAction G L] [FaithfulSMul G L]
    (hG : ∀ (g : G) (x : ℚ_[q]), g • algebraMap ℚ_[q] L x = algebraMap ℚ_[q] L x)
    [MulDistribMulAction G (↥L)ˣ]
    (hcompat : ∀ (g : G) (u : (↥L)ˣ), ((g • u : (↥L)ˣ) : L) = g • (u : L)) :
    Nat.card (groupCohomology.H2 (Rep.ofMulDistribMulAction G (↥L)ˣ)) = Nat.card G := by p2m_exact_reverting @_root_.P2MW.S_ExtCitation_LocalLevel_natCard_H2_units_eq_natCard_of_isCyclic.solution

end
