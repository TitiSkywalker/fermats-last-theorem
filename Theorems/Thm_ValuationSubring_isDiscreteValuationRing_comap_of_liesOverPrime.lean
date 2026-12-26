module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_FLTPrelim_GaloisRep
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_isDiscreteValuationRing_comap_of_liesOverPrime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.isDiscreteValuationRing_comap_of_liesOverPrime
    (L : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ L]
    (A : ValuationSubring (AlgebraicClosure ℚ)) {q : ℕ} (hq : q.Prime) (hA : A.LiesOverPrime q) :
    IsDiscreteValuationRing (A.comap (algebraMap L (AlgebraicClosure ℚ))) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_isDiscreteValuationRing_comap_of_liesOverPrime.solution
