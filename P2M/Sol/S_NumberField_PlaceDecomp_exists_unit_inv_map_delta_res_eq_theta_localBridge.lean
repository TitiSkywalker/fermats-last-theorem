import Mathlib
import Definitions.Def_GaloisRep_CompletionBridge
import Definitions.Def_ExtEndgame_ProductionDatum
import Definitions.Def_NumberField_PlaceDecompositionAction
import Definitions.Def_M4aHerbrand_IdeleClassVocab
import Definitions.Def_ExtCitation_LocalLevel_FundamentalClass
import P2M.Util
import Definitions.Def_ExtCitation_LocalLevelSubgroupsPD
import Definitions.Def_GroupCohomology_Kummer
import Definitions.Def_LocalRing_PrincipalUnits
import Definitions.Def_Mathlib_Algebra_Algebra_Hom
import P2M.Sol.S_NumberField_PlaceDecomp_mem_adicCompletionIntegers_iff_norm_le_one_and_natCast_mem_asIdeal_of_ringEquiv
import Definitions.Def_GroupCohomology_ContinuousH2
import Definitions.Def_GroupCohomology_Corestriction2
import Definitions.Def_GroupCohomology_TateCohomology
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

