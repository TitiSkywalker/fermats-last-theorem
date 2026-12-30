module

public import Mathlib
public import P2M.Util
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Intertwining

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Representation_isIrreducible_of_span_range_eq_top

open Module LinearMap

theorem solution
    {k : Type*} [Field k] {G : Type*} [Monoid G]
    {V : Type*} [AddCommGroup V] [Module k V]
    (ρ : Representation k G V) [Nontrivial V]
    (hspan : Submodule.span k (Set.range ⇑ρ) = ⊤) : ρ.IsIrreducible := by
  have hstable : ∀ (W : Subrepresentation ρ) (f : Module.End k V) ⦃v : V⦄,
      v ∈ W.toSubmodule → f v ∈ W.toSubmodule := by
    intro W f
    have hf : f ∈ Submodule.span k (Set.range ⇑ρ) := hspan ▸ Submodule.mem_top
    induction hf using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨g, rfl⟩ := hx
      exact W.apply_mem_toSubmodule g
    | zero =>
      intro v _
      simp
    | add x y _ _ hx hy =>
      intro v hv
      exact W.toSubmodule.add_mem (hx hv) (hy hv)
    | smul a x _ hx =>
      intro v hv
      exact W.toSubmodule.smul_mem a (hx hv)
  haveI : Nontrivial (Subrepresentation ρ) :=
    ⟨⊥, ⊤, fun h => bot_ne_top (α := Submodule k V) (congrArg Subrepresentation.toSubmodule h)⟩
  refine IsSimpleOrder.of_forall_eq_top fun W hW => ?_
  apply Subrepresentation.toSubmodule_injective
  show W.toSubmodule = ⊤
  have hWbot : W.toSubmodule ≠ ⊥ := fun h =>
    hW (Subrepresentation.toSubmodule_injective (h.trans rfl))
  obtain ⟨w, hwW, hw0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hWbot
  rw [Submodule.eq_top_iff']
  intro v
  obtain ⟨φ, hφ⟩ := Module.Projective.exists_dual_eq_one k hw0
  have hfw : (LinearMap.smulRight φ v) w = v := by
    rw [LinearMap.smulRight_apply, hφ, one_smul]
  exact hfw ▸ hstable W (LinearMap.smulRight φ v) hwW

end S_Representation_isIrreducible_of_span_range_eq_top
end P2MW
end

-- merged from Theorems/Thm_Representation_isIrreducible_of_span_range_eq_top.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Representation.isIrreducible_of_span_range_eq_top
    {k : Type*} [Field k] {G : Type*} [Monoid G]
    {V : Type*} [AddCommGroup V] [Module k V]
    (ρ : Representation k G V) [Nontrivial V]
    (hspan : Submodule.span k (Set.range ⇑ρ) = ⊤) : ρ.IsIrreducible := by p2m_exact_reverting @_root_.P2MW.S_Representation_isIrreducible_of_span_range_eq_top.solution

end
