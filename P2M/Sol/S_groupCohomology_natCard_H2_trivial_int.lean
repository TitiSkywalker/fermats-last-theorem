module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_natCard_H2_trivial_int

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
open Rep.FiniteCyclicGroup

theorem solution
    {G : Type} [Group G] [Finite G] [IsCyclic G] :
    Nat.card (H2 (Rep.trivial ℤ G ℤ)) = Nat.card G := by
  classical
  letI : CommGroup G := IsCyclic.commGroup
  letI : Fintype G := Fintype.ofFinite G
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := G)
  rw [Nat.card_congr (groupCohomologyIsoEven (Rep.trivial ℤ G ℤ) g hg 2 (by decide)).toLinearEquiv.toEquiv,
    Nat.card_congr (normHomCompSub (Rep.trivial ℤ G ℤ) g).moduleCatHomologyIso.toLinearEquiv.toEquiv]
  set S := normHomCompSub (Rep.trivial ℤ G ℤ) g with hS
  change Nat.card (LinearMap.ker S.g.hom ⧸ LinearMap.range S.moduleCatToCycles) = _

  have hD : ∀ x, S.g.hom x = 0 := fun x => by
    change (Rep.trivial ℤ G ℤ).ρ g x - x = 0
    simp
  have hker : LinearMap.ker S.g.hom = ⊤ := eq_top_iff.2 fun x _ => hD x

  have hN : ∀ x : ℤ, (S.f.hom x : ℤ) = (Fintype.card G : ℤ) * x := fun x => by
    change ((Rep.trivial ℤ G ℤ).norm).hom x = _
    rw [Rep.norm_apply]
    simp [Representation.norm]
  let e : LinearMap.ker S.g.hom ≃ₗ[ℤ] ℤ := LinearEquiv.ofTop _ hker
  have hmap : (LinearMap.range S.moduleCatToCycles).map (e : LinearMap.ker S.g.hom →ₗ[ℤ] ℤ)
      = Ideal.span {(Fintype.card G : ℤ)} := by
    ext y
    simp only [LinearMap.mem_range, Ideal.mem_span_singleton']
    constructor
    · rintro ⟨z, ⟨x, rfl⟩, rfl⟩
      refine ⟨x, ?_⟩
      change x * (Fintype.card G : ℤ) = S.f.hom x
      rw [hN, mul_comm]
    · rintro ⟨a, rfl⟩
      refine ⟨S.moduleCatToCycles a, ⟨a, rfl⟩, ?_⟩
      change S.f.hom a = a * (Fintype.card G : ℤ)
      rw [hN, mul_comm]
  rw [Nat.card_congr (Submodule.Quotient.equiv _ _ e hmap).toEquiv,
    Nat.card_congr (Int.quotientSpanNatEquivZMod (Fintype.card G)).toEquiv, Nat.card_zmod,
    Nat.card_eq_fintype_card]

end S_groupCohomology_natCard_H2_trivial_int
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_natCard_H2_trivial_int.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
theorem groupCohomology.natCard_H2_trivial_int
    {G : Type} [Group G] [Finite G] [IsCyclic G] :
    Nat.card (H2 (Rep.trivial ℤ G ℤ)) = Nat.card G := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_natCard_H2_trivial_int.solution

end
