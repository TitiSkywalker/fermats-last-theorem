module
public import Mathlib
public import Definitions.Def_HeckeEis_BinaryFormRep
public import Definitions.Def_Gamma0CoeffCohomology
public import Definitions.Def_HeckeEis_EichlerIntegral
public import Theorems.Thm_HeckeEis_exists_isEichlerIntegral_isParabolicCocycle
public import Theorems.Thm_HeckeEis_eichlerShimuraMap_eq_coeffH1parMk
public import Theorems.Thm_HeckeEis_IsEichlerIntegral_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HeckeEis_eichlerShimuraMap_smul

set_option autoImplicit false

noncomputable section

namespace HeckeEis
p2m_export "HeckeEis" "binaryFormRepSL IsParabolicCocycle IsEquivariantPrimitiveWith IsEichlerIntegral eichlerShimuraMap exists_isEichlerIntegral_isParabolicCocycle eichlerShimuraMap_eq_coeffH1parMk IsEichlerIntegral.smul"
p2m_open "HeckeEis"

open UpperHalfPlane MvPolynomial CongruenceSubgroup
open scoped MatrixGroups ModularForm

namespace EichlerLinAux

variable {K : Type*} [CommRing K] {Γ : Subgroup SL(2, ℤ)} {V : Type*} [AddCommGroup V] [Module K V]
  {ρ : Representation K Γ V} {F G : ℍ → V}

private theorem _root_.HeckeEis.EichlerLinAux.smul (hF : IsEquivariantPrimitiveWith ρ F) (c : K) :
    IsEquivariantPrimitiveWith ρ (c • F) := fun γ =>
  ⟨c • hF.cocycle γ, fun τ => by
    rw [Pi.smul_apply, Pi.smul_apply, map_smul, ← hF.sub_eq_cocycle γ τ, smul_sub]⟩

p2m_export "HeckeEis.EichlerLinAux" "smul"
theorem cocycle_smul (hF : IsEquivariantPrimitiveWith ρ F) (c : K) :
    (smul hF c).cocycle = c • hF.cocycle := by
  funext γ
  change (c • F) ((γ : SL(2, ℤ)) • I) - ρ γ ((c • F) I) = c • (F _ - ρ γ (F I))
  rw [Pi.smul_apply, Pi.smul_apply, map_smul, smul_sub]

end EichlerLinAux

open EichlerLinAux in

theorem SolMain.essmul (n N : ℕ) [NeZero N] (c : ℂ) (f : CuspForm (Gamma0 N) ((n : ℤ) + 2)) :
    eichlerShimuraMap n N ⇑(c • f) = c • eichlerShimuraMap n N f := by
  obtain ⟨F, hEF, hF, hpF⟩ := exists_isEichlerIntegral_isParabolicCocycle N n f

  have hEcF : IsEichlerIntegral n (⇑(c • f)) (c • F) := hEF.smul c
  have hpcF : IsParabolicCocycle ((binaryFormRepSL ℂ n).comp (Gamma0 N).subtype) (smul hF c).cocycle := by
    intro γ hγ
    rw [cocycle_smul hF c, Pi.smul_apply]
    exact Submodule.smul_mem _ c (hpF γ hγ)
  rw [eichlerShimuraMap_eq_coeffH1parMk n N _ hEcF (smul hF c) hpcF,
    eichlerShimuraMap_eq_coeffH1parMk n N _ hEF hF hpF, ← map_smul]
  congr 1
  exact Subtype.ext (cocycle_smul hF c)

end HeckeEis

end

open scoped MatrixGroups ModularForm in
theorem solution (n N : ℕ) [NeZero N] (c : ℂ)
    (f : CuspForm (CongruenceSubgroup.Gamma0 N) ((n : ℤ) + 2)) :
    HeckeEis.eichlerShimuraMap n N ⇑(c • f) = c • HeckeEis.eichlerShimuraMap n N f :=
  HeckeEis.SolMain.essmul n N c f

