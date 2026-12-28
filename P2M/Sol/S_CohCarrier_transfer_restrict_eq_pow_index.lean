module

public import Mathlib.GroupTheory.Transfer
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CohCarrier_transfer_restrict_eq_pow_index

open Subgroup Subgroup.leftTransversals

theorem solution {G : Type*} [Group G] (K : Subgroup G) [K.FiniteIndex]
    {C : Type*} [CommGroup C] (φ : G →* C) :
    MonoidHom.transfer (φ.domRestrict K) = φ ^ K.index := by
  classical
  ext g
  letI := K.fintypeQuotientOfFiniteIndex
  rw [MonoidHom.transfer_def (φ.domRestrict K) default]
  show diff (φ.domRestrict K) default (g • default) = (φ g) ^ K.index
  unfold Subgroup.leftTransversals.diff
  simp only [MonoidHom.domRestrict_apply, map_mul, map_inv,
    Subgroup.smul_apply_eq_smul_apply_inv_smul, smul_eq_mul]
  rw [Finset.prod_mul_distrib, Finset.prod_inv_distrib, Finset.prod_mul_distrib,
    Finset.prod_const]
  have hreindex : (∏ q : G ⧸ K,
        φ ((default : K.LeftTransversal).2.leftQuotientEquiv (g⁻¹ • q) : G))
      = ∏ q : G ⧸ K, φ ((default : K.LeftTransversal).2.leftQuotientEquiv q : G) := by
    have := Equiv.prod_comp (MulAction.toPerm (g⁻¹ : G) : Equiv.Perm (G ⧸ K))
      (fun q => φ ((default : K.LeftTransversal).2.leftQuotientEquiv q : G))
    simpa only [MulAction.toPerm_apply] using this
  rw [hreindex, mul_comm ((φ g) ^ _) _, ← mul_assoc, inv_mul_cancel, one_mul,
    Subgroup.index_eq_card, Nat.card_eq_fintype_card, ← Finset.card_univ]

end S_CohCarrier_transfer_restrict_eq_pow_index
end P2MW
end

-- merged from Theorems/Thm_CohCarrier_transfer_restrict_eq_pow_index.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem CohCarrier.transfer_restrict_eq_pow_index {G : Type*} [Group G] (K : Subgroup G) [K.FiniteIndex] {C : Type*} [CommGroup C]
    (φ : G →* C) :
    MonoidHom.transfer (φ.domRestrict K) = φ ^ K.index := by p2m_exact_reverting @_root_.P2MW.S_CohCarrier_transfer_restrict_eq_pow_index.solution

end
