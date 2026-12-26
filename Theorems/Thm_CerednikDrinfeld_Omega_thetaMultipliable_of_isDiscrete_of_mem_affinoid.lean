module
public import Definitions.Def_CerednikDrinfeld_DrinfeldHolomorphic
public import Definitions.Def_CerednikDrinfeld_DiscreteProjectiveAction
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_Omega_thetaMultipliable_of_isDiscrete_of_mem_affinoid
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups
open CerednikDrinfeld.Omega

theorem CerednikDrinfeld.Omega.thetaMultipliable_of_isDiscrete_of_mem_affinoid
    {K₀ : Type} [Field K₀] {K : Type} [Field K] [Algebra K₀ K] [DecidableEq K]
    {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀] [CompleteSpace K]
    (ϖ : PseudoUniformizer K₀ K) {G : Type} [Group G] (ρ : G →* PGL(2, K₀)) (hρ : IsDiscrete K ρ)
    (n : ℕ) {a b z₀ z : K} (ha : a ∈ affinoid ϖ n) (hb : b ∈ affinoid ϖ n) (hz₀ : z₀ ∈ affinoid ϖ n)
    (hz : z ∈ affinoid ϖ n) :
    ThetaMultipliable ρ a b z₀ z := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_Omega_thetaMultipliable_of_isDiscrete_of_mem_affinoid.solution
