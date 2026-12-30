module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_invariants_res_eq_invariants_res_range

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false
set_option Elab.async true

p2m_open "CategoryTheory CategoryTheory.MonoidalCategory Module"
open scoped Classical TensorProduct

theorem solution
    {k : Type} [CommRing k] {G D' : Type} [Group G] [Group D'] (φ : D' →* G) (X : Rep.{0} k G) :
    (Rep.res φ X).ρ.invariants = (Rep.res φ.range.subtype X).ρ.invariants := by
  ext v
  simp only [MonoidHom.coe_comp, Function.comp_apply,
    Subgroup.coe_subtype]
  constructor
  · rintro h ⟨g, d, rfl⟩
    exact h d
  · intro h d
    exact h ⟨φ d, d, rfl⟩

end S_Rep_invariants_res_eq_invariants_res_range
end P2MW
end

-- merged from Theorems/Thm_Rep_invariants_res_eq_invariants_res_range.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory MonoidalCategory Module
open scoped Classical TensorProduct

theorem Rep.invariants_res_eq_invariants_res_range
    {k : Type} [CommRing k] {G D' : Type} [Group G] [Group D'] (φ : D' →* G) (X : Rep.{0} k G) :
    (Rep.res φ X).ρ.invariants = (Rep.res φ.range.subtype X).ρ.invariants := by p2m_exact_reverting @_root_.P2MW.S_Rep_invariants_res_eq_invariants_res_range.solution

end
