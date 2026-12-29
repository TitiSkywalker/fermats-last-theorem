module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_LevelSubgroup
public import Definitions.Def_GroupCohomology_ContinuousH2Inflation
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelInflation
public import P2M.Util
public import P2M.Sol.S_groupCohomology_exists_continuousH2SrInflation_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory groupCohomology

theorem groupCohomology.exists_continuousH2SrInflation_eq
    {k G : Type} [CommRing k] [Group G] (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (S : Finset Nat.Primes) (M : Rep.{0} k G)
    (hsm : ∀ m : M, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), F.IsUnramifiedOutside S ∧ ∀ s : G, r s ∈ F.fixingSubgroup → M.ρ s m = m)
    (z : continuousH2Sr r S M) :
    ∃ (F : IntermediateField ℚ (AlgebraicClosure ℚ)) (hF : F.IsUnramifiedOutside S) (_ : IsGalois ℚ F)
      (y : H2 (M.quotientToInvariants (F.fixingSubgroup.comap r))),
      continuousH2SrInflation r S M F hF y = z := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_exists_continuousH2SrInflation_eq.solution
