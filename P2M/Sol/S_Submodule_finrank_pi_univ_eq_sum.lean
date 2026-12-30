module

public import Mathlib
public import P2M.Util
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Data.ZMod.Units
public import Mathlib.GroupTheory.OrderOfElement

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Submodule_finrank_pi_univ_eq_sum

open Module

namespace Submodule p2m_export "Submodule" "pi ext mem_pi" end Submodule
p2m_open_scoped "Submodule" in
theorem Submodule.finrank_pi_univ_eq_sum
    {k : Type*} [Field k] {ι : Type*} [Fintype ι] {Φ : ι → Type*}
    [∀ v, AddCommGroup (Φ v)] [∀ v, Module k (Φ v)]
    (L : ∀ v, Submodule k (Φ v)) [∀ v, FiniteDimensional k (L v)] :
    finrank k (Submodule.pi Set.univ L) = ∑ v, finrank k (L v) := by
  set φ : (∀ v, L v) →ₗ[k] (∀ v, Φ v) :=
    LinearMap.pi (fun v => (L v).subtype ∘ₗ LinearMap.proj v) with hφ
  have happly : ∀ (x : ∀ v, L v) (v : ι), φ x v = (x v : Φ v) := fun x v => rfl
  have hinj : Function.Injective φ := fun x y hxy => by
    funext v
    exact Subtype.ext (by rw [← happly x v, ← happly y v, hxy])
  have hrange : LinearMap.range φ = Submodule.pi Set.univ L := by
    ext y
    simp only [Submodule.mem_pi, Set.mem_univ, forall_true_left]
    constructor
    · rintro ⟨x, rfl⟩ v
      rw [happly]
      exact (x v).2
    · intro hy
      exact ⟨fun v => ⟨y v, hy v⟩, by funext v; rw [happly]⟩
  calc finrank k (Submodule.pi Set.univ L)
      = finrank k (LinearMap.range φ) := by rw [hrange]
    _ = finrank k (∀ v, L v) := ((LinearEquiv.ofInjective φ hinj).finrank_eq).symm
    _ = ∑ v, finrank k (L v) := Module.finrank_pi_fintype k

theorem solution
    {k : Type*} [Field k] {ι : Type*} [Fintype ι] {Φ : ι → Type*}
    [∀ v, AddCommGroup (Φ v)] [∀ v, Module k (Φ v)]
    (L : ∀ v, Submodule k (Φ v)) [∀ v, FiniteDimensional k (L v)] :
    finrank k (Submodule.pi Set.univ L) = ∑ v, finrank k (L v) :=
  Submodule.finrank_pi_univ_eq_sum L

end S_Submodule_finrank_pi_univ_eq_sum
end P2MW
end

-- merged from Theorems/Thm_Submodule_finrank_pi_univ_eq_sum.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Module
theorem Submodule.finrank_pi_univ_eq_sum
    {k : Type*} [Field k] {ι : Type*} [Fintype ι] {Φ : ι → Type*}
    [∀ v, AddCommGroup (Φ v)] [∀ v, Module k (Φ v)]
    (L : ∀ v, Submodule k (Φ v)) [∀ v, FiniteDimensional k (L v)] :
    finrank k (Submodule.pi Set.univ L) = ∑ v, finrank k (L v) := by p2m_exact_reverting @_root_.P2MW.S_Submodule_finrank_pi_univ_eq_sum.solution

end
