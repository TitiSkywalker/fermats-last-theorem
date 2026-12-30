module

public import Mathlib
public import Definitions.Def_GaloisRep_Flat
public import Definitions.Def_PDivisibleGroup_Points
public import P2M.Sol.S_HopfAlgebra_existsUnique_bialgHom_forall_apply_comp_eq_of_charZero
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HopfAlgebra_bialgHom_eq_of_forall_algHom_comp_eq_of_charZero

set_option autoImplicit false

namespace AGREE

variable (K : Type) [Field K] (Kbar : Type) [Field Kbar] [Algebra K Kbar]

@[reducible] noncomputable def galAction (E : Type) [CommRing E] [HopfAlgebra K E] :
    DistribMulAction (Kbar ≃ₐ[K] Kbar) (Additive (WithConv (E →ₐ[K] Kbar))) where
  smul σ a := Additive.ofMul (WithConv.toConv ((σ : Kbar →ₐ[K] Kbar).comp (WithConv.ofConv (Additive.toMul a))))
  one_smul a := rfl
  mul_smul σ τ a := rfl
  smul_zero σ := by
    change Additive.ofMul (WithConv.toConv ((σ : Kbar →ₐ[K] Kbar).comp (WithConv.ofConv (1 : WithConv (E →ₐ[K] Kbar))))) =
      Additive.ofMul (1 : WithConv (E →ₐ[K] Kbar))
    apply congrArg Additive.ofMul
    apply WithConv.ext
    change (σ : Kbar →ₐ[K] Kbar).comp (WithConv.ofConv (1 : WithConv (E →ₐ[K] Kbar))) = WithConv.ofConv (1 : WithConv (E →ₐ[K] Kbar))
    rw [AlgHom.convOne_def]
    change (σ : Kbar →ₐ[K] Kbar).comp ((Algebra.ofId K Kbar).comp (Bialgebra.counitAlgHom K E)) =
      (Algebra.ofId K Kbar).comp (Bialgebra.counitAlgHom K E)
    rw [← AlgHom.comp_assoc, Algebra.comp_ofId]
  smul_add σ a b := by
    change Additive.ofMul (WithConv.toConv ((σ : Kbar →ₐ[K] Kbar).comp (WithConv.ofConv (Additive.toMul a * Additive.toMul b)))) =
      Additive.ofMul (WithConv.toConv ((σ : Kbar →ₐ[K] Kbar).comp (WithConv.ofConv (Additive.toMul a))) *
        WithConv.toConv ((σ : Kbar →ₐ[K] Kbar).comp (WithConv.ofConv (Additive.toMul b))))
    apply congrArg Additive.ofMul
    apply WithConv.ofConv_injective
    exact AlgHom.comp_convMul_distrib (σ : Kbar →ₐ[K] Kbar) (Additive.toMul a) (Additive.toMul b)

end AGREE

