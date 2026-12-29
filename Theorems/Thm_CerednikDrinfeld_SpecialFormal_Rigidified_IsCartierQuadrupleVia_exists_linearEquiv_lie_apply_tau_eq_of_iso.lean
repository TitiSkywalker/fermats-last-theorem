module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
public import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
public import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
public import Definitions.Def_CerednikDrinfeld_CartierModuleModel
public import Definitions.Def_CerednikDrinfeld_CartierQuadruple
public import Definitions.Def_CerednikDrinfeld_PeriodMapSpec
public import Definitions.Def_CerednikDrinfeld_SpecialFormalFunctorG
public import Definitions.Def_CerednikDrinfeld_CartierQuadrupleVia
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_SpecialFormal_Rigidified_IsCartierQuadrupleVia_exists_linearEquiv_lie_apply_tau_eq_of_iso
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega

open scoped PadicInt Padic

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega

open scoped PadicInt Padic

theorem CerednikDrinfeld.SpecialFormal.Rigidified.IsCartierQuadrupleVia.exists_linearEquiv_lie_apply_tau_eq_of_iso
    (p : ℕ) [Fact p.Prime] (k : Type) [Field k] [CharP k p] [IsAlgClosed k]
    (ι : Zp2 p →+* WittVector p k)
    (Φ : FormalODModule p (WittVector p k ⧸ pIdeal p (WittVector p k)))
    {κ : Type} [Field κ] [CharP κ p] [Algebra ℤ_[p] κ] (ψ : WittVector p k →+* κ)
    (t t' : Rigidified p Φ κ)
    (hLie : IsCompl (t.X.lieZero (structureMap ι ψ)) (t.X.lieOne (structureMap ι ψ)))
    (hLie' : IsCompl (t'.X.lieZero (structureMap ι ψ)) (t'.X.lieOne (structureMap ι ψ)))
    (Q Q' : DrinfeldDatum (K := ℚ_[p]) (p : ℤ_[p]) κ)
    (τ₀ : Q.T₀ ≃ₗ[κ] ↥(t.X.lieZero (structureMap ι ψ)))
    (τ₁ : Q.T₁ ≃ₗ[κ] ↥(t.X.lieOne (structureMap ι ψ)))
    (τ₀' : Q'.T₀ ≃ₗ[κ] ↥(t'.X.lieZero (structureMap ι ψ)))
    (τ₁' : Q'.T₁ ≃ₗ[κ] ↥(t'.X.lieOne (structureMap ι ψ)))
    (e : DrinfeldDatum.Iso Q Q') :
    ∃ σ : t.X.Lie ≃ₗ[κ] t'.X.Lie,
      (∀ s : Q.T₀, σ ((τ₀ s : ↥(t.X.lieZero (structureMap ι ψ))) : t.X.Lie) =
        ((τ₀' (e.τ₀ s) : ↥(t'.X.lieZero (structureMap ι ψ))) : t'.X.Lie)) ∧
      (∀ s : Q.T₁, σ ((τ₁ s : ↥(t.X.lieOne (structureMap ι ψ))) : t.X.Lie) =
        ((τ₁' (e.τ₁ s) : ↥(t'.X.lieOne (structureMap ι ψ))) : t'.X.Lie)) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_SpecialFormal_Rigidified_IsCartierQuadrupleVia_exists_linearEquiv_lie_apply_tau_eq_of_iso.solution
