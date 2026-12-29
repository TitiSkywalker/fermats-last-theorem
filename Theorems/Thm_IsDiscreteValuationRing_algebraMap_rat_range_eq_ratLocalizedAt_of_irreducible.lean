module
public import Mathlib
public import Definitions.Def_GaloisRep_Flat
public import P2M.Util
public import P2M.Sol.S_IsDiscreteValuationRing_algebraMap_rat_range_eq_ratLocalizedAt_of_irreducible
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsDiscreteValuationRing.algebraMap_rat_range_eq_ratLocalizedAt_of_irreducible
    (R : Type) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    [Algebra R ℚ] [IsFractionRing R ℚ]
    (p : ℕ) [Fact p.Prime] (hp : Irreducible (p : R)) :
    (algebraMap R ℚ).range = GaloisRep.ratLocalizedAt p := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_algebraMap_rat_range_eq_ratLocalizedAt_of_irreducible.solution
