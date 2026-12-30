module

public import Mathlib
public import Definitions.Def_GroupCohomology_LocallyConstantClasses
public import Theorems.Thm_groupCohomology_inflationImage_antitone
public import Theorems.Thm_groupCohomology_finiteDimensional_inflationImage
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Submodule_exists_mem_forall_of_finset_of_directed

set_option autoImplicit false

universe u

open CategoryTheory

namespace groupCohomology p2m_export "groupCohomology" "congr inflation inflationImage inflationImage_antitone finiteDimensional_inflationImage" end groupCohomology
namespace Submodule p2m_export "Submodule" "eq_of_le_of_finrank_eq zero one rank_le ker_subtype ext" end Submodule
p2m_open_scoped "Submodule" in
theorem Submodule.exists_mem_forall_of_finset_of_directed {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    {ι : Type*} [Nonempty ι] (T : ι → Submodule k V) (hdir : Directed (· ≤ ·) T)
    (s : Finset V) (hs : ∀ x ∈ s, ∃ i, x ∈ T i) : ∃ j, ∀ x ∈ s, x ∈ T j := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨Classical.arbitrary ι, by simp⟩
  | insert a s ha ih =>
    obtain ⟨j, hj⟩ := ih (fun x hx => hs x (Finset.mem_insert_of_mem hx))
    obtain ⟨i, hi⟩ := hs a (Finset.mem_insert_self a s)
    obtain ⟨l, hil, hjl⟩ := hdir i j
    exact ⟨l, fun x hx => by
      rcases Finset.mem_insert.mp hx with rfl | hx
      · exact hil hi
      · exact hjl (hj x hx)⟩

namespace Representation p2m_export "Representation" "norm invariants mem_invariants" end Representation
theorem solution {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    {ι : Type*} [Nonempty ι] (T : ι → Submodule k V) (hdir : Directed (· ≤ ·) T)
    (s : Finset V) (hs : ∀ x ∈ s, ∃ i, x ∈ T i) : ∃ j, ∀ x ∈ s, x ∈ T j :=
  Submodule.exists_mem_forall_of_finset_of_directed T hdir s hs

end S_Submodule_exists_mem_forall_of_finset_of_directed
end P2MW
end

-- merged from Theorems/Thm_Submodule_exists_mem_forall_of_finset_of_directed.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory
theorem Submodule.exists_mem_forall_of_finset_of_directed {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    {ι : Type*} [Nonempty ι] (T : ι → Submodule k V) (hdir : Directed (· ≤ ·) T)
    (s : Finset V) (hs : ∀ x ∈ s, ∃ i, x ∈ T i) : ∃ j, ∀ x ∈ s, x ∈ T j := by p2m_exact_reverting @_root_.P2MW.S_Submodule_exists_mem_forall_of_finset_of_directed.solution

end
