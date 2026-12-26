module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_DrinfeldUpperHalfPlane
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_Omega_theta_self_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups
open CerednikDrinfeld.Omega

theorem CerednikDrinfeld.Omega.theta_self_eq_one
    {K₀ : Type*} [Field K₀] {K : Type*} [Field K] [Algebra K₀ K] [DecidableEq K] [TopologicalSpace K]
    {G : Type*} [Group G] (ρ : G →* PGL(2, K₀)) {a b z₀ : K}
    (hz₀a : ∀ γ : G, pmoebius K₀ (ρ γ) a ≠ z₀) (hz₀b : ∀ γ : G, pmoebius K₀ (ρ γ) b ≠ z₀) :
    theta ρ a b z₀ z₀ = 1 := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_Omega_theta_self_eq_one.solution
