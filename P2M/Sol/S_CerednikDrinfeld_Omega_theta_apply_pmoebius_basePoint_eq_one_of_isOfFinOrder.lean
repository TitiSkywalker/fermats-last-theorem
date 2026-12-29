module
public import Definitions.Def_CerednikDrinfeld_ThetaMer
public import Definitions.Def_CerednikDrinfeld_DiscreteProjectiveAction
public import Theorems.Thm_CerednikDrinfeld_Omega_theta_smul_eq_one_of_isOfFinOrder
public import Theorems.Thm_CerednikDrinfeld_Omega_crossRatio_swap
public import Mathlib.Tactic.Group
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_Omega_theta_apply_pmoebius_basePoint_eq_one_of_isOfFinOrder

set_option autoImplicit false

open scoped MatrixGroups
open CerednikDrinfeld.Omega CerednikDrinfeld.Mumford

theorem solution
    (K₀ : Type) [Field K₀] (K : Type) [Field K] [Algebra K₀ K] [DecidableEq K]
    {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀] [CompleteSpace K] [IsAlgClosed K]
    (ϖ : PseudoUniformizer K₀ K) (hex : IsExhausted ϖ) [IsDomain ↥(holRing ϖ)]
    {G : Type} [Group G] (ρ : G →* PGL(2, K₀)) (hρ : IsDiscrete K ρ)
    {a b z₀ : K} (ha : a ∈ upperHalfPlane K₀ K) (hb : b ∈ upperHalfPlane K₀ K) (hz₀ : z₀ ∈ upperHalfPlane K₀ K)
    (hz₀a : ∀ γ : G, pmoebius K₀ (ρ γ) a ≠ z₀) (hz₀b : ∀ γ : G, pmoebius K₀ (ρ γ) b ≠ z₀)
    (γ : G) (hγ : IsOfFinOrder γ) :
    theta ρ a b z₀ (pmoebius K₀ (ρ γ) z₀) = 1 := by
  have hγz₀ : pmoebius K₀ (ρ γ) z₀ ∈ upperHalfPlane K₀ K := pmoebius_mem_upperHalfPlane K₀ hz₀ _

  have key : theta ρ a b z₀ (pmoebius K₀ (ρ γ) z₀) = theta ρ (pmoebius K₀ (ρ γ) z₀) z₀ b a := by
    unfold theta
    conv_rhs => rw [← Equiv.tprod_eq (Equiv.inv G)]
    congr 1
    funext δ
    simp only [Equiv.inv_apply, thetaFactor]
    rw [crossRatio_swap]

    have hδa : pmoebius K₀ (ρ δ) a ∈ upperHalfPlane K₀ K := pmoebius_mem_upperHalfPlane K₀ ha _
    have hδb : pmoebius K₀ (ρ δ) b ∈ upperHalfPlane K₀ K := pmoebius_mem_upperHalfPlane K₀ hb _
    rw [← crossRatio_pmoebius (ρ δ)⁻¹ hδa hδb hγz₀ hz₀, ← pmoebius_mul K₀ ha, ← pmoebius_mul K₀ hb,
      inv_mul_cancel, map_inv, ← pmoebius_mul K₀ hz₀]
    have h1 : ∀ y : K, pmoebius K₀ (1 : PGL(2, K₀)) y = y := fun y => by simp [pmoebius]
    rw [h1, h1]
  rw [key]

  have e : z₀ = pmoebius K₀ (ρ γ⁻¹) (pmoebius K₀ (ρ γ) z₀) := by
    rw [← pmoebius_mul K₀ hz₀, ← map_mul, inv_mul_cancel, map_one]; simp
  have e2 := congrArg (fun Q => theta ρ (pmoebius K₀ (ρ γ) z₀) Q b a) e
  rw [e2]
  have hone : ∀ y : K, pmoebius K₀ (1 : PGL(2, K₀)) y = y := fun y => by simp
  refine theta_smul_eq_one_of_isOfFinOrder K₀ K ϖ hex ρ hρ γ⁻¹ hγ.inv hγz₀ hb ha ?_ ?_
  · intro δ h
    apply hz₀b (γ⁻¹ * δ⁻¹)
    rw [← h, ← pmoebius_mul K₀ hγz₀, ← pmoebius_mul K₀ hz₀, ← map_mul, ← map_mul,
      show γ⁻¹ * δ⁻¹ * δ * γ = 1 by group, map_one, hone]
  · intro δ h
    apply hz₀a (γ⁻¹ * δ⁻¹)
    rw [← h, ← pmoebius_mul K₀ hγz₀, ← pmoebius_mul K₀ hz₀, ← map_mul, ← map_mul,
      show γ⁻¹ * δ⁻¹ * δ * γ = 1 by group, map_one, hone]
