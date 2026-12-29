module
public import Mathlib
public import Definitions.Def_GroupCohomology_LocallyConstantClasses
public import P2M.Util
public import P2M.Sol.S_groupCohomology_finiteDimensional_inflationImage
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory Module groupCohomology

universe u
theorem groupCohomology.finiteDimensional_inflationImage {k : Type u} [Field k] {G : Type u} [Group G] (M : Rep k G) (S : Subgroup G) [S.Normal]
    [S.FiniteIndex] [FiniteDimensional k M] :
    FiniteDimensional k (inflationImage M S) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_finiteDimensional_inflationImage.solution
