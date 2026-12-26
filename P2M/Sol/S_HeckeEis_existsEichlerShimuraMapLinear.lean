module
public import Mathlib
public import Definitions.Def_HeckeEis_BinaryFormRep
public import Definitions.Def_Gamma0CoeffCohomology
public import Definitions.Def_HeckeEis_EichlerIntegral
public import Theorems.Thm_HeckeEis_eichlerShimuraMap_add
public import Theorems.Thm_HeckeEis_eichlerShimuraMap_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HeckeEis_existsEichlerShimuraMapLinear

set_option autoImplicit false

noncomputable section

namespace HeckeEis
p2m_export "HeckeEis" "binaryFormRepSL coeffH1par eichlerShimuraMap eichlerShimuraMap_add eichlerShimuraMap_smul"
p2m_open "HeckeEis"

open UpperHalfPlane MvPolynomial CongruenceSubgroup
open scoped MatrixGroups ModularForm

theorem SolMain.lin (n N : ℕ) [NeZero N] :
    ∃ ES : CuspForm (Gamma0 N) ((n : ℤ) + 2) →ₗ[ℂ] coeffH1par ((binaryFormRepSL ℂ n).comp (Gamma0 N).subtype),
      ∀ f : CuspForm (Gamma0 N) ((n : ℤ) + 2), ES f = eichlerShimuraMap n N f :=
  ⟨{ toFun := fun f => eichlerShimuraMap n N ⇑f,
      map_add' := fun f g => eichlerShimuraMap_add n N f g,
      map_smul' := fun c f => by rw [RingHom.id_apply]; exact eichlerShimuraMap_smul n N c f },
    fun _ => rfl⟩

end HeckeEis

end

open scoped MatrixGroups ModularForm in
theorem solution (n N : ℕ) [NeZero N] :
    ∃ ES : CuspForm (CongruenceSubgroup.Gamma0 N) ((n : ℤ) + 2) →ₗ[ℂ] HeckeEis.coeffH1par ((HeckeEis.binaryFormRepSL ℂ n).comp (CongruenceSubgroup.Gamma0 N).subtype),
      ∀ f : CuspForm (CongruenceSubgroup.Gamma0 N) ((n : ℤ) + 2), ES f = HeckeEis.eichlerShimuraMap n N f :=
  HeckeEis.SolMain.lin n N

