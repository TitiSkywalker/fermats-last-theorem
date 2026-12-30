module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_finiteDimensional_H1_of_finite

open CategoryTheory Module groupCohomology

universe u

theorem solution {k : Type u} [Field k] {G : Type u} [Group G] [Finite G] (A : Rep k G) [FiniteDimensional k A] :
    FiniteDimensional k (H1 A) := by
  have : FiniteDimensional k (G → A) := Module.Finite.pi
  have : FiniteDimensional k (cocycles₁ A) := FiniteDimensional.finiteDimensional_submodule _
  exact Module.Finite.of_surjective (ModuleCat.Hom.hom (H1π A))
    ((ModuleCat.epi_iff_surjective _).1 inferInstance)

end S_groupCohomology_finiteDimensional_H1_of_finite
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_finiteDimensional_H1_of_finite.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory Module groupCohomology

universe u
theorem groupCohomology.finiteDimensional_H1_of_finite {k : Type u} [Field k] {G : Type u} [Group G] [Finite G] (A : Rep k G) [FiniteDimensional k A] :
    FiniteDimensional k (H1 A) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_finiteDimensional_H1_of_finite.solution

end
