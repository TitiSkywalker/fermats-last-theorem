module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_LevelSubgroup
public import Definitions.Def_GroupCohomology_ContinuousH2Inflation
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelInflation
public import P2M.Util
public import P2M.Sol.S_groupCohomology_continuousH2SrInflation_H2pi_eq_of_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory groupCohomology

theorem groupCohomology.continuousH2SrInflation_H2pi_eq_of_le
    {k G : Type} [CommRing k] [Group G] (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (S : Finset Nat.Primes) (M : Rep.{0} k G)
    (F F' : IntermediateField ℚ (AlgebraicClosure ℚ)) (hF : F.IsUnramifiedOutside S) (hF' : F'.IsUnramifiedOutside S) [Normal ℚ F] [Normal ℚ F']
    (f : cocycles₂ (M.quotientToInvariants (F.fixingSubgroup.comap r))) (f' : cocycles₂ (M.quotientToInvariants (F'.fixingSubgroup.comap r)))
    (hff' : ∀ g h : G, ((f' ((g : G ⧸ F'.fixingSubgroup.comap r), (h : G ⧸ F'.fixingSubgroup.comap r)) : M.quotientToInvariants _) : M)
      = ((f ((g : G ⧸ F.fixingSubgroup.comap r), (h : G ⧸ F.fixingSubgroup.comap r)) : M.quotientToInvariants _) : M)) :
    continuousH2SrInflation r S M F' hF' (H2π _ f') = continuousH2SrInflation r S M F hF (H2π _ f) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_continuousH2SrInflation_H2pi_eq_of_le.solution
