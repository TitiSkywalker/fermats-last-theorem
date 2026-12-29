module
public import Mathlib
public import Definitions.Def_ExtEndgame_ProductionDatum
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_RelationModule
public import Definitions.Def_M4aHerbrand_IdeleClassVocab
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import P2M.Util
public import P2M.Sol.S_Rep_exists_hom_ind_injective_exact_of_forall_rho_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory NumberField IsDedekindDomain M4aHerbrand ExtCitation

theorem Rep.exists_hom_ind_injective_exact_of_forall_rho_eq
    {G : Type} [Group G] [Fintype G] (N : Subgroup G) [N.Normal] (B : Rep ℤ G) [Fintype B] (p : ℕ) (hB : ∀ b : B, p • b = 0)
    (hN : ∀ g ∈ N, ∀ b : B, B.ρ g b = b) :
    ∃ (ι : B ⟶ (Rep.indFunctor ℤ N.subtype).obj (Rep.res N.subtype B)) (B₁ : Rep ℤ G) (_ : Fintype B₁)
      (ρ : (Rep.indFunctor ℤ N.subtype).obj (Rep.res N.subtype B) ⟶ B₁),
      Function.Injective ι.hom ∧ Function.Exact ι.hom ρ.hom ∧ Function.Surjective ρ.hom ∧
      (∀ b : B₁, p • b = 0) ∧ (∀ g ∈ N, ∀ b : B₁, B₁.ρ g b = b) ∧
      (∀ g ∈ N, ∀ x : (Rep.indFunctor ℤ N.subtype).obj (Rep.res N.subtype B), ((Rep.indFunctor ℤ N.subtype).obj (Rep.res N.subtype B)).ρ g x = x) := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_hom_ind_injective_exact_of_forall_rho_eq.solution