open AGREE in
theorem solution
    (K : Type) [Field K] [CharZero K] (Kbar : Type) [Field Kbar] [Algebra K Kbar] [IsAlgClosure K Kbar]
    (E₁ : Type) [CommRing E₁] [HopfAlgebra K E₁] [Coalgebra.IsCocomm K E₁] [Module.Finite K E₁]
    (E₂ : Type) [CommRing E₂] [HopfAlgebra K E₂] [Coalgebra.IsCocomm K E₂] [Module.Finite K E₂]
    (ψ ψ' : E₂ →ₐc[K] E₁)
    (h : ∀ f : E₁ →ₐ[K] Kbar, f.comp (ψ : E₂ →ₐ[K] E₁) = f.comp (ψ' : E₂ →ₐ[K] E₁)) :
    ψ = ψ' := by
  classical

  letI : CommGroup (WithConv (E₁ →ₐ[K] Kbar)) :=
    commGroupOfIsUnit fun x => PDivisibleGroup.Hopf.isUnit_toConv_algHom (WithConv.ofConv x)
  letI : CommGroup (WithConv (E₂ →ₐ[K] Kbar)) :=
    commGroupOfIsUnit fun x => PDivisibleGroup.Hopf.isUnit_toConv_algHom (WithConv.ofConv x)
  letI := galAction K Kbar E₁
  letI := galAction K Kbar E₂

  let φM : Additive (WithConv (E₁ →ₐ[K] Kbar)) →+ Additive (WithConv (E₂ →ₐ[K] Kbar)) :=
    (PDivisibleGroup.Hopf.convCompMonoidHom Kbar ψ).toAdditive
  have hφM : ∀ a, φM a = Additive.ofMul (WithConv.toConv ((WithConv.ofConv (Additive.toMul a)).comp (ψ : E₂ →ₐ[K] E₁))) :=
    fun a => rfl
  have hφgal : ∀ (σ : Kbar ≃ₐ[K] Kbar) (a : Additive (WithConv (E₁ →ₐ[K] Kbar))), φM (σ • a) = σ • φM a := by
    intro σ a; rfl
  obtain ⟨χ, -, huniq⟩ := HopfAlgebra.existsUnique_bialgHom_forall_apply_comp_eq_of_charZero K Kbar
    E₁ (Additive.ofMul : WithConv (E₁ →ₐ[K] Kbar) ≃ Additive (WithConv (E₁ →ₐ[K] Kbar))) (fun _ _ => rfl)
    (fun σ f g hfg => by
      change Additive.ofMul g = Additive.ofMul (WithConv.toConv ((σ : Kbar →ₐ[K] Kbar).comp (WithConv.ofConv f)))
      congr 1
      exact WithConv.ext (AlgHom.ext hfg))
    E₂ (Additive.ofMul : WithConv (E₂ →ₐ[K] Kbar) ≃ Additive (WithConv (E₂ →ₐ[K] Kbar))) (fun _ _ => rfl)
    (fun σ f g hfg => by
      change Additive.ofMul g = Additive.ofMul (WithConv.toConv ((σ : Kbar →ₐ[K] Kbar).comp (WithConv.ofConv f)))
      congr 1
      exact WithConv.ext (AlgHom.ext hfg))
    φM hφgal
  have h1 : ψ = χ := huniq ψ fun f => rfl
  have h2 : ψ' = χ := huniq ψ' fun f => by
    show Additive.ofMul (WithConv.toConv ((WithConv.ofConv f).comp (ψ' : E₂ →ₐ[K] E₁))) =
      Additive.ofMul (WithConv.toConv ((WithConv.ofConv f).comp (ψ : E₂ →ₐ[K] E₁)))
    rw [h (WithConv.ofConv f)]
  rw [h1, h2]

end S_HopfAlgebra_bialgHom_eq_of_forall_algHom_comp_eq_of_charZero
end P2MW
end

-- merged from Theorems/Thm_HopfAlgebra_bialgHom_eq_of_forall_algHom_comp_eq_of_charZero.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] PDivisibleGroup.Points.instAddCommGroup PDivisibleGroup.Points.instInhabited PDivisibleGroup.Point.instCommGroup PDivisibleGroup.pointsDirectedSystem PDivisibleGroup.Points.instDistribMulAction PDivisibleGroup.Point.instCommMonoid PDivisibleGroup.instHopfAlgebra PDivisibleGroup.instModuleFinite PDivisibleGroup.instCommRing PDivisibleGroup.instIsCocomm PDivisibleGroup.instModuleFree PDivisibleGroup.instModuleFlat TateModule.instModule TateModule.instSMul
attribute [-simp] PDivisibleGroup.Points.smul_pointsMkAdd PDivisibleGroup.pointsMkAdd_pointInclLE PDivisibleGroup.Point.toAlgHom_ofAlgHom PDivisibleGroup.pointsMkAdd_pointIncl PDivisibleGroup.pointsMk_pointInclLE PDivisibleGroup.pointIncl_apply PDivisibleGroup.pointInclLE_self PDivisibleGroup.toAlgHom_pointMap PDivisibleGroup.Point.toConv_ofConv PDivisibleGroup.Hopf.antipodeAlgHom_apply PDivisibleGroup.Hopf.convCompMonoidHom_apply PDivisibleGroup.pointsMap_pointsMkAdd PDivisibleGroup.Point.ofAlgHom_toAlgHom PDivisibleGroup.pointsMk_pointIncl PDivisibleGroup.Point.ofConv_toConv PDivisibleGroup.counit_transition PDivisibleGroup.Hopf.nsmulAlgHom_one PDivisibleGroup.Hopf.torsionIdeal_zero PDivisibleGroup.Hopf.nsmulAlgHom_zero_apply PDivisibleGroup.Hopf.torsionIdeal_one PDivisibleGroup.Hopf.counit_nsmulAlgHom PDivisibleGroup.mk.sizeOf_spec PDivisibleGroup.mk.injEq PDivisibleGroup.height_eq TateModule.smul_apply TateModule.coe_mulP TateModule.proj_apply TateModule.coe_add TateModule.coe_sub WeierstrassCurve.tateModuleRepOfBasis_V TateModule.coe_zero TateModule.rep_apply WeierstrassCurve.tateModuleRep_V WeierstrassCurve.tateModuleRepOfBasis_ρ_apply GaloisRep.padicIntToRingLevel_apply TateModule.coe_neg WeierstrassCurve.tateModuleRep_ρ_apply

set_option autoImplicit false

theorem HopfAlgebra.bialgHom_eq_of_forall_algHom_comp_eq_of_charZero
    (K : Type) [Field K] [CharZero K] (Kbar : Type) [Field Kbar] [Algebra K Kbar] [IsAlgClosure K Kbar]
    (E₁ : Type) [CommRing E₁] [HopfAlgebra K E₁] [Coalgebra.IsCocomm K E₁] [Module.Finite K E₁]
    (E₂ : Type) [CommRing E₂] [HopfAlgebra K E₂] [Coalgebra.IsCocomm K E₂] [Module.Finite K E₂]
    (ψ ψ' : E₂ →ₐc[K] E₁)
    (h : ∀ f : E₁ →ₐ[K] Kbar, f.comp (ψ : E₂ →ₐ[K] E₁) = f.comp (ψ' : E₂ →ₐ[K] E₁)) :
    ψ = ψ' := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_bialgHom_eq_of_forall_algHom_comp_eq_of_charZero.solution

end
