module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousH2
public import Definitions.Def_GroupCohomology_LevelSubgroup
public import Definitions.Def_GroupCohomology_ContinuousH2Map
public import P2M.Util
public import P2M.Sol.S_groupCohomology_nonempty_continuousH2_coind_linearEquiv_continuousH2
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory
theorem groupCohomology.nonempty_continuousH2_coind_linearEquiv_continuousH2 {k G : Type u} [CommRing k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (S : Subgroup G)
    (hS : ∃ F₀ : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F₀ ∧ F₀.fixingSubgroup.comap r ≤ S)
    (N : Rep.{u} k S) :
    Nonempty (groupCohomology.continuousH2 r (Rep.coind S.subtype N)
      ≃ₗ[k] groupCohomology.continuousH2 (r.comp S.subtype) N) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_nonempty_continuousH2_coind_linearEquiv_continuousH2.solution
