module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_TwoCocycle
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Theorems.Thm_MvFormalGroup_eq_zero_of_addCoboundary_eq_zero_of_finrank_quotient_span_nthSeries_eq_pow
public import Theorems.Thm_MvFormalGroup_exists_eq_subst_and_eq_addCoboundary_of_subst_eq_addCoboundary_of_mem_span
public import Theorems.Thm_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_mem_span_varpi_of_addCoboundary_mem_of_not_and
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_isSymmTwoCocycle_subst_act_and_subst_act_add
public import Theorems.Thm_CerednikDrinfeld_SpecialFormalODModule_exists_eq_addCoboundary_of_subst_varpi_eq_addCoboundary_of_coeff_eq_zero
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_connectingSum_smul_add_and_addCoboundary_and_subst_act_and_addCoboundary_eq_subst_nthSeries_and_mem_span
public import Theorems.Thm_MvFormalGroup_mem_span_X_pow_of_addCoboundary_mem_span_of_coeff_single_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary
attribute [-instance] instTopologicallyFGOfFiniteType
attribute [-simp] MvPowerSeries.kw_coeff_pderiv FormalGroup.nthSeries_zero FormalGroup.evalNSMul_zero

set_option autoImplicit false

universe u

open MvPowerSeries

namespace MvFormalGroup
p2m_export "MvFormalGroup" "coeff_single_subst hasSubst_elim constantCoeff_subst_elim subst_elim_assoc subst_elim_comm IsComm hasSubst_toPowerSeries map nthSeries linearPart toPowerSeries constantCoeff_eq_zero addCoboundary IsSymmTwoCocycle map_ringHom_id eq_zero_of_addCoboundary_eq_zero_of_finrank_quotient_span_nthSeries_eq_pow exists_eq_subst_and_eq_addCoboundary_of_subst_eq_addCoboundary_of_mem_span Cob.PA"
p2m_open "MvFormalGroup"

variable {g : ℕ} {R : Type*} [CommRing R]

namespace C1Kit

variable {τ : Type*} (F : MvFormalGroup g R) {Γ : MvPowerSeries (Fin g ⊕ Fin g) R}

end C1Kit

end MvFormalGroup

namespace MvFormalGroup
p2m_export "MvFormalGroup" "coeff_single_subst hasSubst_elim constantCoeff_subst_elim subst_elim_assoc subst_elim_comm IsComm hasSubst_toPowerSeries map nthSeries linearPart toPowerSeries constantCoeff_eq_zero addCoboundary IsSymmTwoCocycle map_ringHom_id eq_zero_of_addCoboundary_eq_zero_of_finrank_quotient_span_nthSeries_eq_pow exists_eq_subst_and_eq_addCoboundary_of_subst_eq_addCoboundary_of_mem_span Cob.PA"
namespace C1Kit
p2m_open "MvFormalGroup"

variable {g : ℕ} {R : Type*} [CommRing R] (F : MvFormalGroup g R) {Γ : MvPowerSeries (Fin g ⊕ Fin g) R}

noncomputable abbrev inL (φ : Fin g → MvPowerSeries (Fin g) R) : Fin g → MvPowerSeries (Fin g ⊕ Fin g) R :=
  fun i => subst (fun m => (X (Sum.inl m) : MvPowerSeries (Fin g ⊕ Fin g) R)) (φ i)

noncomputable abbrev inR (φ : Fin g → MvPowerSeries (Fin g) R) : Fin g → MvPowerSeries (Fin g ⊕ Fin g) R :=
  fun i => subst (fun m => (X (Sum.inr m) : MvPowerSeries (Fin g ⊕ Fin g) R)) (φ i)

theorem hasSubst_XL : HasSubst (fun m => (X (Sum.inl m) : MvPowerSeries (Fin g ⊕ Fin g) R)) :=
  hasSubst_of_constantCoeff_zero fun _ => constantCoeff_X _

theorem hasSubst_XR : HasSubst (fun m => (X (Sum.inr m) : MvPowerSeries (Fin g ⊕ Fin g) R)) :=
  hasSubst_of_constantCoeff_zero fun _ => constantCoeff_X _

variable {φ ψ : Fin g → MvPowerSeries (Fin g) R}

theorem constantCoeff_inL (hφ : ∀ i, (φ i).constantCoeff = 0) (i : Fin g) :
    (inL φ i).constantCoeff = 0 :=
  constantCoeff_subst_eq_zero hasSubst_XL (fun _ => constantCoeff_X _) (hφ i)

theorem constantCoeff_inR (hφ : ∀ i, (φ i).constantCoeff = 0) (i : Fin g) :
    (inR φ i).constantCoeff = 0 :=
  constantCoeff_subst_eq_zero hasSubst_XR (fun _ => constantCoeff_X _) (hφ i)

end MvFormalGroup.C1Kit

namespace CerednikDrinfeld p2m_export "CerednikDrinfeld" "Zp2 FormalODModule FormalODModule.act_natCast SpecialFormalODModule SpecialFormalODModule.exists_smul_add_smul_mem_span_varpi_of_addCoboundary_mem_of_not_and FormalODModule.isSymmTwoCocycle_subst_act_and_subst_act_add SpecialFormalODModule.exists_eq_addCoboundary_of_subst_varpi_eq_addCoboundary_of_coeff_eq_zero" namespace FormalODModule p2m_export "CerednikDrinfeld.FormalODModule" "map act_natCast Lie lieAct lieZero lieOne varpi_comp_act F varpi act_mul varpi_comp_varpi isLawHom_act act_add act_one isComm act isLawHom_varpi isSymmTwoCocycle_subst_act_and_subst_act_add" end CerednikDrinfeld.FormalODModule
namespace MvFormalGroup
p2m_export "MvFormalGroup" "coeff_single_subst hasSubst_elim constantCoeff_subst_elim subst_elim_assoc subst_elim_comm IsComm hasSubst_toPowerSeries map nthSeries linearPart toPowerSeries constantCoeff_eq_zero addCoboundary IsSymmTwoCocycle map_ringHom_id eq_zero_of_addCoboundary_eq_zero_of_finrank_quotient_span_nthSeries_eq_pow exists_eq_subst_and_eq_addCoboundary_of_subst_eq_addCoboundary_of_mem_span Cob.PA"
namespace C1Kit
p2m_open "MvFormalGroup"

variable {g : ℕ} {R : Type*} [CommRing R] (F : MvFormalGroup g R) {Γ : MvPowerSeries (Fin g ⊕ Fin g) R}
variable {φ ψ : Fin g → MvPowerSeries (Fin g) R}

theorem subst_subst_pull {τ : Type*} {T : Fin g ⊕ Fin g → MvPowerSeries τ R} (hT : HasSubst T)
    (hφ : ∀ i, (φ i).constantCoeff = 0) (f : MvPowerSeries (Fin g ⊕ Fin g) R) :
    subst T (subst (Sum.elim (inL φ) (inR φ)) f)
      = subst (Sum.elim (fun i => subst (fun m => T (Sum.inl m)) (φ i))
          fun i => subst (fun m => T (Sum.inr m)) (φ i)) f := by
  rw [subst_comp_subst_apply (hasSubst_elim (constantCoeff_inL hφ) (constantCoeff_inR hφ)) hT]
  congr 1
  funext s; rcases s with j | j
  · show subst T (subst _ (φ j)) = _
    rw [subst_comp_subst_apply hasSubst_XL hT]
    congr 1; funext m; exact subst_X hT _
  · show subst T (subst _ (φ j)) = _
    rw [subst_comp_subst_apply hasSubst_XR hT]
    congr 1; funext m; exact subst_X hT _

theorem pull_comp (hφ : ∀ i, (φ i).constantCoeff = 0) (hψ : ∀ i, (ψ i).constantCoeff = 0)
    (f : MvPowerSeries (Fin g ⊕ Fin g) R) :
    subst (Sum.elim (inL fun i => subst ψ (φ i)) (inR fun i => subst ψ (φ i))) f
      = subst (Sum.elim (inL ψ) (inR ψ)) (subst (Sum.elim (inL φ) (inR φ)) f) := by
  rw [subst_subst_pull (hasSubst_elim (constantCoeff_inL hψ) (constantCoeff_inR hψ)) hφ]
  congr 1
  funext s; rcases s with j | j
  · show subst _ (subst ψ (φ j)) = _
    rw [subst_comp_subst_apply (hasSubst_of_constantCoeff_zero hψ) hasSubst_XL]
    rfl
  · show subst _ (subst ψ (φ j)) = _
    rw [subst_comp_subst_apply (hasSubst_of_constantCoeff_zero hψ) hasSubst_XR]
    rfl

section ThreeBlocks

noncomputable abbrev B1 : Fin g → MvPowerSeries (Fin g ⊕ (Fin g ⊕ Fin g)) R := fun l => X (Sum.inl l)
noncomputable abbrev B2 : Fin g → MvPowerSeries (Fin g ⊕ (Fin g ⊕ Fin g)) R := fun l => X (Sum.inr (Sum.inl l))
noncomputable abbrev B3 : Fin g → MvPowerSeries (Fin g ⊕ (Fin g ⊕ Fin g)) R := fun l => X (Sum.inr (Sum.inr l))

theorem cB1 (l : Fin g) : ((B1 : Fin g → MvPowerSeries (Fin g ⊕ (Fin g ⊕ Fin g)) R) l).constantCoeff = 0 :=
  constantCoeff_X _
theorem cB2 (l : Fin g) : ((B2 : Fin g → MvPowerSeries (Fin g ⊕ (Fin g ⊕ Fin g)) R) l).constantCoeff = 0 :=
  constantCoeff_X _
theorem cB3 (l : Fin g) : ((B3 : Fin g → MvPowerSeries (Fin g ⊕ (Fin g ⊕ Fin g)) R) l).constantCoeff = 0 :=
  constantCoeff_X _

end ThreeBlocks

