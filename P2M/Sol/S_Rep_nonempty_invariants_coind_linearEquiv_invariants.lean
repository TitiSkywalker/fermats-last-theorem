module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_nonempty_invariants_coind_linearEquiv_invariants

set_option autoImplicit false

universe u

open CategoryTheory

theorem solution {k G : Type u} [CommRing k] [Group G] (S : Subgroup G) (N : Rep.{u} k S) :
    Nonempty ((Rep.coind S.subtype N).ρ.invariants ≃ₗ[k] N.ρ.invariants) := by
  classical

  have hconst : ∀ f : (Rep.coind S.subtype N).ρ.invariants, ∀ x : G,
      ((f : Rep.coind S.subtype N) : G → N) x = ((f : Rep.coind S.subtype N) : G → N) 1 := by
    intro f x
    have := congrArg (fun h : Rep.coind S.subtype N => (h : G → N) 1) (f.2 x)
    simpa using this
  refine ⟨{ toFun := fun f => ⟨((f : Rep.coind S.subtype N) : G → N) 1, fun s => ?_⟩
            map_add' := fun _ _ => rfl
            map_smul' := fun _ _ => rfl
            invFun := fun n => ⟨⟨fun _ => (n : N), fun s _ => (n.2 s).symm⟩, fun g => rfl⟩
            left_inv := fun f => ?_
            right_inv := fun n => rfl }⟩
  ·
    have h := (f : Rep.coind S.subtype N).2 s 1
    rw [Subgroup.coe_subtype, mul_one] at h
    rw [← h]
    exact hconst f s
  · apply Subtype.ext; apply Subtype.ext
    funext x
    exact (hconst f x).symm

end S_Rep_nonempty_invariants_coind_linearEquiv_invariants
end P2MW
end

-- merged from Theorems/Thm_Rep_nonempty_invariants_coind_linearEquiv_invariants.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory
theorem Rep.nonempty_invariants_coind_linearEquiv_invariants {k G : Type u} [CommRing k] [Group G] (S : Subgroup G) (N : Rep.{u} k S) :
    Nonempty ((Rep.coind S.subtype N).ρ.invariants ≃ₗ[k] N.ρ.invariants) := by p2m_exact_reverting @_root_.P2MW.S_Rep_nonempty_invariants_coind_linearEquiv_invariants.solution

end
