module
public import Mathlib
public import Definitions.Def_GaloisRep_CompletionBridge
public import P2M.Util
public import P2M.Sol.S_PadicAlgCl_fixingSubgroup_fixedField_inertiaSubgroupIn
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem PadicAlgCl.fixingSubgroup_fixedField_inertiaSubgroupIn (p : ℕ) [Fact p.Prime] :
    (IntermediateField.fixedField ((padicIntegers p).inertiaSubgroupIn ℚ_[p])).fixingSubgroup
      = (padicIntegers p).inertiaSubgroupIn ℚ_[p] := by p2m_exact_reverting @_root_.P2MW.S_PadicAlgCl_fixingSubgroup_fixedField_inertiaSubgroupIn.solution
