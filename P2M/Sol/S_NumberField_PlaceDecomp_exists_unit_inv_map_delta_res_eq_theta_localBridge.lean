module
public import Mathlib
public import Definitions.Def_GaloisRep_CompletionBridge
public import Definitions.Def_ExtEndgame_ProductionDatum
public import Definitions.Def_NumberField_PlaceDecompositionAction
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_ExtCitation_LocalLevel_FundamentalClass
public import Definitions.Def_GroupCohomology_GaloisUnitsInflation
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousDuality
public import Definitions.Def_GroupCohomology_LocalInvariant
public import Definitions.Def_GroupCohomology_LocalBridge
public import Theorems.Thm_NumberField_PlaceDecomp_exists_unit_inflate_map_delta_res_eq_kummer_cup_localBridge_of_isLevelConstant
public import Theorems.Thm_NumberField_PlaceDecomp_exists_unit_localInv_eq_mul_of_inflate_eq_kummer
public import P2M.Sol.S_ExtCitation_LocalLevel_exists_intermediateField_forall_mem_iff_smul_eq
public import P2M.Sol.S_ExtCitation_LocalLevel_isSolvable_of_faithfulSMul_of_padic
public import P2M.Sol.S_ExtCitation_LocalLevel_mem_adjoin_rootsOfUnity_of_forall_inf_smul_eq
public import P2M.Sol.S_IntermediateField_apply_algebraMap_eq_and_norm_apply_eq_of_ringEquiv_of_padic
public import P2M.Sol.S_NumberField_PlaceDecomp_mem_adicCompletionIntegers_iff_norm_le_one_and_natCast_mem_asIdeal_of_ringEquiv
public import P2M.Sol.S_PadicAlgCl_exists_algEquiv_apply_eq_pow_of_pow_eq_one
public import P2M.Sol.S_PadicAlgCl_exists_apply_eq_pow_pow_of_pow_eq_one_of_not_dvd
public import Theorems.Thm_ExtCitation_LocalLevel_exists_frobenius_uniformiser_inf_level
public import Theorems.Thm_ExtCitation_LocalLevel_map_eq_natCard_smul_of_isLocalFundamentalClass
public import Theorems.Thm_IntermediateField_exists_finiteDimensional_fixingSubgroup_le_localGaloisToGlobal_fixingSubgroupEquiv_symm
public import Theorems.Thm_IntermediateField_exists_finiteDimensional_localGaloisToGlobal_fixingSubgroupEquiv_symm_le
public import Theorems.Thm_groupCohomology_exists_levelCocycles2_ofChar_cycloChar_isLocalInv_witness
public import Theorems.Thm_groupCohomology_nonempty_continuous_linearEquiv_of_mulEquiv
public import Theorems.Thm_Rep_isEquivariantBilinear_eval_dualTwist
public import Theorems.Thm_NumberField_PlaceDecomp_exists_localLevel_ringEquiv_adicCompletion
public import Theorems.Thm_NumberField_PlaceDecomp_exists_eq_zsmul_map_of_isLocalFundamentalClass
public import Theorems.Thm_NumberField_PlaceDecomp_zsmul_map_eq_zero_iff_natCard_decomp_dvd_of_isLocalFundamentalClass
public import P2M.Sol.S_groupCohomology_mem_coboundaries1_of_restrict_of_isUnit_index
public import P2M.Sol.S_NumberField_natCast_mem_asIdeal_of_continuous_ringHom_adicCompletion_padicAlgCl
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
namespace P2MW.S_NumberField_PlaceDecomp_exists_unit_inv_map_delta_res_eq_theta_localBridge
attribute [-instance] groupCohomology.Kummer.instMulDistribMulActionRootsOfUnity ExtCitation.levelSubgroup_normal ExtCitation.levelSubgroup_finiteIndex ExtCitation.inertiaPullback_normal
attribute [-simp] groupCohomology.Kummer.coe_kummerCocycleRoots groupCohomology.Kummer.mem_powerSubgroup_iff groupCohomology.Kummer.val_smul_units groupCohomology.Kummer.kummerHom_apply groupCohomology.Kummer.coe_smul_rootsOfUnity IsLocalRing.principalUnits_zero groupCohomology.Cores.Transversal.mk.sizeOf_spec groupCohomology.Cores.Transversal.mk.injEq Rep.coe_invariantsMap_apply Rep.tateH0Map_mk Rep.coe_tateHneg1Map_apply Representation.coe_normToInvariants_apply Representation.normBar_mk

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000
open CategoryTheory groupCohomology NumberField IsDedekindDomain M4aHerbrand ExtCitation
open scoped NumberField.PlaceDecomp

namespace IDLOCPlumb

section torsionHelper

end torsionHelper

section generic
universe u
variable {k : Type u} [CommRing k] {Γ H : Type u} [Group Γ] [Group H]

noncomputable def resCocycle₁ (r : H →* Γ) (A : Rep k Γ) (c : cocycles₁ A) : cocycles₁ (Rep.res r A) :=
  ⟨fun h => c (r h), (mem_cocycles₁_iff _).2 fun g h => by
    have := (mem_cocycles₁_iff (⇑c)).1 c.2 (r g) (r h)
    simpa [map_mul] using this⟩

@[scoped simp] lemma resCocycle₁_apply (r : H →* Γ) (A : Rep k Γ) (c : cocycles₁ A) (h : H) :
    resCocycle₁ r A c h = c (r h) := rfl

section cupLevel
variable {A B N : Rep k H}

end cupLevel

end generic

section kummer
variable (p : ℕ) [Fact p.Prime] (q : Nat.Primes) [Fact ((q : ℕ)).Prime]

end kummer

section inflate
variable (q : Nat.Primes) [Fact ((q : ℕ)).Prime]

end inflate

section theta
universe u
variable {k G : Type u} [CommRing k] [Group G] (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
  {M D N : Rep.{u} k G} (φ : M →ₗ[k] D →ₗ[k] N) (inv : continuousH2 r N →ₗ[k] k)

end theta

section bridge

end bridge

end IDLOCPlumb
p2m_reactivate "P2MW.S_NumberField_PlaceDecomp_exists_unit_inv_map_delta_res_eq_theta_localBridge.IDLOCPlumb"

