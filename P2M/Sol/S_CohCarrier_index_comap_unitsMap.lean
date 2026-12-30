module

public import Mathlib.Data.ZMod.Units
public import Mathlib.GroupTheory.Index
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CohCarrier_index_comap_unitsMap

set_option autoImplicit false

theorem solution
    {M M' : ℕ} [NeZero M'] (hMM' : M ∣ M') (H₀ : Subgroup (ZMod M)ˣ) :
    (H₀.comap (ZMod.unitsMap hMM')).index = H₀.index :=
  Subgroup.index_comap_of_surjective _ (ZMod.unitsMap_surjective hMM')

end S_CohCarrier_index_comap_unitsMap
end P2MW
end

-- merged from Theorems/Thm_CohCarrier_index_comap_unitsMap.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem CohCarrier.index_comap_unitsMap
    {M M' : ℕ} [NeZero M'] (hMM' : M ∣ M') (H₀ : Subgroup (ZMod M)ˣ) :
    (H₀.comap (ZMod.unitsMap hMM')).index = H₀.index := by p2m_exact_reverting @_root_.P2MW.S_CohCarrier_index_comap_unitsMap.solution

end
