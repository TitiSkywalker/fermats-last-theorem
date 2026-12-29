module
public import Mathlib
public import Definitions.Def_ExtEndgame_ProductionDatum
public import Definitions.Def_GroupCohomology_ContinuousH2
public import P2M.Util
public import P2M.Sol.S_groupCohomology_exists_injective_dual_continuousH2_archimedean
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory Module groupCohomology ExtCitation
theorem groupCohomology.exists_injective_dual_continuousH2_archimedean
    (p : ℕ) [Fact p.Prime] (S : Finset Nat.Primes) :
    ∃ inv : continuousH2 (extArithLoc S (Sum.inl ()))
        (ofChar (k := ZMod p) ((cycloChar p).comp (extArithLoc S (Sum.inl ())))) →ₗ[ZMod p] ZMod p,
      Function.Injective inv := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_exists_injective_dual_continuousH2_archimedean.solution
