module
public import Mathlib
public import Definitions.Def_GaloisRep_Flat
public import Definitions.Def_HopfAlgebra_CartierDualInstances
public import Definitions.Def_Dieudonne_DatumAndHonda
public import Definitions.Def_Dieudonne_WittVectorHom
public import Definitions.Def_Dieudonne_WittHomColimit
public import Theorems.Thm_CartierDual_isLocalRing_baseChange_and_isLocalRing_cartierDual_baseChange
public import Theorems.Thm_Deformation_DieudonneModule_exists_finrank_eq_pow_and_natCard_eq_pow_of_isLocalRing_cartierDual
public import Theorems.Thm_Deformation_DieudonneModule_exists_surjective_of
public import Theorems.Thm_Deformation_mem_wittHom_succ_iff_comul_eq_of_forall_coeff_eq_zero
public import Theorems.Thm_Deformation_wittHomMap_eq_zero_iff_forall_coeff_mem_hopfKer
public import Theorems.Thm_Deformation_wittHomShift_surjective_of_forall_convPow_eq_zero
public import Theorems.Thm_HopfAlgebra_exists_mem_primitives_forall_apply_pow_eq_convPow_apply
public import Theorems.Thm_HopfAlgebra_exists_mem_primitives_map_eq_of_surjective_of_forall_convPow_prime_eq_zero
public import Theorems.Thm_HopfAlgebra_exists_ne_zero_comul_eq_tmul_one_add_one_tmul_of_isLocalRing_cartierDual
public import Theorems.Thm_HopfAlgebra_exists_retraction_hopfKer_and_rankAtStalk_mul_finrank_of_surjective
public import Theorems.Thm_HopfAlgebra_isHopfGalois_iff_ker_le_span_of_surjective
public import Theorems.Thm_HopfAlgebra_isHopfGalois_of_surjective
public import Theorems.Thm_HopfAlgebra_isLocalRing_cartierDual_of_surjective
public import Theorems.Thm_HopfAlgebra_map_hopfKer_eq_hopfKer_of_surjective_of_ker_eq_map_ker
public import Theorems.Thm_GaloisRep_natCard_withConv_algHom_eq_finrank_of_finiteFlatHopf
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Deformation_DieudonneModule_exists_natCard_algHom_eq_pow_and_natCard_baseChange_eq_pow_of_isLocalRing_cartierDual
attribute [-instance] CartierDual.instAlgebraBaseChangeDual CartierDual.instRingBaseChangeDual CartierDual.instModuleRestrictBaseChange CartierDual.instIsScalarTowerRestrictBaseChange HopfAlgebra.HopfKerHopf.instHopfAlgebra HopfAlgebra.HopfKerHopf.instCoalgebra HopfAlgebra.HopfKerHopf.instIsCocomm HopfAlgebra.HopfKerHopf.instBialgebra HopfAlgebra.IsHopfTower.refl
attribute [-simp] HopfAlgebra.mem_vanishingIdealOfPoints_iff HopfAlgebra.liftPoint_mk HopfAlgebra.mem_ptSet_iff CartierDual.dualBaseChangeLin_tmul CartierDual.dualBaseChange_tmul ModpDieudonneRealization.mk.sizeOf_spec ModpDieudonneRealization.mk.injEq CartierDual.map_apply CartierDual.congr_apply CartierDual.congr_symm_apply CartierDual.pairing_apply CartierDual.mapAlgHom_apply CartierDual.mapLinear_apply HopfAlgebra.canAlgHom_tmul HopfAlgebra.canMap_tmul HopfAlgebra.HopfKerHopf.ι₂_comulK HopfAlgebra.HopfKerHopf.ι₃_tmul HopfAlgebra.HopfKerHopf.counitK_apply HopfAlgebra.HopfKerHopf.coe_antipodeK HopfAlgebra.HopfKerHopf.ι₂_tmul HopfAlgebra.HopfKerHopf.coe_antipode HopfAlgebra.HopfKerHopf.hopfKerVal_apply HopfAlgebra.HopfKerHopf.valL_apply HopfAlgebra.HopfKerHopf.ι₂_comul HopfAlgebra.HopfTower.quotientMap_mk HopfAlgebra.IsHopfSubalgebra.ι₂_comulK HopfAlgebra.IsHopfTower.toBialgHom_apply HopfAlgebra.IsHopfTower.reprMap_right HopfAlgebra.IsHopfSubalgebra.counitK_apply HopfAlgebra.IsHopfSubalgebra.coe_antipodeK HopfAlgebra.HopfTower.galoisInv_tmul HopfAlgebra.HopfTower.galoisFwd_tmul HopfAlgebra.mem_augIdeal HopfAlgebra.IsHopfTower.reprMap_index HopfAlgebra.HopfTower.antipodeAlgHom_apply HopfAlgebra.IsHopfTower.reprMap_left HopfAlgebra.IsHopfSubalgebra.ι₂_tmul HopfAlgebra.HopfTower.θ₁_tmul HopfAlgebra.HopfTower.fwdB_apply HopfAlgebra.HopfTower.invQuot_mk
attribute [-simp] HopfAlgebra.HopfTower.translateEquiv_apply HopfAlgebra.HopfTower.θ₂_tmul HopfAlgebra.IsHopfSubalgebra.ι₃_tmul

