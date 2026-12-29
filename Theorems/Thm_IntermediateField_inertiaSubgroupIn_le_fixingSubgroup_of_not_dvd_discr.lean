module
public import Mathlib
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_IntermediateField_inertiaSubgroupIn_le_fixingSubgroup_of_not_dvd_discr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IntermediateField.inertiaSubgroupIn_le_fixingSubgroup_of_not_dvd_discr
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ F]
    (q : ℕ) (hq : q.Prime)
    (hdisc : haveI : NumberField F := @NumberField.mk _ _ inferInstance ‹FiniteDimensional ℚ F›;
             ¬ (q : ℤ) ∣ NumberField.discr F)
    (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime q) :
    P.inertiaSubgroupIn ℚ ≤ F.fixingSubgroup := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_inertiaSubgroupIn_le_fixingSubgroup_of_not_dvd_discr.solution
