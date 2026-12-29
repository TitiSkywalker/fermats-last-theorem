module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_UpperHalfPlane_two_dvd_natCard_stabilizer_of_neg_one_mem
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