set_option autoImplicit false

open scoped TensorProduct

set_option maxHeartbeats 6400000 in
set_option synthInstance.maxHeartbeats 1600000 in
open scoped TensorProduct in
theorem solution
    (p : ℕ) [Fact p.Prime]
    (H : Type) [CommRing H] [HopfAlgebra (GaloisRep.ratLocalizedAt p) H]
    [Module.Finite (GaloisRep.ratLocalizedAt p) H] [Module.Free (GaloisRep.ratLocalizedAt p) H]
    [Coalgebra.IsCocomm (GaloisRep.ratLocalizedAt p) H]
    (hdual : IsLocalRing (CartierDual (GaloisRep.ratLocalizedAt p) H))
    (k₀ : Type) [Field k₀] [Finite k₀] [CharP k₀ p] [Algebra (GaloisRep.ratLocalizedAt p) k₀] :
    ∃ L : ℕ, Nat.card (H →ₐ[GaloisRep.ratLocalizedAt p] AlgebraicClosure ℚ) = p ^ L ∧
      Nat.card (Deformation.DieudonneModule k₀ p (k₀ ⊗[GaloisRep.ratLocalizedAt p] H)) =
        Nat.card k₀ ^ L := by
  classical
  haveI : IsLocalRing (GaloisRep.ratLocalizedAt p) := GaloisRep.ratLocalizedAt.isLocalRing Fact.out

  have hdualk : IsLocalRing (CartierDual k₀ (k₀ ⊗[GaloisRep.ratLocalizedAt p] H)) :=
    (CartierDual.isLocalRing_baseChange_and_isLocalRing_cartierDual_baseChange p H k₀).2 hdual

  obtain ⟨L, hfin, hcard⟩ :=
    Deformation.DieudonneModule.exists_finrank_eq_pow_and_natCard_eq_pow_of_isLocalRing_cartierDual k₀ p
      (k₀ ⊗[GaloisRep.ratLocalizedAt p] H) hdualk
  refine ⟨L, ?_, hcard⟩

  have h1 := GaloisRep.natCard_withConv_algHom_eq_finrank_of_finiteFlatHopf p H
  have e : WithConv (H →ₐ[GaloisRep.ratLocalizedAt p] AlgebraicClosure ℚ) ≃
      (H →ₐ[GaloisRep.ratLocalizedAt p] AlgebraicClosure ℚ) :=
    ⟨WithConv.ofConv, WithConv.toConv, fun f => by cases f; rfl, fun f => rfl⟩
  rw [Nat.card_congr e] at h1
  rw [h1, ← hfin, Module.finrank_baseChange]
