module
public import Mathlib
public import Definitions.Def_GaloisRep_CompletionBridge
public import P2M.Util
public import P2M.Sol.S_PadicAlgCl_fixingSubgroup_adjoin_rootsOfUnity_coprime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem PadicAlgCl.fixingSubgroup_adjoin_rootsOfUnity_coprime (p : ℕ) [Fact p.Prime] :
    (IntermediateField.adjoin ℚ_[p] {ζ : PadicAlgCl p | ∃ N : ℕ, ¬ p ∣ N ∧ ζ ^ N = 1}).fixingSubgroup
      = (padicIntegers p).inertiaSubgroupIn ℚ_[p] := by p2m_exact_reverting @_root_.P2MW.S_PadicAlgCl_fixingSubgroup_adjoin_rootsOfUnity_coprime.solution
