module
public import Mathlib
public import Definitions.Def_GaloisRep_AdZero
public import Definitions.Def_GroupCohomology_TangentSpace
public import Definitions.Def_ExtEndgame_ProductionDatum
public import Definitions.Def_GaloisRep_LocalFlatClasses
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_finite_of_isLocallyFlatCocycleAd_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory groupCohomology TrivSqZeroExt ExtCitation

theorem ResidualGaloisRep.finite_of_isLocallyFlatCocycleAd_zero
    {k : Type} [Field k] (p : ℕ) [Fact p.Prime] (ρbar : ResidualGaloisRep k)
    (hflat : ρbar.IsLocallyFlatCocycleAd p 0) : Finite k := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_finite_of_isLocallyFlatCocycleAd_zero.solution