theorem pull_addCoboundary (hφ : ∀ i, (φ i).constantCoeff = 0)
    (hφF : ∀ i, subst F.toPowerSeries (φ i) = subst (Sum.elim (inL φ) (inR φ)) (F.toPowerSeries i))
    (g₁ : MvPowerSeries (Fin g) R) :
    subst (Sum.elim (inL φ) (inR φ)) (F.addCoboundary g₁) = F.addCoboundary (subst φ g₁) := by
  have hP : HasSubst (Sum.elim (inL φ) (inR φ)) := hasSubst_elim (constantCoeff_inL hφ) (constantCoeff_inR hφ)
  have hφs : HasSubst φ := hasSubst_of_constantCoeff_zero hφ
  rw [addCoboundary, addCoboundary, subst_sub hP, subst_sub hP,
    subst_comp_subst_apply F.hasSubst_toPowerSeries hP, subst_comp_subst_apply hasSubst_XL hP,
    subst_comp_subst_apply hasSubst_XR hP, subst_comp_subst_apply hφs F.hasSubst_toPowerSeries,
    subst_comp_subst_apply hφs hasSubst_XL, subst_comp_subst_apply hφs hasSubst_XR]
  congr 2
  · congr 1; funext i; exact (hφF i).symm
  · congr 1; funext m; exact subst_X hP _
  · congr 1; funext m; exact subst_X hP _

end MvFormalGroup.C1Kit

namespace MvFormalGroup
p2m_export "MvFormalGroup" "coeff_single_subst hasSubst_elim constantCoeff_subst_elim subst_elim_assoc subst_elim_comm IsComm hasSubst_toPowerSeries map nthSeries linearPart toPowerSeries constantCoeff_eq_zero addCoboundary IsSymmTwoCocycle map_ringHom_id eq_zero_of_addCoboundary_eq_zero_of_finrank_quotient_span_nthSeries_eq_pow exists_eq_subst_and_eq_addCoboundary_of_subst_eq_addCoboundary_of_mem_span Cob.PA"
namespace C1Kit
p2m_open "MvFormalGroup"

variable {g : ℕ} {R : Type*} [CommRing R] {φ : Fin g → MvPowerSeries (Fin g) R}

theorem hasSubst_pull (hφ : ∀ i, (φ i).constantCoeff = 0) : HasSubst (Sum.elim (inL φ) (inR φ)) :=
  hasSubst_elim (constantCoeff_inL hφ) (constantCoeff_inR hφ)

