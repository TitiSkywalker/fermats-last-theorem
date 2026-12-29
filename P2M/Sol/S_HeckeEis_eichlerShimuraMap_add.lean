module
public import Mathlib
public import Definitions.Def_HeckeEis_BinaryFormRep
public import Definitions.Def_Gamma0CoeffCohomology
public import Definitions.Def_HeckeEis_EichlerIntegral
public import Theorems.Thm_HeckeEis_exists_isEichlerIntegral_isParabolicCocycle
public import Theorems.Thm_HeckeEis_eichlerShimuraMap_eq_coeffH1parMk
public import Theorems.Thm_HeckeEis_IsEichlerIntegral_add
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HeckeEis_eichlerShimuraMap_add

set_option autoImplicit false

noncomputable section

namespace HeckeEis
p2m_export "HeckeEis" "binaryFormRepSL IsParabolicCocycle IsEquivariantPrimitiveWith IsEichlerIntegral eichlerShimuraMap exists_isEichlerIntegral_isParabolicCocycle eichlerShimuraMap_eq_coeffH1parMk IsEichlerIntegral.add"
p2m_open "HeckeEis"

open UpperHalfPlane MvPolynomial CongruenceSubgroup
open scoped MatrixGroups ModularForm

namespace EichlerLinAux

variable {K : Type*} [CommRing K] {Γ : Subgroup SL(2, ℤ)} {V : Type*} [AddCommGroup V] [Module K V]
  {ρ : Representation K Γ V} {F G : ℍ → V}

private theorem _root_.HeckeEis.EichlerLinAux.add (hF : IsEquivariantPrimitiveWith ρ F) (hG : IsEquivariantPrimitiveWith ρ G) :
    IsEquivariantPrimitiveWith ρ (F + G) := fun γ =>
  ⟨hF.cocycle γ + hG.cocycle γ, fun τ => by
    rw [Pi.add_apply, Pi.add_apply, map_add, ← hF.sub_eq_cocycle γ τ, ← hG.sub_eq_cocycle γ τ]; abel⟩

p2m_export "HeckeEis.EichlerLinAux" "add"
theorem cocycle_add (hF : IsEquivariantPrimitiveWith ρ F) (hG : IsEquivariantPrimitiveWith ρ G) :
    (add hF hG).cocycle = hF.cocycle + hG.cocycle := by
  funext γ
  change (F + G) ((γ : SL(2, ℤ)) • I) - ρ γ ((F + G) I) = (F _ - ρ γ (F I)) + (G _ - ρ γ (G I))
  rw [Pi.add_apply, Pi.add_apply, map_add]
  abel

end EichlerLinAux

open EichlerLinAux in

theorem SolMain.esadd (n N : ℕ) [NeZero N] (f g : CuspForm (Gamma0 N) ((n : ℤ) + 2)) :
    eichlerShimuraMap n N ⇑(f + g) = eichlerShimuraMap n N f + eichlerShimuraMap n N g := by
  obtain ⟨F, hEF, hF, hpF⟩ := exists_isEichlerIntegral_isParabolicCocycle N n f
  obtain ⟨G, hEG, hG, hpG⟩ := exists_isEichlerIntegral_isParabolicCocycle N n g
  have hEFG : IsEichlerIntegral n (⇑(f + g)) (F + G) := by
    rw [CuspForm.coe_add]; exact hEF.add hEG
  have hpFG : IsParabolicCocycle ((binaryFormRepSL ℂ n).comp (Gamma0 N).subtype) (add hF hG).cocycle := by
    intro γ hγ
    rw [cocycle_add hF hG, Pi.add_apply]
    exact add_mem (hpF γ hγ) (hpG γ hγ)
  rw [eichlerShimuraMap_eq_coeffH1parMk n N _ hEFG (add hF hG) hpFG,
    eichlerShimuraMap_eq_coeffH1parMk n N _ hEF hF hpF, eichlerShimuraMap_eq_coeffH1parMk n N _ hEG hG hpG,
    ← map_add]
  congr 1
  exact Subtype.ext (cocycle_add hF hG)

end HeckeEis

end

open scoped MatrixGroups ModularForm in
theorem solution (n N : ℕ) [NeZero N]
    (f g : CuspForm (CongruenceSubgroup.Gamma0 N) ((n : ℤ) + 2)) :
    HeckeEis.eichlerShimuraMap n N ⇑(f + g) = HeckeEis.eichlerShimuraMap n N f + HeckeEis.eichlerShimuraMap n N g :=
  HeckeEis.SolMain.esadd n N f g

