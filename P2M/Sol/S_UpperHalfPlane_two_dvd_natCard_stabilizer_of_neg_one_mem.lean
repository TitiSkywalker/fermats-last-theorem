module

public import Mathlib
public import P2M.Sol.S_UpperHalfPlane_finite_stabilizer_and_isCyclic_of_det_eq_one
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_UpperHalfPlane_two_dvd_natCard_stabilizer_of_neg_one_mem

set_option autoImplicit false

open Filter UpperHalfPlane
open scoped MatrixGroups Topology

theorem solution (Γ : Subgroup (GL (Fin 2) ℝ))
    (hdet : ∀ γ ∈ Γ, Matrix.GeneralLinearGroup.det γ = 1)
    (hneg : -1 ∈ Γ)
    [hdisc : DiscreteTopology ↥Γ] (τ : ℍ) :
    2 ∣ Nat.card ↥(MulAction.stabilizer ↥Γ τ) := by
  obtain ⟨hfin, -⟩ := UpperHalfPlane.finite_stabilizer_and_isCyclic_of_det_eq_one Γ hdet τ
  haveI := hfin
  have hfixed : ((⟨-1, hneg⟩ : ↥Γ) : ↥Γ) • τ = τ := by
    change (-1 : GL (Fin 2) ℝ) • τ = τ
    apply UpperHalfPlane.ext
    rw [coe_smul_of_det_pos (by simp [Matrix.det_neg, Matrix.det_one])]
    simp [denom]
  let m : ↥(MulAction.stabilizer ↥Γ τ) := ⟨⟨-1, hneg⟩, hfixed⟩
  have hm1 : m ≠ 1 := by
    intro h
    have h' : ((m : ↥Γ) : GL (Fin 2) ℝ) = 1 := by
      rw [h]; rfl
    have h'' := congrArg (fun g : GL (Fin 2) ℝ => g.val 0 0) h'
    simp [m] at h''
    norm_num at h''
  have hm2 : m ^ 2 = 1 := by
    apply Subtype.ext; apply Subtype.ext
    show ((-1 : GL (Fin 2) ℝ)) ^ 2 = 1
    exact neg_one_sq
  have horder : orderOf m = 2 := orderOf_eq_prime hm2 hm1
  have h := orderOf_dvd_natCard m
  rwa [horder] at h

end S_UpperHalfPlane_two_dvd_natCard_stabilizer_of_neg_one_mem
end P2MW
end

-- merged from Theorems/Thm_UpperHalfPlane_two_dvd_natCard_stabilizer_of_neg_one_mem.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open Filter UpperHalfPlane
open scoped MatrixGroups Topology

theorem UpperHalfPlane.two_dvd_natCard_stabilizer_of_neg_one_mem
    (Γ : Subgroup (GL (Fin 2) ℝ))
    (hdet : ∀ γ ∈ Γ, Matrix.GeneralLinearGroup.det γ = 1)
    (hneg : -1 ∈ Γ)
    [hdisc : DiscreteTopology ↥Γ] (τ : ℍ) :
    2 ∣ Nat.card ↥(MulAction.stabilizer ↥Γ τ) := by p2m_exact_reverting @_root_.P2MW.S_UpperHalfPlane_two_dvd_natCard_stabilizer_of_neg_one_mem.solution

end