theorem pull_smul_add (hφ : ∀ i, (φ i).constantCoeff = 0) (c : R) (Γ Γ' : MvPowerSeries (Fin g ⊕ Fin g) R) :
    subst (Sum.elim (inL φ) (inR φ)) (c • Γ + Γ')
      = c • subst (Sum.elim (inL φ) (inR φ)) Γ + subst (Sum.elim (inL φ) (inR φ)) Γ' := by
  rw [← coe_substAlgHom (hasSubst_pull hφ), map_add, map_smul]

theorem pull_add (hφ : ∀ i, (φ i).constantCoeff = 0) (Γ Γ' : MvPowerSeries (Fin g ⊕ Fin g) R) :
    subst (Sum.elim (inL φ) (inR φ)) (Γ + Γ') = subst (Sum.elim (inL φ) (inR φ)) Γ + subst (Sum.elim (inL φ) (inR φ)) Γ' :=
  subst_add (hasSubst_pull hφ) Γ Γ'

theorem pull_smul (hφ : ∀ i, (φ i).constantCoeff = 0) (c : R) (Γ : MvPowerSeries (Fin g ⊕ Fin g) R) :
    subst (Sum.elim (inL φ) (inR φ)) (c • Γ) = c • subst (Sum.elim (inL φ) (inR φ)) Γ := by
  rw [← coe_substAlgHom (hasSubst_pull hφ), map_smul]

end MvFormalGroup.C1Kit

namespace MvFormalGroup
p2m_export "MvFormalGroup" "coeff_single_subst hasSubst_elim constantCoeff_subst_elim subst_elim_assoc subst_elim_comm IsComm hasSubst_toPowerSeries map nthSeries linearPart toPowerSeries constantCoeff_eq_zero addCoboundary IsSymmTwoCocycle map_ringHom_id eq_zero_of_addCoboundary_eq_zero_of_finrank_quotient_span_nthSeries_eq_pow exists_eq_subst_and_eq_addCoboundary_of_subst_eq_addCoboundary_of_mem_span Cob.PA"
namespace C1Kit
p2m_open "MvFormalGroup"

variable {g : ℕ} {R : Type*} [CommRing R] (F : MvFormalGroup g R)

theorem addCoboundary_add (g₁ g₂ : MvPowerSeries (Fin g) R) :
    F.addCoboundary (g₁ + g₂) = F.addCoboundary g₁ + F.addCoboundary g₂ := by
  simp only [addCoboundary, subst_add F.hasSubst_toPowerSeries, subst_add hasSubst_XL, subst_add hasSubst_XR]
  ring

theorem addCoboundary_neg (g₁ : MvPowerSeries (Fin g) R) :
    F.addCoboundary (-g₁) = -F.addCoboundary g₁ := by
  simp only [addCoboundary, ← coe_substAlgHom F.hasSubst_toPowerSeries, ← coe_substAlgHom hasSubst_XL,
    ← coe_substAlgHom hasSubst_XR, map_neg]
  ring

end MvFormalGroup.C1Kit

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Zp2 FormalODModule FormalODModule.act_natCast SpecialFormalODModule SpecialFormalODModule.exists_smul_add_smul_mem_span_varpi_of_addCoboundary_mem_of_not_and FormalODModule.isSymmTwoCocycle_subst_act_and_subst_act_add SpecialFormalODModule.exists_eq_addCoboundary_of_subst_varpi_eq_addCoboundary_of_coeff_eq_zero"
namespace FormalODModule
p2m_export "CerednikDrinfeld.FormalODModule" "map act_natCast Lie lieAct lieZero lieOne varpi_comp_act F varpi act_mul varpi_comp_varpi isLawHom_act act_add act_one isComm act isLawHom_varpi isSymmTwoCocycle_subst_act_and_subst_act_add"
p2m_open "CerednikDrinfeld.FormalODModule CerednikDrinfeld"

p2m_open "MvPowerSeries MvFormalGroup P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.MvFormalGroup P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.MvFormalGroup.C1Kit CerednikDrinfeld P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.CerednikDrinfeld CerednikDrinfeld.SpecialFormal"

variable {q : ℕ} [Fact q.Prime] {k : Type u} [Field k]

end CerednikDrinfeld.FormalODModule

namespace C1cKit

open WittVector

variable (q : ℕ) [hq : Fact q.Prime]

end C1cKit

namespace MvFormalGroup
p2m_export "MvFormalGroup" "coeff_single_subst hasSubst_elim constantCoeff_subst_elim subst_elim_assoc subst_elim_comm IsComm hasSubst_toPowerSeries map nthSeries linearPart toPowerSeries constantCoeff_eq_zero addCoboundary IsSymmTwoCocycle map_ringHom_id eq_zero_of_addCoboundary_eq_zero_of_finrank_quotient_span_nthSeries_eq_pow exists_eq_subst_and_eq_addCoboundary_of_subst_eq_addCoboundary_of_mem_span Cob.PA"
p2m_open "MvFormalGroup"

namespace C1Kit

variable {g : ℕ} {R : Type*} [CommRing R] (F : MvFormalGroup g R)

theorem addCoboundary_zero : F.addCoboundary 0 = 0 := by
  rw [addCoboundary, ← coe_substAlgHom F.hasSubst_toPowerSeries, ← coe_substAlgHom hasSubst_XL,
    ← coe_substAlgHom hasSubst_XR, map_zero, map_zero, map_zero, sub_zero, sub_zero]

theorem addCoboundary_smul (c : R) (h : MvPowerSeries (Fin g) R) :
    F.addCoboundary (c • h) = c • F.addCoboundary h := by
  rw [addCoboundary, addCoboundary, subst_smul F.hasSubst_toPowerSeries, subst_smul hasSubst_XL,
    subst_smul hasSubst_XR, smul_sub, smul_sub]

end C1Kit

variable {g : ℕ} {R : Type*} [CommRing R]

private def _root_.MvFormalGroup.Cob (F : MvFormalGroup g R) (Γ Γ' : MvPowerSeries (Fin g ⊕ Fin g) R) : Prop :=
  ∃ h : MvPowerSeries (Fin g) R, h.constantCoeff = 0 ∧ Γ = Γ' + F.addCoboundary h

p2m_export "MvFormalGroup" "Cob"
namespace Cob

open MvFormalGroup.C1Kit

variable {F : MvFormalGroup g R}
variable {Γ Γ' Γ'' Δ Δ' : MvPowerSeries (Fin g ⊕ Fin g) R}

private theorem _root_.MvFormalGroup.Cob.of_eq (h : Γ = Γ') : F.Cob Γ Γ' := ⟨0, map_zero _, by rw [addCoboundary_zero, add_zero]; exact h⟩

p2m_export "MvFormalGroup.Cob" "of_eq"
private theorem _root_.MvFormalGroup.Cob.rfl' : F.Cob Γ Γ := of_eq rfl

p2m_export "MvFormalGroup.Cob" "rfl'"
private theorem _root_.MvFormalGroup.Cob.trans (h₁ : F.Cob Γ Γ') (h₂ : F.Cob Γ' Γ'') : F.Cob Γ Γ'' := by
  obtain ⟨a, ha, ea⟩ := h₁
  obtain ⟨b, hb, eb⟩ := h₂
  refine ⟨b + a, by rw [map_add, ha, hb, add_zero], ?_⟩
  rw [addCoboundary_add, ea, eb, add_assoc]

p2m_export "MvFormalGroup.Cob" "trans"
private theorem _root_.MvFormalGroup.Cob.symm (h₁ : F.Cob Γ Γ') : F.Cob Γ' Γ := by
  obtain ⟨a, ha, ea⟩ := h₁
  refine ⟨-a, by rw [map_neg, ha, neg_zero], ?_⟩
  rw [addCoboundary_neg, ea]; ring

p2m_export "MvFormalGroup.Cob" "symm"
private theorem _root_.MvFormalGroup.Cob.add (h₁ : F.Cob Γ Γ') (h₂ : F.Cob Δ Δ') : F.Cob (Γ + Δ) (Γ' + Δ') := by
  obtain ⟨a, ha, ea⟩ := h₁
  obtain ⟨b, hb, eb⟩ := h₂
  refine ⟨a + b, by rw [map_add, ha, hb, add_zero], ?_⟩
  rw [addCoboundary_add, ea, eb]; ring

p2m_export "MvFormalGroup.Cob" "add"
private theorem _root_.MvFormalGroup.Cob.smul (c : R) (h₁ : F.Cob Γ Γ') : F.Cob (c • Γ) (c • Γ') := by
  obtain ⟨a, ha, ea⟩ := h₁
  refine ⟨c • a, by rw [MvPowerSeries.constantCoeff_smul, ha, smul_zero], ?_⟩
  rw [addCoboundary_smul, ea, smul_add]

p2m_export "MvFormalGroup.Cob" "smul"
private theorem _root_.MvFormalGroup.Cob.pull {φ : Fin g → MvPowerSeries (Fin g) R} (hφ : ∀ i, (φ i).constantCoeff = 0)
    (hφF : ∀ i, subst F.toPowerSeries (φ i) = subst (Sum.elim (inL φ) (inR φ)) (F.toPowerSeries i))
    (h₁ : F.Cob Γ Γ') :
    F.Cob (subst (Sum.elim (inL φ) (inR φ)) Γ) (subst (Sum.elim (inL φ) (inR φ)) Γ') := by
  obtain ⟨a, ha, ea⟩ := h₁
  refine ⟨subst φ a, constantCoeff_subst_eq_zero (hasSubst_of_constantCoeff_zero hφ) hφ ha, ?_⟩
  rw [ea, pull_add hφ, pull_addCoboundary F hφ hφF]

p2m_export "MvFormalGroup.Cob" "pull"
end Cob

namespace C1Kit

variable (F : MvFormalGroup g R)

theorem IsSymmTwoCocycle.add' {Γ Γ' : MvPowerSeries (Fin g ⊕ Fin g) R} (hΓ : F.IsSymmTwoCocycle Γ)
    (hΓ' : F.IsSymmTwoCocycle Γ') : F.IsSymmTwoCocycle (Γ + Γ') where
  constantCoeff_eq_zero := by rw [map_add, hΓ.constantCoeff_eq_zero, hΓ'.constantCoeff_eq_zero, add_zero]
  symm := by
    have hswap : HasSubst (Sum.elim
        (fun j => (X (Sum.inr j) : MvPowerSeries (Fin g ⊕ Fin g) R)) fun j => X (Sum.inl j)) :=
      hasSubst_of_constantCoeff_zero (by rintro (j | j) <;> simp)
    rw [subst_add hswap, hΓ.symm, hΓ'.symm]
  cocycle := by
    have hB12 : HasSubst (Sum.elim (B1 (g := g) (R := R)) B2) := hasSubst_elim cB1 cB2
    have hB23 : HasSubst (Sum.elim (B2 (g := g) (R := R)) B3) := hasSubst_elim cB2 cB3
    have hA : HasSubst (Sum.elim (fun j => subst (Sum.elim (B1 (g := g) (R := R)) B2) (F.toPowerSeries j)) B3) :=
      hasSubst_elim (constantCoeff_subst_elim F cB1 cB2) cB3
    have hA' : HasSubst (Sum.elim B1 fun j => subst (Sum.elim (B2 (g := g) (R := R)) B3) (F.toPowerSeries j)) :=
      hasSubst_elim cB1 (constantCoeff_subst_elim F cB2 cB3)
    show subst (Sum.elim (fun j => subst (Sum.elim B1 B2) (F.toPowerSeries j)) B3) _
        + subst (Sum.elim B1 B2) _
        = subst (Sum.elim B1 fun j => subst (Sum.elim B2 B3) (F.toPowerSeries j)) _ + subst (Sum.elim B2 B3) _
    rw [subst_add hA, subst_add hB12, subst_add hA', subst_add hB23]
    have h1 := hΓ.cocycle
    have h2 := hΓ'.cocycle
    linear_combination h1 + h2

theorem IsSymmTwoCocycle.smul' (c : R) {Γ : MvPowerSeries (Fin g ⊕ Fin g) R} (hΓ : F.IsSymmTwoCocycle Γ) :
    F.IsSymmTwoCocycle (c • Γ) where
  constantCoeff_eq_zero := by rw [MvPowerSeries.constantCoeff_smul, hΓ.constantCoeff_eq_zero, smul_zero]
  symm := by
    have hswap : HasSubst (Sum.elim
        (fun j => (X (Sum.inr j) : MvPowerSeries (Fin g ⊕ Fin g) R)) fun j => X (Sum.inl j)) :=
      hasSubst_of_constantCoeff_zero (by rintro (j | j) <;> simp)
    rw [subst_smul hswap, hΓ.symm]
  cocycle := by
    have hB12 : HasSubst (Sum.elim (B1 (g := g) (R := R)) B2) := hasSubst_elim cB1 cB2
    have hB23 : HasSubst (Sum.elim (B2 (g := g) (R := R)) B3) := hasSubst_elim cB2 cB3
    have hA : HasSubst (Sum.elim (fun j => subst (Sum.elim (B1 (g := g) (R := R)) B2) (F.toPowerSeries j)) B3) :=
      hasSubst_elim (constantCoeff_subst_elim F cB1 cB2) cB3
    have hA' : HasSubst (Sum.elim B1 fun j => subst (Sum.elim (B2 (g := g) (R := R)) B3) (F.toPowerSeries j)) :=
      hasSubst_elim cB1 (constantCoeff_subst_elim F cB2 cB3)
    show subst (Sum.elim (fun j => subst (Sum.elim B1 B2) (F.toPowerSeries j)) B3) _
        + subst (Sum.elim B1 B2) _
        = subst (Sum.elim B1 fun j => subst (Sum.elim B2 B3) (F.toPowerSeries j)) _ + subst (Sum.elim B2 B3) _
    rw [subst_smul hA, subst_smul hB12, subst_smul hA', subst_smul hB23, ← smul_add, ← smul_add, hΓ.cocycle]

end C1Kit

end MvFormalGroup

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Zp2 FormalODModule FormalODModule.act_natCast SpecialFormalODModule SpecialFormalODModule.exists_smul_add_smul_mem_span_varpi_of_addCoboundary_mem_of_not_and FormalODModule.isSymmTwoCocycle_subst_act_and_subst_act_add SpecialFormalODModule.exists_eq_addCoboundary_of_subst_varpi_eq_addCoboundary_of_coeff_eq_zero"
namespace FormalODModule
p2m_export "CerednikDrinfeld.FormalODModule" "map act_natCast Lie lieAct lieZero lieOne varpi_comp_act F varpi act_mul varpi_comp_varpi isLawHom_act act_add act_one isComm act isLawHom_varpi isSymmTwoCocycle_subst_act_and_subst_act_add"
p2m_open "CerednikDrinfeld.FormalODModule CerednikDrinfeld"

p2m_open "MvPowerSeries MvFormalGroup P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.MvFormalGroup P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.MvFormalGroup.C1Kit CerednikDrinfeld P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.CerednikDrinfeld CerednikDrinfeld.SpecialFormal"

variable {q : ℕ} [Fact q.Prime] {k : Type u} [Field k]

private noncomputable abbrev _root_.CerednikDrinfeld.FormalODModule.PA (X₀ : FormalODModule q k) (a : Zp2 q) (Γ : MvPowerSeries (Fin 2 ⊕ Fin 2) k) :
    MvPowerSeries (Fin 2 ⊕ Fin 2) k :=
  subst (Sum.elim (inL (X₀.act a)) (inR (X₀.act a))) Γ

p2m_export "CerednikDrinfeld.FormalODModule" "PA"
variable (X₀ : FormalODModule q k)

private theorem _root_.MvFormalGroup.Cob.PA {Γ Γ' : MvPowerSeries (Fin 2 ⊕ Fin 2) k} (a : Zp2 q) (h : X₀.F.Cob Γ Γ') :
    X₀.F.Cob (X₀.PA a Γ) (X₀.PA a Γ') :=
  h.pull (X₀.isLawHom_act a).1 (X₀.isLawHom_act a).2

p2m_alias "P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.MvFormalGroup.Cob.PA" "MvFormalGroup.Cob.PA"
end CerednikDrinfeld.FormalODModule

namespace MvFormalGroup
p2m_export "MvFormalGroup" "coeff_single_subst hasSubst_elim constantCoeff_subst_elim subst_elim_assoc subst_elim_comm IsComm hasSubst_toPowerSeries map nthSeries linearPart toPowerSeries constantCoeff_eq_zero addCoboundary IsSymmTwoCocycle map_ringHom_id eq_zero_of_addCoboundary_eq_zero_of_finrank_quotient_span_nthSeries_eq_pow exists_eq_subst_and_eq_addCoboundary_of_subst_eq_addCoboundary_of_mem_span Cob.PA"
namespace C1Kit
p2m_open "MvFormalGroup"
variable {g : ℕ} {R : Type*} [CommRing R] (F : MvFormalGroup g R)
theorem addCoboundary_sub' (g₁ g₂ : MvPowerSeries (Fin g) R) :
    F.addCoboundary (g₁ - g₂) = F.addCoboundary g₁ - F.addCoboundary g₂ := by
  rw [sub_eq_add_neg, addCoboundary_add, addCoboundary_neg, ← sub_eq_add_neg]
end MvFormalGroup.C1Kit

namespace MvFormalGroup
p2m_export "MvFormalGroup" "coeff_single_subst hasSubst_elim constantCoeff_subst_elim subst_elim_assoc subst_elim_comm IsComm hasSubst_toPowerSeries map nthSeries linearPart toPowerSeries constantCoeff_eq_zero addCoboundary IsSymmTwoCocycle map_ringHom_id eq_zero_of_addCoboundary_eq_zero_of_finrank_quotient_span_nthSeries_eq_pow exists_eq_subst_and_eq_addCoboundary_of_subst_eq_addCoboundary_of_mem_span Cob.PA"
namespace C1Kit
p2m_open "MvFormalGroup"
section Peel

variable {σ R : Type*} [CommRing R]

theorem mem_span_X_image [DecidableEq σ] (T : Finset σ) :
    ∀ f : MvPowerSeries σ R, (∀ d : σ →₀ ℕ, (∀ s ∈ T, d s = 0) → coeff d f = 0) →
      f ∈ Ideal.span ((fun s => (X s : MvPowerSeries σ R)) '' (T : Set σ)) := by
  induction T using Finset.induction_on with
  | empty =>
    intro f hf
    have h0 : f = 0 := by
      ext d
      rw [map_zero]
      exact hf d (fun s hs => absurd hs (Finset.notMem_empty s))
    rw [h0]
    exact Ideal.zero_mem _
  | @insert s T hs ih =>
    intro f hf

    let f₀ : MvPowerSeries σ R := fun d => if d s = 0 then coeff d f else 0
    have hf₀ : ∀ d, coeff d f₀ = if d s = 0 then coeff d f else 0 := fun d => rfl
    have hdvd : (X s : MvPowerSeries σ R) ∣ f - f₀ := by
      rw [X_dvd_iff]
      intro d hd
      rw [map_sub, hf₀, if_pos hd, sub_self]
    obtain ⟨q, hq⟩ := hdvd
    have hmem₀ : f₀ ∈ Ideal.span ((fun s => (X s : MvPowerSeries σ R)) '' (T : Set σ)) := by
      apply ih
      intro d hd
      rw [hf₀]
      split_ifs with hds
      · exact hf d (fun t ht => by
          rcases Finset.mem_insert.mp ht with rfl | ht
          · exact hds
          · exact hd t ht)
      · rfl
    have hsub : Ideal.span ((fun s => (X s : MvPowerSeries σ R)) '' (T : Set σ)) ≤
        Ideal.span ((fun s => (X s : MvPowerSeries σ R)) '' ((insert s T : Finset σ) : Set σ)) := by
      apply Ideal.span_mono
      apply Set.image_mono
      simp
    have hX : (X s : MvPowerSeries σ R) ∈
        Ideal.span ((fun s => (X s : MvPowerSeries σ R)) '' ((insert s T : Finset σ) : Set σ)) :=
      Ideal.subset_span ⟨s, by simp, rfl⟩
    have hf01 : f = f₀ + X s * q := by rw [← hq]; ring
    rw [hf01]
    exact Ideal.add_mem _ (hsub hmem₀) (Ideal.mul_mem_right _ _ hX)

theorem mem_span_range_X_of_constantCoeff [Fintype σ] {f : MvPowerSeries σ R}
    (hf : constantCoeff f = 0) :
    f ∈ Ideal.span (Set.range (X : σ → MvPowerSeries σ R)) := by
  classical
  have h := mem_span_X_image (R := R) (Finset.univ : Finset σ) f (fun d hd => by
    have hd0 : d = 0 := Finsupp.ext fun s => hd s (Finset.mem_univ s)
    rw [hd0, coeff_zero_eq_constantCoeff_apply, hf])
  simpa using h

theorem subst_mem_span_of_constantCoeff [Fintype σ] {τ : Type*} {a : σ → MvPowerSeries τ R}
    (ha : HasSubst a) {f : MvPowerSeries σ R} (hf : constantCoeff f = 0) :
    subst a f ∈ Ideal.span (Set.range a) := by
  obtain ⟨c, hc⟩ := Ideal.mem_span_range_iff_exists_fun.mp (mem_span_range_X_of_constantCoeff hf)
  rw [← hc, ← coe_substAlgHom ha, map_sum]
  refine Ideal.sum_mem _ fun s _ => ?_
  rw [map_mul, coe_substAlgHom ha, subst_X ha]
  exact Ideal.mul_mem_left _ _ (Ideal.subset_span ⟨s, rfl⟩)

end Peel

end MvFormalGroup.C1Kit

namespace KerPiSmooth

p2m_open "MvPowerSeries MvFormalGroup P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.MvFormalGroup P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.MvFormalGroup.C1Kit CerednikDrinfeld P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalODModule P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.CerednikDrinfeld.FormalODModule"

theorem smooth_case {q : ℕ} [Fact q.Prime] {k : Type u} [Field k] [CharP k q] [IsAlgClosed k]
    {j₀ : Zp2 q →+* k} (X₀ : SpecialFormalODModule q j₀)
    (hsmooth : ¬ ((∀ m ∈ X₀.toFormalODModule.lieZero j₀,
        Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0) ∧
      (∀ m ∈ X₀.toFormalODModule.lieOne j₀,
        Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0)))
    (χ : Zp2 q →+* k) (Γ Γ' : MvPowerSeries (Fin 2 ⊕ Fin 2) k)
    (hΓ : X₀.F.IsSymmTwoCocycle Γ) (hΓ' : X₀.F.IsSymmTwoCocycle Γ')
    (hΓt : ∀ a : Zp2 q, ∃ g : MvPowerSeries (Fin 2) k, MvPowerSeries.constantCoeff g = 0 ∧
      MvPowerSeries.subst (Sum.elim
          (fun i => MvPowerSeries.subst
            (fun m => (MvPowerSeries.X (Sum.inl m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (X₀.act a i))
          fun i => MvPowerSeries.subst
            (fun m => (MvPowerSeries.X (Sum.inr m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (X₀.act a i)) Γ = χ a • Γ + X₀.F.addCoboundary g)
    (hΓ't : ∀ a : Zp2 q, ∃ g : MvPowerSeries (Fin 2) k, MvPowerSeries.constantCoeff g = 0 ∧
      MvPowerSeries.subst (Sum.elim
          (fun i => MvPowerSeries.subst
            (fun m => (MvPowerSeries.X (Sum.inl m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (X₀.act a i))
          fun i => MvPowerSeries.subst
            (fun m => (MvPowerSeries.X (Sum.inr m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (X₀.act a i)) Γ' = χ a • Γ' + X₀.F.addCoboundary g)
    (hΓk : ∃ g : MvPowerSeries (Fin 2) k, MvPowerSeries.constantCoeff g = 0 ∧
      MvPowerSeries.subst (Sum.elim
          (fun i => MvPowerSeries.subst
            (fun m => (MvPowerSeries.X (Sum.inl m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (X₀.varpi i))
          fun i => MvPowerSeries.subst
            (fun m => (MvPowerSeries.X (Sum.inr m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (X₀.varpi i)) Γ = X₀.F.addCoboundary g)
    (hΓ'k : ∃ g : MvPowerSeries (Fin 2) k, MvPowerSeries.constantCoeff g = 0 ∧
      MvPowerSeries.subst (Sum.elim
          (fun i => MvPowerSeries.subst
            (fun m => (MvPowerSeries.X (Sum.inl m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (X₀.varpi i))
          fun i => MvPowerSeries.subst
            (fun m => (MvPowerSeries.X (Sum.inr m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (X₀.varpi i)) Γ' = X₀.F.addCoboundary g) :
    ∃ (c c' : k) (g : MvPowerSeries (Fin 2) k), (c ≠ 0 ∨ c' ≠ 0) ∧ MvPowerSeries.constantCoeff g = 0 ∧
      c • Γ + c' • Γ' = X₀.F.addCoboundary g := by
  classical
  haveI := X₀.isComm
  set X := X₀.toFormalODModule with hXdef
  have hv := X₀.isLawHom_varpi

  have hh : Module.finrank k (MvPowerSeries (Fin 2) k ⧸ Ideal.span (Set.range (X₀.F.nthSeries q))) = q ^ 4 := by
    obtain ⟨-, -, hdeg⟩ := X₀.hasHeight
    have h1 := hdeg k (RingHom.id k)
    have e : (X₀.act (q : Zp2 q)).map (RingHom.id k) = X₀.F.nthSeries q := by
      rw [← X₀.act_natCast]; funext i; simp
    rw [e] at h1
    exact h1

  have hIJ : Ideal.span (Set.range (X₀.F.nthSeries q)) ≤ Ideal.span (Set.range X₀.varpi) := by
    rw [Ideal.span_le]
    rintro _ ⟨i, rfl⟩
    rw [← X₀.act_natCast, ← X₀.varpi_comp_varpi]
    exact subst_mem_span_of_constantCoeff hv.hasSubst (hv.1 i)
  have hfin : Module.Finite k (MvPowerSeries (Fin 2) k ⧸ Ideal.span (Set.range X₀.varpi)) := by
    haveI : Module.Finite k (MvPowerSeries (Fin 2) k ⧸ Ideal.span (Set.range (X₀.F.nthSeries q))) :=
      Module.finite_of_finrank_pos (by rw [hh]; exact pow_pos (Fact.out : q.Prime).pos 4)
    exact Module.Finite.of_surjective
      (Ideal.Quotient.factorₐ k hIJ).toLinearMap (Ideal.Quotient.factor_surjective hIJ)

  have hread : ∀ {Δ : MvPowerSeries (Fin 2 ⊕ Fin 2) k} {gΔ : MvPowerSeries (Fin 2) k},
      X₀.F.IsSymmTwoCocycle Δ →
      (∀ a : Zp2 q, X.F.Cob (X.PA a Δ) (χ a • Δ)) →
      MvPowerSeries.constantCoeff gΔ = 0 →
      subst (Sum.elim (inL X₀.varpi) (inR X₀.varpi)) Δ = X₀.F.addCoboundary gΔ →
      ∀ a : Zp2 q, subst (X₀.act a) gΔ - χ (WittVector.frobenius a) • gΔ ∈ Ideal.span (Set.range X₀.varpi) := by
    intro Δ gΔ hΔ hT hg0 hg a
    have ha := X₀.isLawHom_act a
    obtain ⟨b, hb0, hb⟩ := hT (WittVector.frobenius a)

    have e1 : subst (Sum.elim (inL (X₀.act a)) (inR (X₀.act a)))
        (subst (Sum.elim (inL X₀.varpi) (inR X₀.varpi)) Δ)
        = X₀.F.addCoboundary (subst (X₀.act a) gΔ) := by
      rw [hg, pull_addCoboundary X₀.F ha.1 ha.2]
    have e2 : subst (Sum.elim (inL (X₀.act a)) (inR (X₀.act a)))
        (subst (Sum.elim (inL X₀.varpi) (inR X₀.varpi)) Δ)
        = X₀.F.addCoboundary (χ (WittVector.frobenius a) • gΔ + subst X₀.varpi b) := by
      rw [← pull_comp hv.1 ha.1]
      have hc : (fun i => subst (X₀.act a) (X₀.varpi i)) = X₀.varpi.comp (X₀.act a) := rfl
      rw [hc, X₀.varpi_comp_act a]
      show subst (Sum.elim (inL fun i => subst X₀.varpi (X₀.act (WittVector.frobenius a) i))
          (inR fun i => subst X₀.varpi (X₀.act (WittVector.frobenius a) i))) Δ = _
      rw [pull_comp (X₀.isLawHom_act _).1 hv.1]
      have hb' : X.PA (WittVector.frobenius a) Δ = χ (WittVector.frobenius a) • Δ + X₀.F.addCoboundary b := hb
      show subst (Sum.elim (inL X₀.varpi) (inR X₀.varpi)) (X.PA (WittVector.frobenius a) Δ) = _
      rw [hb', pull_add hv.1, pull_smul hv.1, pull_addCoboundary X₀.F hv.1 hv.2, hg, addCoboundary_add,
        addCoboundary_smul]
    have e3 : X₀.F.addCoboundary (subst (X₀.act a) gΔ - (χ (WittVector.frobenius a) • gΔ + subst X₀.varpi b)) = 0 := by
      rw [addCoboundary_sub', ← e1, ← e2, sub_self]
    have e4 := MvFormalGroup.eq_zero_of_addCoboundary_eq_zero_of_finrank_quotient_span_nthSeries_eq_pow q X₀.F 4 hh
      _ (by
        rw [map_sub, map_add, MvPowerSeries.constantCoeff_smul, hg0, smul_zero, zero_add,
          constantCoeff_subst_eq_zero ha.hasSubst ha.1 hg0,
          constantCoeff_subst_eq_zero hv.hasSubst hv.1 hb0, sub_self]) e3
    have e5 : subst (X₀.act a) gΔ - χ (WittVector.frobenius a) • gΔ = subst X₀.varpi b := by
      linear_combination e4
    rw [e5]
    exact subst_mem_span_of_constantCoeff hv.hasSubst hb0

  have hprim : ∀ {Δ : MvPowerSeries (Fin 2 ⊕ Fin 2) k} {gΔ : MvPowerSeries (Fin 2) k},
      X₀.F.IsSymmTwoCocycle Δ →
      subst (Sum.elim (inL X₀.varpi) (inR X₀.varpi)) Δ = X₀.F.addCoboundary gΔ →
      X₀.F.addCoboundary gΔ ∈ Ideal.span (Set.range (Sum.elim (inL X₀.varpi) (inR X₀.varpi))) := by
    intro Δ gΔ hΔ hg
    rw [← hg]
    exact subst_mem_span_of_constantCoeff (hasSubst_pull hv.1) hΔ.constantCoeff_eq_zero

  obtain ⟨g, hg0, hg⟩ := hΓk
  obtain ⟨g', hg0', hg'⟩ := hΓ'k
  have hTc : ∀ a, X.F.Cob (X.PA a Γ) (χ a • Γ) := fun a => hΓt a
  have hTc' : ∀ a, X.F.Cob (X.PA a Γ') (χ a • Γ') := fun a => hΓ't a

  obtain ⟨c, c', hcc, hmem⟩ :=
    CerednikDrinfeld.SpecialFormalODModule.exists_smul_add_smul_mem_span_varpi_of_addCoboundary_mem_of_not_and
      X₀ hsmooth (fun a => χ (WittVector.frobenius a)) g g' hg0 hg0' (hprim hΓ hg) (hprim hΓ' hg')
      (hread hΓ hTc hg0 hg) (hread hΓ' hTc' hg0' hg')

  have hcoc : X₀.F.IsSymmTwoCocycle (c • Γ + c' • Γ') :=
    IsSymmTwoCocycle.add' X₀.F (IsSymmTwoCocycle.smul' X₀.F c hΓ) (IsSymmTwoCocycle.smul' X₀.F c' hΓ')
  have hpull : subst (Sum.elim (inL X₀.varpi) (inR X₀.varpi)) (c • Γ + c' • Γ')
      = X₀.F.addCoboundary (c • g + c' • g') := by
    rw [pull_smul_add hv.1, pull_smul hv.1, hg, hg', addCoboundary_add, addCoboundary_smul, addCoboundary_smul]
  obtain ⟨G, hG0, -, hG⟩ :=
    MvFormalGroup.exists_eq_subst_and_eq_addCoboundary_of_subst_eq_addCoboundary_of_mem_span X₀.F X₀.varpi hv.1 hv.2
      hfin (c • Γ + c' • Γ') hcoc (c • g + c' • g')
      (by rw [map_add, MvPowerSeries.constantCoeff_smul, MvPowerSeries.constantCoeff_smul, hg0, hg0', smul_zero,
        smul_zero, add_zero]) hpull hmem
  exact ⟨c, c', G, hcc, hG0, hG⟩

end KerPiSmooth

noncomputable section

namespace KerPiNode

p2m_open "CerednikDrinfeld P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalODModule P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.CerednikDrinfeld.FormalODModule"
open MvPowerSeries (subst HasSubst hasSubst_of_constantCoeff_zero constantCoeff coeff
  subst_comp_subst_apply subst_X map_subst constantCoeff_X constantCoeff_subst_eq_zero)

variable {q : ℕ} [Fact q.Prime]

section kit

variable {k : Type u} [Field k]

section cocycles

variable {n : ℕ} {F₀ : MvFormalGroup n k}

theorem isSymmTwoCocycle_add {Γ₁ Γ₂ : MvPowerSeries (Fin n ⊕ Fin n) k}
    (h₁ : F₀.IsSymmTwoCocycle Γ₁) (h₂ : F₀.IsSymmTwoCocycle Γ₂) :
    F₀.IsSymmTwoCocycle (Γ₁ + Γ₂) := by
  have hA : ∀ l : Fin n, ((MvPowerSeries.X (Sum.inl l) : MvPowerSeries (Fin n ⊕ (Fin n ⊕ Fin n)) k)).constantCoeff = 0 :=
    fun l => constantCoeff_X _
  have hB : ∀ l : Fin n, ((MvPowerSeries.X (Sum.inr (Sum.inl l)) : MvPowerSeries (Fin n ⊕ (Fin n ⊕ Fin n)) k)).constantCoeff = 0 :=
    fun l => constantCoeff_X _
  have hC : ∀ l : Fin n, ((MvPowerSeries.X (Sum.inr (Sum.inr l)) : MvPowerSeries (Fin n ⊕ (Fin n ⊕ Fin n)) k)).constantCoeff = 0 :=
    fun l => constantCoeff_X _
  have hFAB := MvFormalGroup.constantCoeff_subst_elim F₀ hA hB
  have hFBC := MvFormalGroup.constantCoeff_subst_elim F₀ hB hC
  refine ⟨by rw [map_add, h₁.constantCoeff_eq_zero, h₂.constantCoeff_eq_zero, add_zero], ?_, ?_⟩
  · rw [MvPowerSeries.subst_add (hasSubst_of_constantCoeff_zero (by rintro (j | j) <;> exact constantCoeff_X _)),
      h₁.symm, h₂.symm]
  · rw [MvPowerSeries.subst_add (MvFormalGroup.hasSubst_elim hFAB hC),
      MvPowerSeries.subst_add (MvFormalGroup.hasSubst_elim hA hB),
      MvPowerSeries.subst_add (MvFormalGroup.hasSubst_elim hA hFBC),
      MvPowerSeries.subst_add (MvFormalGroup.hasSubst_elim hB hC)]
    have e₁ := h₁.cocycle
    have e₂ := h₂.cocycle
    linear_combination e₁ + e₂

theorem isSymmTwoCocycle_smul (a : k) {Γ : MvPowerSeries (Fin n ⊕ Fin n) k}
    (h : F₀.IsSymmTwoCocycle Γ) : F₀.IsSymmTwoCocycle (a • Γ) := by
  have hA : ∀ l : Fin n, ((MvPowerSeries.X (Sum.inl l) : MvPowerSeries (Fin n ⊕ (Fin n ⊕ Fin n)) k)).constantCoeff = 0 :=
    fun l => constantCoeff_X _
  have hB : ∀ l : Fin n, ((MvPowerSeries.X (Sum.inr (Sum.inl l)) : MvPowerSeries (Fin n ⊕ (Fin n ⊕ Fin n)) k)).constantCoeff = 0 :=
    fun l => constantCoeff_X _
  have hC : ∀ l : Fin n, ((MvPowerSeries.X (Sum.inr (Sum.inr l)) : MvPowerSeries (Fin n ⊕ (Fin n ⊕ Fin n)) k)).constantCoeff = 0 :=
    fun l => constantCoeff_X _
  have hFAB := MvFormalGroup.constantCoeff_subst_elim F₀ hA hB
  have hFBC := MvFormalGroup.constantCoeff_subst_elim F₀ hB hC
  refine ⟨by rw [MvPowerSeries.constantCoeff_smul, h.constantCoeff_eq_zero, smul_zero], ?_, ?_⟩
  · rw [MvPowerSeries.subst_smul (hasSubst_of_constantCoeff_zero (by rintro (j | j) <;> exact constantCoeff_X _)),
      h.symm]
  · rw [MvPowerSeries.subst_smul (MvFormalGroup.hasSubst_elim hFAB hC),
      MvPowerSeries.subst_smul (MvFormalGroup.hasSubst_elim hA hB),
      MvPowerSeries.subst_smul (MvFormalGroup.hasSubst_elim hA hFBC),
      MvPowerSeries.subst_smul (MvFormalGroup.hasSubst_elim hB hC),
      ← smul_add, ← smul_add, h.cocycle]

variable (F₀)

theorem hasSubst_Xl : HasSubst (fun l => (MvPowerSeries.X (Sum.inl l) : MvPowerSeries (Fin n ⊕ Fin n) k)) :=
  hasSubst_of_constantCoeff_zero fun _ => constantCoeff_X _

theorem hasSubst_Xr : HasSubst (fun l => (MvPowerSeries.X (Sum.inr l) : MvPowerSeries (Fin n ⊕ Fin n) k)) :=
  hasSubst_of_constantCoeff_zero fun _ => constantCoeff_X _

theorem addCoboundary_add (g₁ g₂ : MvPowerSeries (Fin n) k) :
    F₀.addCoboundary (g₁ + g₂) = F₀.addCoboundary g₁ + F₀.addCoboundary g₂ := by
  unfold MvFormalGroup.addCoboundary
  rw [MvPowerSeries.subst_add F₀.hasSubst_toPowerSeries, MvPowerSeries.subst_add (hasSubst_Xl (k := k)),
    MvPowerSeries.subst_add (hasSubst_Xr (k := k))]
  ring

theorem addCoboundary_smul (a : k) (g : MvPowerSeries (Fin n) k) :
    F₀.addCoboundary (a • g) = a • F₀.addCoboundary g := by
  unfold MvFormalGroup.addCoboundary
  rw [MvPowerSeries.subst_smul F₀.hasSubst_toPowerSeries, MvPowerSeries.subst_smul (hasSubst_Xl (k := k)),
    MvPowerSeries.subst_smul (hasSubst_Xr (k := k)), smul_sub, smul_sub]

theorem addCoboundary_neg (g : MvPowerSeries (Fin n) k) :
    F₀.addCoboundary (- g) = - F₀.addCoboundary g := by
  have h := addCoboundary_smul F₀ (-1 : k) g
  rwa [neg_one_smul, neg_one_smul] at h

end cocycles

end kit

end KerPiNode

namespace KerPiNode
namespace C1cKit

open WittVector

variable (q : ℕ) [hq : Fact q.Prime]

theorem exists_natCast_of_pow_eq {K : Type*} [Field K] [CharP K q] (a : K) (ha : a ^ q = a) :
    ∃ m : ℕ, (m : K) = a := by
  classical

  set P : Polynomial K := Polynomial.X ^ q - Polynomial.X with hP
  have hq1 : 1 < q := hq.out.one_lt
  have hPdeg : P.natDegree = q := by
    rw [hP, Polynomial.natDegree_sub_eq_left_of_natDegree_lt] <;>
      simp [Polynomial.natDegree_X, hq1]
  have hP0 : P ≠ 0 := by
    intro h; rw [h, Polynomial.natDegree_zero] at hPdeg; exact hq.out.ne_zero hPdeg.symm
  have hroot : ∀ b : K, b ^ q = b → b ∈ P.roots := by
    intro b hb
    rw [Polynomial.mem_roots hP0, hP, Polynomial.IsRoot, Polynomial.eval_sub, Polynomial.eval_pow,
      Polynomial.eval_X, hb, sub_self]

  let ι : ZMod q →+* K := ZMod.castHom (dvd_refl q) K
  have hι : Function.Injective ι := ι.injective
  let S : Finset K := Finset.univ.image ι
  have hScard : S.card = q := by
    rw [Finset.card_image_of_injective _ hι, Finset.card_univ, ZMod.card]
  have hSsub : S ⊆ P.roots.toFinset := by
    intro b hb
    rw [Multiset.mem_toFinset]
    obtain ⟨z, -, rfl⟩ := Finset.mem_image.mp hb
    apply hroot
    rw [← map_pow, ZMod.pow_card]
  have hcard : P.roots.toFinset.card ≤ q := by
    calc P.roots.toFinset.card ≤ P.roots.card := Multiset.toFinset_card_le _
      _ ≤ P.natDegree := Polynomial.card_roots' P
      _ = q := hPdeg
  have hSeq : S = P.roots.toFinset :=
    Finset.eq_of_subset_of_card_le hSsub (by rw [hScard]; exact hcard)
  have haS : a ∈ S := by rw [hSeq, Multiset.mem_toFinset]; exact hroot a ha
  obtain ⟨z, -, hz⟩ := Finset.mem_image.mp haS
  refine ⟨z.val, ?_⟩
  rw [← hz]
  show ((z.val : ℕ) : K) = (z.cast : K)
  rw [ZMod.cast_eq_val]

theorem exists_pow_ne : ∃ ζ : GaloisField q 2, ζ ^ q ≠ ζ := by
  classical
  by_contra h
  push Not at h
  have hsurj : Function.Surjective (fun m : ZMod q => (m.cast : GaloisField q 2)) := by
    intro a
    obtain ⟨m, hm⟩ := exists_natCast_of_pow_eq q a (h a)
    exact ⟨(m : ZMod q), by show ((m : ZMod q).cast : GaloisField q 2) = a; rw [ZMod.cast_natCast (dvd_refl q), hm]⟩
  haveI := Fintype.ofFinite (GaloisField q 2)
  have hle : Fintype.card (GaloisField q 2) ≤ Fintype.card (ZMod q) := Fintype.card_le_of_surjective _ hsurj
  rw [ZMod.card, ← Nat.card_eq_fintype_card, GaloisField.card q 2 two_ne_zero, pow_two] at hle
  have hq1 : 1 < q := hq.out.one_lt
  nlinarith

theorem exists_isUnit_sub_frobenius :
    ∃ z : CerednikDrinfeld.Zp2 q, IsUnit (z - frobenius z) := by
  obtain ⟨ζ, hζ⟩ := exists_pow_ne q
  refine ⟨teichmuller q ζ, isUnit_of_coeff_zero_ne_zero _ ?_⟩
  rw [← constantCoeff_apply, map_sub, constantCoeff_apply, constantCoeff_apply, teichmuller_coeff_zero,
    coeff_frobenius_charP, teichmuller_coeff_zero]
  exact sub_ne_zero.mpr (Ne.symm hζ)

end C1cKit

p2m_open "CerednikDrinfeld P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalODModule P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.CerednikDrinfeld.FormalODModule"
open MvPowerSeries (subst HasSubst hasSubst_of_constantCoeff_zero constantCoeff coeff
  subst_comp_subst_apply subst_X map_subst constantCoeff_X constantCoeff_subst_eq_zero)

variable {q : ℕ} [Fact q.Prime]

section node

variable {k : Type u} [Field k] [CharP k q] {j₀ : Zp2 q →+* k} (X₀ : SpecialFormalODModule q j₀)

def pullF (φ : Series k) : Fin 2 ⊕ Fin 2 → MvPowerSeries (Fin 2 ⊕ Fin 2) k :=
  Sum.elim
    (fun i => subst (fun m => (MvPowerSeries.X (Sum.inl m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (φ i))
    fun i => subst (fun m => (MvPowerSeries.X (Sum.inr m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (φ i)

omit X₀ in
theorem pullF_cc {φ : Series k} (hφ : ∀ i, constantCoeff (φ i) = 0) (s : Fin 2 ⊕ Fin 2) :
    constantCoeff (pullF φ s) = 0 := by
  rcases s with i | i
  · exact constantCoeff_subst_eq_zero (hasSubst_of_constantCoeff_zero fun m => constantCoeff_X _)
      (fun m => constantCoeff_X _) (hφ i)
  · exact constantCoeff_subst_eq_zero (hasSubst_of_constantCoeff_zero fun m => constantCoeff_X _)
      (fun m => constantCoeff_X _) (hφ i)

omit X₀ in
theorem hasSubst_pullF {φ : Series k} (hφ : ∀ i, constantCoeff (φ i) = 0) : HasSubst (pullF φ) :=
  hasSubst_of_constantCoeff_zero (pullF_cc hφ)

omit X₀ in

theorem pull_pull {φ ψ : Series k} (hφ : ∀ i, constantCoeff (φ i) = 0) (hψ : ∀ i, constantCoeff (ψ i) = 0)
    (Γ : MvPowerSeries (Fin 2 ⊕ Fin 2) k) :
    subst (pullF ψ) (subst (pullF φ) Γ) = subst (pullF (φ.comp ψ)) Γ := by
  rw [subst_comp_subst_apply (hasSubst_pullF hφ) (hasSubst_pullF hψ)]
  congr 1
  funext s
  rcases s with i | i
  · show subst (pullF ψ) (subst (fun m => (MvPowerSeries.X (Sum.inl m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (φ i)) =
      subst (fun m => (MvPowerSeries.X (Sum.inl m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (subst ψ (φ i))
    rw [subst_comp_subst_apply (hasSubst_of_constantCoeff_zero fun m => constantCoeff_X _) (hasSubst_pullF hψ),
      subst_comp_subst_apply (hasSubst_of_constantCoeff_zero hψ)
        (hasSubst_of_constantCoeff_zero fun m => constantCoeff_X _)]
    congr 1
    funext m
    rw [subst_X (hasSubst_pullF hψ)]
    rfl
  · show subst (pullF ψ) (subst (fun m => (MvPowerSeries.X (Sum.inr m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (φ i)) =
      subst (fun m => (MvPowerSeries.X (Sum.inr m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (subst ψ (φ i))
    rw [subst_comp_subst_apply (hasSubst_of_constantCoeff_zero fun m => constantCoeff_X _) (hasSubst_pullF hψ),
      subst_comp_subst_apply (hasSubst_of_constantCoeff_zero hψ)
        (hasSubst_of_constantCoeff_zero fun m => constantCoeff_X _)]
    congr 1
    funext m
    rw [subst_X (hasSubst_pullF hψ)]
    rfl

theorem act_cc (a : Zp2 q) : ∀ i, constantCoeff (X₀.act a i) = 0 := (X₀.isLawHom_act a).1
theorem varpi_cc : ∀ i, constantCoeff (X₀.varpi i) = 0 := X₀.isLawHom_varpi.1

theorem pull_act_addCoboundary (a : Zp2 q) (g : MvPowerSeries (Fin 2) k) (hg : constantCoeff g = 0) :
    constantCoeff (subst (X₀.act a) g) = 0 ∧
      subst (pullF (X₀.act a)) (X₀.F.addCoboundary g) = X₀.F.addCoboundary (subst (X₀.act a) g) :=
  ((CerednikDrinfeld.FormalODModule.isSymmTwoCocycle_subst_act_and_subst_act_add X₀).1 (X₀.act a)
    (Or.inr ⟨a, rfl⟩)).2 g hg

theorem pull_varpi_addCoboundary (g : MvPowerSeries (Fin 2) k) (hg : constantCoeff g = 0) :
    constantCoeff (subst X₀.varpi g) = 0 ∧
      subst (pullF X₀.varpi) (X₀.F.addCoboundary g) = X₀.F.addCoboundary (subst X₀.varpi g) :=
  ((CerednikDrinfeld.FormalODModule.isSymmTwoCocycle_subst_act_and_subst_act_add X₀).1 X₀.varpi
    (Or.inl rfl)).2 g hg

theorem hh₀ : Module.finrank k (MvPowerSeries (Fin 2) k ⧸
    Ideal.span (Set.range (X₀.F.nthSeries q))) = q ^ 4 := by
  obtain ⟨-, -, hrank⟩ := X₀.hasHeight
  have h0 := hrank k (RingHom.id k)
  rw [Series.map_ringHom_id] at h0
  rw [← FormalODModule.act_natCast]
  exact h0

theorem eq_of_addCoboundary_eq {g g' : MvPowerSeries (Fin 2) k} (hg : constantCoeff g = 0)
    (hg' : constantCoeff g' = 0) (h : X₀.F.addCoboundary g = X₀.F.addCoboundary g') : g = g' := by
  have h0 : X₀.F.addCoboundary (g - g') = 0 := by
    rw [sub_eq_add_neg, addCoboundary_add, addCoboundary_neg, h, add_neg_cancel]
  have := MvFormalGroup.eq_zero_of_addCoboundary_eq_zero_of_finrank_quotient_span_nthSeries_eq_pow q X₀.F 4
    (hh₀ X₀) (g - g') (by rw [map_sub, hg, hg', sub_zero]) h0
  exact sub_eq_zero.mp this

theorem linearPart_varpi_eq_zero
    (hnode₀ : ∀ m ∈ X₀.toFormalODModule.lieZero j₀, Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0)
    (hnode₁ : ∀ m ∈ X₀.toFormalODModule.lieOne j₀, Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0) :
    MvFormalGroup.linearPart X₀.varpi = 0 := by
  have htop : X₀.toFormalODModule.lieZero j₀ ⊔ X₀.toFormalODModule.lieOne j₀ = ⊤ := X₀.isSpecial.1.sup_eq_top
  have hall : ∀ m : Fin 2 → k, Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0 := by
    intro m
    have hm : m ∈ X₀.toFormalODModule.lieZero j₀ ⊔ X₀.toFormalODModule.lieOne j₀ := by
      rw [htop]; exact Submodule.mem_top
    obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.mp hm
    rw [map_add, hnode₀ y hy, hnode₁ z hz, add_zero]
  refine Matrix.ext_of_mulVec_single fun i => ?_
  have h := hall (Pi.single i 1)
  rw [Matrix.mulVecLin_apply] at h
  rw [h, Matrix.zero_mulVec]

theorem lin_subst {φ : Series k} (hφ : ∀ i, constantCoeff (φ i) = 0) (g : MvPowerSeries (Fin 2) k) (m : Fin 2) :
    coeff (Finsupp.single m 1) (subst φ g) =
      ∑ i, coeff (Finsupp.single i 1) g * MvFormalGroup.linearPart φ i m := by
  rw [MvFormalGroup.coeff_single_subst hφ g m]
  rfl

theorem eig_zero {v : Fin 2 → k} (hv : v ∈ X₀.toFormalODModule.lieZero j₀) (a : Zp2 q) :
    (MvFormalGroup.linearPart (X₀.act a)).mulVec v = j₀ a • v := by
  have h : v ∈ ⨅ a : Zp2 q, LinearMap.ker (X₀.toFormalODModule.lieAct a - j₀ a • LinearMap.id) := hv
  rw [Submodule.mem_iInf] at h
  have h' := h a
  rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply, sub_eq_zero] at h'
  exact h'

theorem eig_one {v : Fin 2 → k} (hv : v ∈ X₀.toFormalODModule.lieOne j₀) (a : Zp2 q) :
    (MvFormalGroup.linearPart (X₀.act a)).mulVec v = j₀ (WittVector.frobenius a) • v := by
  have h : v ∈ ⨅ a : Zp2 q,
      LinearMap.ker (X₀.toFormalODModule.lieAct a - j₀ (WittVector.frobenius a) • LinearMap.id) := hv
  rw [Submodule.mem_iInf] at h
  have h' := h a
  rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply, sub_eq_zero] at h'
  exact h'

theorem exists_eig_zero : ∃ v ∈ X₀.toFormalODModule.lieZero j₀, v ≠ 0 := by
  haveI : Module.Invertible k (X₀.toFormalODModule.lieZero j₀) := X₀.isSpecial.2.1
  have h1 : Module.finrank k (X₀.toFormalODModule.lieZero j₀) = 1 := Module.Invertible.finrank_eq_one k _
  obtain ⟨v, hv⟩ := (Module.finrank_pos_iff_exists_ne_zero (R := k)
    (M := X₀.toFormalODModule.lieZero j₀)).mp (by omega)
  exact ⟨v, v.2, fun h => hv (Subtype.ext h)⟩

theorem exists_eig_one : ∃ v ∈ X₀.toFormalODModule.lieOne j₀, v ≠ 0 := by
  haveI : Module.Invertible k (X₀.toFormalODModule.lieOne j₀) := X₀.isSpecial.2.2
  have h1 : Module.finrank k (X₀.toFormalODModule.lieOne j₀) = 1 := Module.Invertible.finrank_eq_one k _
  obtain ⟨v, hv⟩ := (Module.finrank_pos_iff_exists_ne_zero (R := k)
    (M := X₀.toFormalODModule.lieOne j₀)).mp (by omega)
  exact ⟨v, v.2, fun h => hv (Subtype.ext h)⟩

omit X₀ in

theorem dep_of_orth {v w w' : Fin 2 → k} (hv : v ≠ 0)
    (hw : w 0 * v 0 + w 1 * v 1 = 0) (hw' : w' 0 * v 0 + w' 1 * v 1 = 0) :
    ∃ c c' : k, (c ≠ 0 ∨ c' ≠ 0) ∧ c • w + c' • w' = 0 := by
  have hne : v 0 ≠ 0 ∨ v 1 ≠ 0 := by
    by_contra hc
    push_neg at hc
    exact hv (funext fun i => by fin_cases i <;> simp [hc.1, hc.2])
  rcases hne with h0 | h1
  · by_cases hz : w 1 = 0 ∧ w' 1 = 0
    · have hw0 : w 0 = 0 := by
        have : w 0 * v 0 = 0 := by rw [hz.1, zero_mul, add_zero] at hw; exact hw
        exact (mul_eq_zero.mp this).resolve_right h0
      refine ⟨1, 0, Or.inl one_ne_zero, ?_⟩
      funext i; fin_cases i
      · show 1 * w 0 + 0 * w' 0 = 0; rw [hw0]; ring
      · show 1 * w 1 + 0 * w' 1 = 0; rw [hz.1]; ring
    · refine ⟨w' 1, -(w 1), ?_, ?_⟩
      · by_contra hc; push_neg at hc; exact hz ⟨neg_eq_zero.mp hc.2, hc.1⟩
      · funext i; fin_cases i
        · show w' 1 * w 0 + -(w 1) * w' 0 = 0
          have : (w' 1 * w 0 + -(w 1) * w' 0) * v 0 = 0 := by linear_combination (w' 1) * hw - (w 1) * hw'
          exact (mul_eq_zero.mp this).resolve_right h0
        · show w' 1 * w 1 + -(w 1) * w' 1 = 0; ring
  · by_cases hz : w 0 = 0 ∧ w' 0 = 0
    · have hw1 : w 1 = 0 := by
        have : w 1 * v 1 = 0 := by rw [hz.1, zero_mul, zero_add] at hw; exact hw
        exact (mul_eq_zero.mp this).resolve_right h1
      refine ⟨1, 0, Or.inl one_ne_zero, ?_⟩
      funext i; fin_cases i
      · show 1 * w 0 + 0 * w' 0 = 0; rw [hz.1]; ring
      · show 1 * w 1 + 0 * w' 1 = 0; rw [hw1]; ring
    · refine ⟨w' 0, -(w 0), ?_, ?_⟩
      · by_contra hc; push_neg at hc; exact hz ⟨neg_eq_zero.mp hc.2, hc.1⟩
      · funext i; fin_cases i
        · show w' 0 * w 0 + -(w 0) * w' 0 = 0; ring
        · show w' 0 * w 1 + -(w 0) * w' 1 = 0
          have : (w' 0 * w 1 + -(w 0) * w' 1) * v 1 = 0 := by linear_combination (w' 0) * hw - (w 0) * hw'
          exact (mul_eq_zero.mp this).resolve_right h1

theorem dep_of_roweig (μ : Zp2 q → k) {w w' : Fin 2 → k}
    (hw : ∀ a m, ∑ i, w i * MvFormalGroup.linearPart (X₀.act a) i m = μ a * w m)
    (hw' : ∀ a m, ∑ i, w' i * MvFormalGroup.linearPart (X₀.act a) i m = μ a * w' m) :
    ∃ c c' : k, (c ≠ 0 ∨ c' ≠ 0) ∧ c • w + c' • w' = 0 := by
  obtain ⟨v₀, hv₀m, hv₀⟩ := exists_eig_zero X₀
  obtain ⟨v₁, hv₁m, hv₁⟩ := exists_eig_one X₀

  have pair : ∀ {u v : Fin 2 → k} {ν : k} (a : Zp2 q),
      (∀ m, ∑ i, u i * MvFormalGroup.linearPart (X₀.act a) i m = μ a * u m) →
      (MvFormalGroup.linearPart (X₀.act a)).mulVec v = ν • v →
      (μ a - ν) * (u 0 * v 0 + u 1 * v 1) = 0 := by
    intro u v ν a hu hv
    have hv' : ∀ i, MvFormalGroup.linearPart (X₀.act a) i 0 * v 0 +
        MvFormalGroup.linearPart (X₀.act a) i 1 * v 1 = ν * v i := fun i => by
      have := congrFun hv i
      simpa [Matrix.mulVec, Fin.sum_univ_two] using this
    have hu' : ∀ m, u 0 * MvFormalGroup.linearPart (X₀.act a) 0 m +
        u 1 * MvFormalGroup.linearPart (X₀.act a) 1 m = μ a * u m := fun m => by
      have := hu m
      simpa using this
    linear_combination (u 0) * hv' 0 + (u 1) * hv' 1 - (v 0) * hu' 0 - (v 1) * hu' 1
  obtain ⟨z, hz⟩ := C1cKit.exists_isUnit_sub_frobenius q
  have hzne : j₀ z ≠ j₀ (WittVector.frobenius z) := by
    intro he
    have hu := (hz.map j₀)
    rw [map_sub, he, sub_self] at hu
    exact not_isUnit_zero hu
  by_cases hμ : μ z = j₀ z
  ·
    have hne : μ z - j₀ (WittVector.frobenius z) ≠ 0 := by rw [hμ]; exact sub_ne_zero.mpr hzne
    have o := fun {u : Fin 2 → k} (hu : ∀ a m, ∑ i, u i * MvFormalGroup.linearPart (X₀.act a) i m = μ a * u m) =>
      (mul_eq_zero.mp (pair z (hu z) (eig_one X₀ hv₁m z))).resolve_left hne
    exact dep_of_orth hv₁ (o hw) (o hw')
  · have hne : μ z - j₀ z ≠ 0 := sub_ne_zero.mpr hμ
    have o := fun {u : Fin 2 → k} (hu : ∀ a m, ∑ i, u i * MvFormalGroup.linearPart (X₀.act a) i m = μ a * u m) =>
      (mul_eq_zero.mp (pair z (hu z) (eig_zero X₀ hv₀m z))).resolve_left hne
    exact dep_of_orth hv₀ (o hw) (o hw')

theorem roweig_of_type (hlam : MvFormalGroup.linearPart X₀.varpi = 0) (χ : Zp2 q →+* k)
    {Δ : MvPowerSeries (Fin 2 ⊕ Fin 2) k} {h : MvPowerSeries (Fin 2) k}
    (hΔt : ∀ a : Zp2 q, ∃ g : MvPowerSeries (Fin 2) k, constantCoeff g = 0 ∧
        subst (pullF (X₀.act a)) Δ = χ a • Δ + X₀.F.addCoboundary g)
    (hh0 : constantCoeff h = 0) (hh : subst (pullF X₀.varpi) Δ = X₀.F.addCoboundary h) :
    ∀ a m, ∑ i, coeff (Finsupp.single i 1) h * MvFormalGroup.linearPart (X₀.act a) i m =
      χ (WittVector.frobenius a) * coeff (Finsupp.single m 1) h := by
  intro a m
  obtain ⟨b, hb0, hb⟩ := hΔt (WittVector.frobenius a)
  have e1 : subst (pullF (X₀.act a)) (subst (pullF X₀.varpi) Δ) = X₀.F.addCoboundary (subst (X₀.act a) h) := by
    rw [hh]; exact (pull_act_addCoboundary X₀ a h hh0).2
  have e2 : subst (pullF (X₀.act a)) (subst (pullF X₀.varpi) Δ) =
      X₀.F.addCoboundary (χ (WittVector.frobenius a) • h + subst X₀.varpi b) := by
    rw [pull_pull (varpi_cc X₀) (act_cc X₀ a), X₀.varpi_comp_act a,
      ← pull_pull (act_cc X₀ (WittVector.frobenius a)) (varpi_cc X₀), hb,
      MvPowerSeries.subst_add (hasSubst_pullF (varpi_cc X₀)),
      MvPowerSeries.subst_smul (hasSubst_pullF (varpi_cc X₀)), hh,
      (pull_varpi_addCoboundary X₀ b hb0).2, addCoboundary_add, addCoboundary_smul]
  have e3 : subst (X₀.act a) h = χ (WittVector.frobenius a) • h + subst X₀.varpi b :=
    eq_of_addCoboundary_eq X₀ (pull_act_addCoboundary X₀ a h hh0).1
      (by rw [map_add, MvPowerSeries.constantCoeff_smul, hh0, smul_zero, zero_add]
          exact (pull_varpi_addCoboundary X₀ b hb0).1)
      (e1.symm.trans e2)
  have e4 := congrArg (coeff (Finsupp.single m 1)) e3
  rw [lin_subst (act_cc X₀ a), map_add, MvPowerSeries.coeff_smul, lin_subst (varpi_cc X₀)] at e4
  simp only [hlam, Matrix.zero_apply, mul_zero, Finset.sum_const_zero, add_zero] at e4
  exact e4

theorem node_case [IsAlgClosed k]
    (hnode : (∀ m ∈ X₀.toFormalODModule.lieZero j₀, Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0) ∧
        (∀ m ∈ X₀.toFormalODModule.lieOne j₀, Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0))
    (χ : Zp2 q →+* k) (Γ Γ' : MvPowerSeries (Fin 2 ⊕ Fin 2) k)
    (hΓ : X₀.F.IsSymmTwoCocycle Γ) (hΓ' : X₀.F.IsSymmTwoCocycle Γ')
    (hΓt : ∀ a : Zp2 q, ∃ g : MvPowerSeries (Fin 2) k, constantCoeff g = 0 ∧
        subst (pullF (X₀.act a)) Γ = χ a • Γ + X₀.F.addCoboundary g)
    (hΓ't : ∀ a : Zp2 q, ∃ g : MvPowerSeries (Fin 2) k, constantCoeff g = 0 ∧
        subst (pullF (X₀.act a)) Γ' = χ a • Γ' + X₀.F.addCoboundary g)
    (hΓk : ∃ g : MvPowerSeries (Fin 2) k, constantCoeff g = 0 ∧ subst (pullF X₀.varpi) Γ = X₀.F.addCoboundary g)
    (hΓ'k : ∃ g : MvPowerSeries (Fin 2) k, constantCoeff g = 0 ∧ subst (pullF X₀.varpi) Γ' = X₀.F.addCoboundary g) :
    ∃ (c c' : k) (g : MvPowerSeries (Fin 2) k), (c ≠ 0 ∨ c' ≠ 0) ∧ constantCoeff g = 0 ∧
      c • Γ + c' • Γ' = X₀.F.addCoboundary g := by
  obtain ⟨g, hg0, hg⟩ := hΓk
  obtain ⟨g', hg0', hg'⟩ := hΓ'k
  have hlam := linearPart_varpi_eq_zero X₀ hnode.1 hnode.2
  have rw_ := roweig_of_type X₀ hlam χ hΓt hg0 hg
  have rw' := roweig_of_type X₀ hlam χ hΓ't hg0' hg'
  obtain ⟨c, c', hcc, hdep⟩ := dep_of_roweig X₀ (fun a => χ (WittVector.frobenius a)) rw_ rw'

  have hG0 : constantCoeff (c • g + c' • g') = 0 := by
    rw [map_add, MvPowerSeries.constantCoeff_smul, MvPowerSeries.constantCoeff_smul, hg0, hg0', smul_zero, smul_zero,
      add_zero]
  have hGlin : ∀ m, coeff (Finsupp.single m 1) (c • g + c' • g') = 0 := fun m => by
    have := congrFun hdep m
    simp only [Pi.add_apply, smul_eq_mul, Pi.zero_apply] at this
    rw [map_add, MvPowerSeries.coeff_smul, MvPowerSeries.coeff_smul]
    exact this
  have hcoc : X₀.F.IsSymmTwoCocycle (c • Γ + c' • Γ') :=
    isSymmTwoCocycle_add (isSymmTwoCocycle_smul c hΓ) (isSymmTwoCocycle_smul c' hΓ')
  have hpull : subst (pullF X₀.varpi) (c • Γ + c' • Γ') = X₀.F.addCoboundary (c • g + c' • g') := by
    rw [MvPowerSeries.subst_add (hasSubst_pullF (varpi_cc X₀)),
      MvPowerSeries.subst_smul (hasSubst_pullF (varpi_cc X₀)),
      MvPowerSeries.subst_smul (hasSubst_pullF (varpi_cc X₀)), hg, hg', addCoboundary_add, addCoboundary_smul,
      addCoboundary_smul]
  obtain ⟨b, hb0, hb⟩ :=
    CerednikDrinfeld.SpecialFormalODModule.exists_eq_addCoboundary_of_subst_varpi_eq_addCoboundary_of_coeff_eq_zero
      X₀ hnode.1 hnode.2 (c • Γ + c' • Γ') hcoc (c • g + c' • g') hG0 hGlin hpull
  exact ⟨c, c', b, hcc, hb0, hb⟩

end node

end KerPiNode

open _root_.CerednikDrinfeld _root_.P2MW.S_CerednikDrinfeld_SpecialFormalODModule_exists_smul_add_smul_eq_addCoboundary_of_type_of_subst_varpi_eq_addCoboundary.CerednikDrinfeld CerednikDrinfeld.SpecialFormal in
theorem solution
    {q : ℕ} [Fact q.Prime] {k : Type u} [Field k] [CharP k q] [IsAlgClosed k]
    {j₀ : Zp2 q →+* k} (X₀ : SpecialFormalODModule q j₀) (χ : Zp2 q →+* k)
    (Γ Γ' : MvPowerSeries (Fin 2 ⊕ Fin 2) k) (hΓ : X₀.F.IsSymmTwoCocycle Γ) (hΓ' : X₀.F.IsSymmTwoCocycle Γ') :
    let pull : (Fin 2 → MvPowerSeries (Fin 2) k) → MvPowerSeries (Fin 2 ⊕ Fin 2) k →
        MvPowerSeries (Fin 2 ⊕ Fin 2) k := fun φ Γ =>
      MvPowerSeries.subst
        (Sum.elim
          (fun i => MvPowerSeries.subst
            (fun m => (MvPowerSeries.X (Sum.inl m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (φ i))
          fun i => MvPowerSeries.subst
            (fun m => (MvPowerSeries.X (Sum.inr m) : MvPowerSeries (Fin 2 ⊕ Fin 2) k)) (φ i))
        Γ
    (∀ a : Zp2 q, ∃ g : MvPowerSeries (Fin 2) k, MvPowerSeries.constantCoeff g = 0 ∧
        pull (X₀.act a) Γ = χ a • Γ + X₀.F.addCoboundary g) →
    (∀ a : Zp2 q, ∃ g : MvPowerSeries (Fin 2) k, MvPowerSeries.constantCoeff g = 0 ∧
        pull (X₀.act a) Γ' = χ a • Γ' + X₀.F.addCoboundary g) →
    (∃ g : MvPowerSeries (Fin 2) k, MvPowerSeries.constantCoeff g = 0 ∧
        pull X₀.varpi Γ = X₀.F.addCoboundary g) →
    (∃ g : MvPowerSeries (Fin 2) k, MvPowerSeries.constantCoeff g = 0 ∧
        pull X₀.varpi Γ' = X₀.F.addCoboundary g) →
    ∃ (c c' : k) (g : MvPowerSeries (Fin 2) k), (c ≠ 0 ∨ c' ≠ 0) ∧ MvPowerSeries.constantCoeff g = 0 ∧
      c • Γ + c' • Γ' = X₀.F.addCoboundary g := by
  intro pull hΓt hΓ't hΓk hΓ'k
  by_cases h : ((∀ m ∈ X₀.toFormalODModule.lieZero j₀, Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0) ∧
      (∀ m ∈ X₀.toFormalODModule.lieOne j₀, Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0))
  · exact KerPiNode.node_case X₀ h χ Γ Γ' hΓ hΓ' hΓt hΓ't hΓk hΓ'k
  · exact KerPiSmooth.smooth_case X₀ h χ Γ Γ' hΓ hΓ' hΓt hΓ't hΓk hΓ'k

end
